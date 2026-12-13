<?php

declare(strict_types=1);

namespace Surface\NativeMaps;

use Surface\Native;
use Surface\NativeRequest;

final class NativeMaps
{
    public static function show(float $latitude, float $longitude, string $label = ''): NativeRequest
    {
        if (!is_finite($latitude) || !is_finite($longitude) || abs($latitude) > 90 || abs($longitude) > 180) {
            throw new \InvalidArgumentException('Invalid show arguments.');
        }
        return Native::request('native_maps', 'show', compact('latitude', 'longitude', 'label'));
    }

    public static function directions(float $latitude, float $longitude): NativeRequest
    {
        if (!is_finite($latitude) || !is_finite($longitude) || abs($latitude) > 90 || abs($longitude) > 180) {
            throw new \InvalidArgumentException('Invalid directions arguments.');
        }
        return Native::request('native_maps', 'directions', compact('latitude', 'longitude'));
    }

    public static function search(string $query): NativeRequest
    {
        if (trim($query) === '') {
            throw new \InvalidArgumentException('Invalid search arguments.');
        }
        return Native::request('native_maps', 'search', compact('query'));
    }
}
