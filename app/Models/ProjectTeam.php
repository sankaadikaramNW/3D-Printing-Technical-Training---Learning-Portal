<?php
namespace App\Models;

class ProjectTeam
{
    public const UPLOAD_DIR = 'assets/images/team/';

    public static function getMembers(): array
    {
        return [
            ['sno' => '01', 'svc' => '51837',   'rank' => 'LAC', 'name' => 'Adikaram NWAMSP'],
            ['sno' => '02', 'svc' => '51090',   'rank' => 'LAC', 'name' => 'Hammath HR'],
            ['sno' => '03', 'svc' => '51092',   'rank' => 'LAC', 'name' => 'Warnasooriya WMSN'],
            ['sno' => '04', 'svc' => '51836',   'rank' => 'LAC', 'name' => 'Sathruwan GKM'],
            ['sno' => '05', 'svc' => '51840',   'rank' => 'LAC', 'name' => 'Kavinda THD'],
            ['sno' => '06', 'svc' => 'AW/4609', 'rank' => 'LAC', 'name' => 'Premakumara RMPM'],
            ['sno' => '07', 'svc' => 'AW/4643', 'rank' => 'LAC', 'name' => 'Weththasinghe WANM'],
            ['sno' => '08', 'svc' => 'AW/4618', 'rank' => 'LAC', 'name' => 'Ranasinghe RSM'],
            ['sno' => '09', 'svc' => '51088',   'rank' => 'LAC', 'name' => 'Dayananda RDCS'],
        ];
    }

    public static function getMembersWithPhotos(): array
    {
        $root = dirname(__DIR__, 2) . DIRECTORY_SEPARATOR;
        $members = self::getMembers();

        foreach ($members as &$member) {
            $sno = $member['sno'];
            $settingPath = trim(SiteSetting::get("team_photo_{$sno}", ''));
            if ($settingPath !== '' && is_file($root . str_replace('/', DIRECTORY_SEPARATOR, $settingPath))) {
                $member['photo'] = $settingPath;
                continue;
            }

            // Fallback auto-discovery by S/No or Svc No inside assets/images/team/
            $safeSvc = str_replace(['/', '\\'], '-', $member['svc']);
            $member['photo'] = self::findLocalMemberPhoto($root, [$sno, (string)(int)$sno, $safeSvc]);
        }

        return $members;
    }

    public static function findBySno(string $sno): ?array
    {
        foreach (self::getMembers() as $member) {
            if ($member['sno'] === $sno) {
                return $member;
            }
        }
        return null;
    }

    private static function findLocalMemberPhoto(string $root, array $basenames): ?string
    {
        $exts = ['jpg', 'jpeg', 'png', 'webp'];
        foreach ($basenames as $base) {
            foreach ($exts as $ext) {
                $rel = self::UPLOAD_DIR . $base . '.' . $ext;
                if (is_file($root . str_replace('/', DIRECTORY_SEPARATOR, $rel))) {
                    return $rel;
                }
            }
        }
        return null;
    }
}
