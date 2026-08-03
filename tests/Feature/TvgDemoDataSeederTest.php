<?php

namespace Tests\Feature;

use Database\Seeders\TvgDemoDataSeeder;
use Illuminate\Foundation\Testing\DatabaseTransactions;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use RuntimeException;
use Tests\TestCase;

class TvgDemoDataSeederTest extends TestCase
{
    use DatabaseTransactions;

    public function test_demo_data_must_be_explicitly_enabled(): void
    {
        config()->set('tvg-demo.enabled', false);

        $this->expectException(RuntimeException::class);
        $this->seed(TvgDemoDataSeeder::class);
    }

    public function test_demo_data_can_be_seeded_more_than_once_without_duplicates(): void
    {
        config()->set([
            'tvg-demo.enabled' => true,
            'tvg-demo.admin.name' => 'TVG Seeder Test Admin',
            'tvg-demo.admin.username' => 'tvg_seeder_test_admin',
            'tvg-demo.admin.email' => 'seeder-test-admin@tvgdine.test',
            'tvg-demo.admin.password' => 'SeederTest@2026!',
        ]);

        $this->seed(TvgDemoDataSeeder::class);
        $this->seed(TvgDemoDataSeeder::class);

        $admin = DB::table('admin_users')
            ->where('email', 'seeder-test-admin@tvgdine.test')
            ->first();

        $this->assertNotNull($admin);
        $this->assertTrue(Hash::check('SeederTest@2026!', $admin->password));
        $this->assertSame(1, DB::table('admin_users')->where('email', $admin->email)->count());
        $this->assertSame(3, DB::table('customers')->whereIn('email', [
            'customer@tvgdine.test',
            'thuha@tvgdine.test',
            'hoangnam@tvgdine.test',
        ])->count());
        $this->assertSame(2, DB::table('reservations')->whereIn('hash', [
            md5('tvg-dine-demo-confirmed'),
            md5('tvg-dine-demo-pending'),
        ])->count());
        $this->assertSame(2, DB::table('tvg_waitlist_entries')->whereIn('public_id', [
            '10000000-0000-4000-8000-000000000001',
            '10000000-0000-4000-8000-000000000002',
        ])->count());
        $this->assertSame(1, DB::table('tvg_pos_terminals')->where('code', 'POS-01')->count());
        $this->assertSame(2, DB::table('tvg_kitchen_stations')->whereIn('code', ['HOT', 'BAR'])->count());
        $this->assertSame(1, DB::table('currencies')->where('currency_code', 'VND')->where('is_default', true)->count());
        $this->get('/')->assertOk();
    }
}
