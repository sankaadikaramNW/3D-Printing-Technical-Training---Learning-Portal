<?php
namespace App\Models;

use App\Core\Model;

class SiteSetting extends Model
{
    protected string $table = 'site_settings';
    private static ?array $cache = null;

    public function getAllKeyValues(): array
    {
        $all = $this->all('setting_group ASC, id ASC');
        $map = [];
        foreach ($all as $item) {
            $map[$item['setting_key']] = $item['setting_value'];
        }
        return $map;
    }

    public static function get(string $key, string $default = ''): string
    {
        if (self::$cache === null) {
            $instance = new self();
            self::$cache = $instance->getAllKeyValues();
        }
        return array_key_exists($key, self::$cache)
            ? (string)self::$cache[$key]
            : $default;
    }

    public static function setValue(
        string $key,
        string $value,
        string $group = 'general',
        string $fieldType = 'text',
        string $label = '',
        string $description = ''
    ): void {
        $instance = new self();
        $existing = $instance->findBy('setting_key', $key);
        if ($existing) {
            $instance->update((int)$existing['id'], [
                'setting_value' => $value
            ]);
        } else {
            $instance->create([
                'setting_key' => $key,
                'setting_value' => $value,
                'setting_group' => $group,
                'field_type' => $fieldType,
                'label' => $label !== '' ? $label : $key,
                'description' => $description
            ]);
        }
        self::$cache = null;
    }
}
