<?php
namespace App\Controllers\Admin;

use App\Core\Controller;
use App\Core\Logger;
use App\Models\GalleryImage;

class GalleryAdminController extends Controller
{
    public const ALLOWED_CATEGORIES = [
        'Project Development',
        'Printer Fabrication',
        'Components',
        'Assembly & Wiring',
        'Printing Process',
        'Printed Objects',
        'Training Sessions'
    ];

    private const UPLOAD_SUBDIR = 'assets/images/gallery/uploads/';

    public function index(): void
    {
        $this->requireAuth();
        $galleryModel = new GalleryImage();
        $images = $galleryModel->all('sort_order ASC, id DESC');

        $this->render('admin.gallery.index', [
            'pageTitle' => 'Manage Gallery Documentation',
            'images' => $images
        ], 'admin');
    }

    public function create(): void
    {
        $this->requireAuth();
        $this->render('admin.gallery.form', [
            'pageTitle' => 'Add Gallery Photo',
            'image' => null,
            'categories' => self::ALLOWED_CATEGORIES
        ], 'admin');
    }

    public function store(): void
    {
        $this->requireAuth();
        if (!$this->validateCsrf()) {
            $this->redirect('admin/gallery');
            return;
        }

        $title = trim((string)$this->request->input('title'));
        $description = trim((string)($this->request->input('description') ?: $this->request->input('caption', '')));
        $category = $this->sanitizeCategory((string)$this->request->input('category'));
        $stageTag = trim((string)$this->request->input('stage_tag'));
        $sortOrder = (int)$this->request->input('sort_order', 0);

        if ($title === '') {
            $this->setFlash('error', 'Please enter a photo title.');
            $this->redirect('admin/gallery/create');
            return;
        }

        $imageUrl = $this->resolveImagePath(true);
        if ($imageUrl === null) {
            $this->redirect('admin/gallery/create');
            return;
        }

        $galleryModel = new GalleryImage();
        $id = $galleryModel->create([
            'title' => $title,
            'description' => $description,
            'image_url' => $imageUrl,
            'category' => $category,
            'stage_tag' => $stageTag !== '' ? $stageTag : null,
            'sort_order' => $sortOrder
        ]);

        Logger::log('create', 'gallery', $id, "Added photo: $title");
        $this->setFlash('success', 'Photo added to gallery successfully.');
        $this->redirect('admin/gallery');
    }

    public function edit(string $id): void
    {
        $this->requireAuth();
        $galleryModel = new GalleryImage();
        $image = $galleryModel->find((int)$id);

        if (!$image) {
            $this->setFlash('error', 'Gallery photo not found.');
            $this->redirect('admin/gallery');
            return;
        }

        $this->render('admin.gallery.form', [
            'pageTitle' => 'Edit Gallery Photo',
            'image' => $image,
            'categories' => self::ALLOWED_CATEGORIES
        ], 'admin');
    }

    public function update(string $id): void
    {
        $this->requireAuth();
        if (!$this->validateCsrf()) {
            $this->redirect('admin/gallery');
            return;
        }

        $galleryModel = new GalleryImage();
        $existing = $galleryModel->find((int)$id);
        if (!$existing) {
            $this->setFlash('error', 'Gallery photo not found.');
            $this->redirect('admin/gallery');
            return;
        }

        $title = trim((string)$this->request->input('title'));
        $description = trim((string)($this->request->input('description') ?: $this->request->input('caption', '')));
        $category = $this->sanitizeCategory((string)$this->request->input('category'));
        $stageTag = trim((string)$this->request->input('stage_tag'));
        $sortOrder = (int)$this->request->input('sort_order', 0);

        if ($title === '') {
            $this->setFlash('error', 'Please enter a photo title.');
            $this->redirect('admin/gallery/edit/' . (int)$id);
            return;
        }

        $newImageUrl = $this->resolveImagePath(false, (string)$existing['image_url']);
        if ($newImageUrl === null) {
            $this->redirect('admin/gallery/edit/' . (int)$id);
            return;
        }

        if ($newImageUrl !== $existing['image_url']) {
            $this->deleteLocalUploadIfOwned((string)$existing['image_url']);
        }

        $galleryModel->update((int)$id, [
            'title' => $title,
            'description' => $description,
            'image_url' => $newImageUrl,
            'category' => $category,
            'stage_tag' => $stageTag !== '' ? $stageTag : null,
            'sort_order' => $sortOrder
        ]);

        Logger::log('update', 'gallery', (int)$id, "Updated gallery photo: $title");
        $this->setFlash('success', 'Gallery photo updated successfully.');
        $this->redirect('admin/gallery');
    }

    public function delete(string $id): void
    {
        $this->requireAuth();
        if ($this->request->isPost() && !$this->validateCsrf()) {
            $this->redirect('admin/gallery');
            return;
        }

        $galleryModel = new GalleryImage();
        $img = $galleryModel->find((int)$id);
        if ($img) {
            $this->deleteLocalUploadIfOwned((string)($img['image_url'] ?? ''));
            $galleryModel->delete((int)$id);
            Logger::log('delete', 'gallery', (int)$id, "Deleted gallery photo: {$img['title']}");
            $this->setFlash('success', 'Photo deleted from gallery.');
        }

        $this->redirect('admin/gallery');
    }

    private function sanitizeCategory(string $category): string
    {
        return in_array($category, self::ALLOWED_CATEGORIES, true)
            ? $category
            : 'Training Sessions';
    }

    private function resolveImagePath(bool $required, string $fallbackPath = ''): ?string
    {
        $file = $this->request->file('image_file');
        if (is_array($file) && ($file['error'] ?? UPLOAD_ERR_NO_FILE) !== UPLOAD_ERR_NO_FILE) {
            if ($file['error'] !== UPLOAD_ERR_OK) {
                $this->setFlash('error', 'File upload failed (error code ' . (int)$file['error'] . ').');
                return null;
            }

            if (($file['size'] ?? 0) > 10 * 1024 * 1024) {
                $this->setFlash('error', 'Uploaded image must be smaller than 10 MB.');
                return null;
            }

            $mimeToExt = [
                'image/jpeg' => 'jpg',
                'image/png' => 'png',
                'image/webp' => 'webp',
                'image/gif' => 'gif'
            ];

            $finfo = new \finfo(FILEINFO_MIME_TYPE);
            $mime = $finfo->file($file['tmp_name']);
            if (!isset($mimeToExt[$mime])) {
                $this->setFlash('error', 'Invalid image format. Only JPG, PNG, WEBP, and GIF are allowed.');
                return null;
            }

            $uploadDir = dirname(__DIR__, 3) . DIRECTORY_SEPARATOR . str_replace('/', DIRECTORY_SEPARATOR, self::UPLOAD_SUBDIR);
            if (!is_dir($uploadDir) && !mkdir($uploadDir, 0775, true)) {
                $this->setFlash('error', 'Unable to create gallery upload directory.');
                return null;
            }

            $filename = 'gallery_' . date('Ymd_His') . '_' . bin2hex(random_bytes(4)) . '.' . $mimeToExt[$mime];
            $destPath = $uploadDir . $filename;
            if (!move_uploaded_file($file['tmp_name'], $destPath)) {
                $this->setFlash('error', 'Failed to save uploaded image to server.');
                return null;
            }

            return self::UPLOAD_SUBDIR . $filename;
        }

        $manualUrl = trim((string)$this->request->input('image_url'));
        if ($manualUrl !== '') {
            return $manualUrl;
        }

        if (!$required && $fallbackPath !== '') {
            return $fallbackPath;
        }

        $this->setFlash('error', 'Please upload an image file or provide an image path.');
        return null;
    }

    private function deleteLocalUploadIfOwned(string $relativePath): void
    {
        $normalized = str_replace('\\', '/', $relativePath);
        if (strpos($normalized, self::UPLOAD_SUBDIR) !== 0) {
            return;
        }
        $fullPath = dirname(__DIR__, 3) . DIRECTORY_SEPARATOR . str_replace('/', DIRECTORY_SEPARATOR, $normalized);
        if (is_file($fullPath)) {
            @unlink($fullPath);
        }
    }
}
