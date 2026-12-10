<?php
namespace App\Controllers\Admin;

use App\Core\Controller;
use App\Core\Logger;
use App\Models\ProjectTeam;
use App\Models\SiteSetting;

class TeamAdminController extends Controller
{
    public function index(): void
    {
        $this->requireAuth();
        $members = ProjectTeam::getMembersWithPhotos();

        $this->render('admin.team.index', [
            'pageTitle' => 'Project Team Photos (4.5H x 4.3W)',
            'members' => $members
        ], 'admin');
    }

    public function upload(string $sno): void
    {
        $this->requireAuth();
        if (!$this->validateCsrf()) {
            $this->redirect('admin/team');
            return;
        }

        $member = ProjectTeam::findBySno($sno);
        if (!$member) {
            $this->setFlash('error', 'Team member not found.');
            $this->redirect('admin/team');
            return;
        }

        $file = $this->request->file('photo_file');
        if (!is_array($file) || ($file['error'] ?? UPLOAD_ERR_NO_FILE) === UPLOAD_ERR_NO_FILE) {
            $this->setFlash('error', 'Please select a photo file to upload.');
            $this->redirect('admin/team');
            return;
        }

        if ($file['error'] !== UPLOAD_ERR_OK) {
            $this->setFlash('error', 'Upload failed (error code ' . (int)$file['error'] . ').');
            $this->redirect('admin/team');
            return;
        }

        if (($file['size'] ?? 0) > 10 * 1024 * 1024) {
            $this->setFlash('error', 'Image file must be smaller than 10 MB.');
            $this->redirect('admin/team');
            return;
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
            $this->setFlash('error', 'Invalid file type. Allowed formats: JPG, PNG, WEBP, GIF.');
            $this->redirect('admin/team');
            return;
        }

        $uploadDir = dirname(__DIR__, 3) . DIRECTORY_SEPARATOR . str_replace('/', DIRECTORY_SEPARATOR, ProjectTeam::UPLOAD_DIR);
        if (!is_dir($uploadDir) && !mkdir($uploadDir, 0775, true)) {
            $this->setFlash('error', 'Unable to create team photos directory.');
            $this->redirect('admin/team');
            return;
        }

        $oldPath = SiteSetting::get("team_photo_{$sno}", '');
        $filename = 'member_' . $sno . '_' . date('Ymd_His') . '.' . $mimeToExt[$mime];
        $destPath = $uploadDir . $filename;

        if (!move_uploaded_file($file['tmp_name'], $destPath)) {
            $this->setFlash('error', 'Failed to save uploaded team photo.');
            $this->redirect('admin/team');
            return;
        }

        $relativePath = ProjectTeam::UPLOAD_DIR . $filename;
        SiteSetting::setValue(
            "team_photo_{$sno}",
            $relativePath,
            'team',
            'text',
            "Team Member {$sno} Photo",
            "Portrait photo for {$member['rank']} {$member['name']}"
        );

        $this->deleteOwnedFile($oldPath);
        Logger::log('update', 'team_photos', (int)$sno, "Updated photo for {$member['rank']} {$member['name']}");
        $this->setFlash('success', "Photo updated for {$member['rank']} {$member['name']} ({$member['svc']}).");
        $this->redirect('admin/team');
    }

    public function delete(string $sno): void
    {
        $this->requireAuth();
        if ($this->request->isPost() && !$this->validateCsrf()) {
            $this->redirect('admin/team');
            return;
        }

        $member = ProjectTeam::findBySno($sno);
        if ($member) {
            $oldPath = SiteSetting::get("team_photo_{$sno}", '');
            $this->deleteOwnedFile($oldPath);
            SiteSetting::setValue("team_photo_{$sno}", '');
            Logger::log('delete', 'team_photos', (int)$sno, "Removed photo for {$member['rank']} {$member['name']}");
            $this->setFlash('success', "Photo removed for {$member['rank']} {$member['name']}.");
        }

        $this->redirect('admin/team');
    }

    private function deleteOwnedFile(string $relativePath): void
    {
        $normalized = str_replace('\\', '/', trim($relativePath));
        if ($normalized === '' || strpos($normalized, ProjectTeam::UPLOAD_DIR) !== 0) {
            return;
        }
        $fullPath = dirname(__DIR__, 3) . DIRECTORY_SEPARATOR . str_replace('/', DIRECTORY_SEPARATOR, $normalized);
        if (is_file($fullPath)) {
            @unlink($fullPath);
        }
    }
}
