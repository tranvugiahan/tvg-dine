<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class TvgReferenceDataSeeder extends Seeder
{
    public function run(): void
    {
        $timestamp = now();

        $units = [
            ['code' => 'g', 'name' => 'Gram', 'symbol' => 'g', 'category' => 'weight', 'decimal_places' => 3],
            ['code' => 'kg', 'name' => 'Kilogram', 'symbol' => 'kg', 'category' => 'weight', 'decimal_places' => 3],
            ['code' => 'ml', 'name' => 'Millilitre', 'symbol' => 'ml', 'category' => 'volume', 'decimal_places' => 3],
            ['code' => 'l', 'name' => 'Litre', 'symbol' => 'L', 'category' => 'volume', 'decimal_places' => 3],
            ['code' => 'piece', 'name' => 'Piece', 'symbol' => 'pcs', 'category' => 'count', 'decimal_places' => 0],
            ['code' => 'portion', 'name' => 'Portion', 'symbol' => 'portion', 'category' => 'count', 'decimal_places' => 0],
            ['code' => 'box', 'name' => 'Box', 'symbol' => 'box', 'category' => 'count', 'decimal_places' => 0],
            ['code' => 'bottle', 'name' => 'Bottle', 'symbol' => 'bottle', 'category' => 'count', 'decimal_places' => 0],
        ];

        DB::table('tvg_units')->upsert(
            array_map(fn (array $unit): array => $unit + [
                'is_active' => true,
                'created_at' => $timestamp,
                'updated_at' => $timestamp,
            ], $units),
            ['code'],
            ['name', 'symbol', 'category', 'decimal_places', 'is_active', 'updated_at'],
        );
    }
}
