<?php

namespace Database\Seeders;

use Igniter\Local\Models\Location;
use Igniter\Reservation\Models\DiningTable;
use Igniter\Reservation\Models\Reservation;
use Igniter\System\Models\Country;
use Igniter\System\Models\Currency;
use Igniter\System\Models\Language;
use Igniter\System\Models\Settings;
use Igniter\User\Facades\AdminAuth;
use Igniter\User\Models\Customer;
use Igniter\User\Models\CustomerGroup;
use Igniter\User\Models\User;
use Igniter\User\Models\UserGroup;
use Igniter\User\Models\UserRole;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use RuntimeException;

class TvgDemoDataSeeder extends Seeder
{
    public function run(): void
    {
        $this->ensureDemoSeedingIsAllowed();

        DB::transaction(function (): void {
            $country = Country::query()->where('iso_code_2', 'VN')->first();
            $location = Location::query()->orderBy('location_id')->first();
            $language = Language::query()->where('code', 'en')->first();
            $ownerRole = UserRole::query()->where('code', 'owner')->first();
            $ownerGroup = UserGroup::query()->where('user_group_name', 'Owners')->first();
            $customerGroup = CustomerGroup::query()->where('is_default', true)->first();
            $diningTables = DiningTable::query()
                ->where('is_enabled', true)
                ->orderBy('id')
                ->limit(2)
                ->get();

            if (! $country || ! $location || ! $language || ! $ownerRole || ! $ownerGroup || ! $customerGroup || $diningTables->count() < 2) {
                throw new RuntimeException(
                    'TVG demo data requires the TastyIgniter reference data. Run php artisan igniter:up --force first.',
                );
            }

            $this->seedRestaurant($location, $country);
            $admin = $this->seedAdmin($location, $language, $ownerRole, $ownerGroup);
            $customers = $this->seedCustomers($customerGroup);
            $reservations = $this->seedReservations(
                $location,
                $admin,
                $ownerGroup,
                $customers,
                $diningTables->all(),
            );

            $this->seedWaitlist($location, $customers, $reservations);
            $this->seedPosAndKitchenStations($location);
        });

        $this->command?->info('TVG Dine local demo data seeded successfully.');
    }

    private function ensureDemoSeedingIsAllowed(): void
    {
        if (! app()->environment(['local', 'testing']) || ! config('tvg-demo.enabled')) {
            throw new RuntimeException(
                'TVG demo data is disabled. Use APP_ENV=local and set TVG_DEMO_DATA_ENABLED=true before running this seeder.',
            );
        }
    }

    private function seedRestaurant(Location $location, Country $country): void
    {
        $location->forceFill([
            'location_name' => 'TVG Dine Restaurant',
            'location_email' => 'contact@tvgdine.test',
            'location_telephone' => '0901234567',
            'location_address_1' => '123 Đường Nguyễn Huệ, Phường Bến Nghé',
            'location_city' => 'Quận 1',
            'location_state' => 'Thành phố Hồ Chí Minh',
            'location_postcode' => '700000',
            'location_country_id' => $country->getKey(),
            'location_status' => true,
        ])->saveQuietly();

        Country::updateDefault($country->getKey());

        $currency = Currency::query()->updateOrCreate(
            ['currency_code' => 'VND'],
            [
                'country_id' => $country->getKey(),
                'currency_name' => 'Vietnamese Dong',
                'currency_symbol' => '₫',
                'currency_rate' => 1,
                'symbol_position' => true,
                'thousand_sign' => '.',
                'decimal_sign' => ',',
                'decimal_position' => 0,
                'iso_alpha2' => 'VN',
                'iso_alpha3' => 'VNM',
                'iso_numeric' => 704,
                'currency_status' => true,
            ],
        );

        Currency::updateDefault($currency->getKey());

        Settings::set([
            'site_name' => 'TVG Dine Restaurant',
            'site_email' => 'contact@tvgdine.test',
            'sender_name' => 'TVG Dine Restaurant',
            'sender_email' => 'contact@tvgdine.test',
            'timezone' => 'Asia/Ho_Chi_Minh',
            'distance_unit' => 'km',
        ]);
    }

    private function seedAdmin(
        Location $location,
        Language $language,
        UserRole $ownerRole,
        UserGroup $ownerGroup,
    ): User {
        $email = (string) config('tvg-demo.admin.email');
        $admin = User::query()->where('email', $email)->first();

        if (! $admin) {
            $admin = AdminAuth::getProvider()->register([
                'name' => (string) config('tvg-demo.admin.name'),
                'email' => $email,
                'username' => (string) config('tvg-demo.admin.username'),
                'password' => (string) config('tvg-demo.admin.password'),
                'language_id' => $language->getKey(),
                'user_role_id' => $ownerRole->getKey(),
                'super_user' => true,
                'groups' => [$ownerGroup->getKey()],
                'locations' => [$location->getKey()],
            ], true);
        }

        $admin->forceFill([
            'name' => (string) config('tvg-demo.admin.name'),
            'language_id' => $language->getKey(),
            'user_role_id' => $ownerRole->getKey(),
            'super_user' => true,
            'status' => true,
            'is_activated' => true,
            'activated_at' => $admin->activated_at ?? now(),
        ])->save();

        $admin->groups()->sync([$ownerGroup->getKey()]);
        $admin->locations()->sync([$location->getKey()]);

        return $admin;
    }

    /**
     * @return array<string, Customer>
     */
    private function seedCustomers(CustomerGroup $customerGroup): array
    {
        $definitions = [
            'minh_anh' => [
                'first_name' => 'Nguyễn Minh',
                'last_name' => 'Anh',
                'email' => 'customer@tvgdine.test',
                'telephone' => '0902345678',
                'newsletter' => true,
            ],
            'thu_ha' => [
                'first_name' => 'Phạm Thu',
                'last_name' => 'Hà',
                'email' => 'thuha@tvgdine.test',
                'telephone' => '0903456789',
                'newsletter' => true,
            ],
            'hoang_nam' => [
                'first_name' => 'Lê Hoàng',
                'last_name' => 'Nam',
                'email' => 'hoangnam@tvgdine.test',
                'telephone' => '0904567890',
                'newsletter' => false,
            ],
        ];

        $customers = [];

        foreach ($definitions as $key => $definition) {
            $customer = Customer::query()->firstOrNew(['email' => $definition['email']]);
            $isNewCustomer = ! $customer->exists;

            $customer->forceFill($definition + [
                'customer_group_id' => $customerGroup->getKey(),
                'status' => true,
                'is_activated' => true,
                'activated_at' => $customer->activated_at ?? now(),
                'ip_address' => '127.0.0.1',
            ]);

            if ($isNewCustomer) {
                $customer->password = (string) config('tvg-demo.customer_password');
            }

            $customer->save();
            $customers[$key] = $customer;
        }

        return $customers;
    }

    /**
     * @param  array<string, Customer>  $customers
     * @param  array<int, DiningTable>  $diningTables
     * @return array<string, Reservation>
     */
    private function seedReservations(
        Location $location,
        User $admin,
        UserGroup $ownerGroup,
        array $customers,
        array $diningTables,
    ): array {
        request()->server->set('REMOTE_ADDR', '127.0.0.1');
        request()->headers->set('User-Agent', 'TVG Dine demo seeder');

        $definitions = [
            'confirmed' => [
                'customer' => $customers['minh_anh'],
                'table' => $diningTables[0],
                'reserve_date' => today()->addDay()->toDateString(),
                'reserve_time' => '19:00',
                'guest_num' => 2,
                'status_id' => (int) setting('confirmed_reservation_status'),
                'comment' => '[TVG-DEMO:RESERVATION-001] Bàn yên tĩnh gần cửa sổ.',
            ],
            'pending' => [
                'customer' => $customers['thu_ha'],
                'table' => $diningTables[1],
                'reserve_date' => today()->addDays(2)->toDateString(),
                'reserve_time' => '12:00',
                'guest_num' => 4,
                'status_id' => (int) setting('default_reservation_status'),
                'comment' => '[TVG-DEMO:RESERVATION-002] Khách cần ghế trẻ em.',
            ],
        ];

        $reservations = [];

        foreach ($definitions as $key => $definition) {
            /** @var Customer $customer */
            $customer = $definition['customer'];
            /** @var DiningTable $diningTable */
            $diningTable = $definition['table'];
            $hash = md5('tvg-dine-demo-'.$key);

            $reservation = Reservation::query()->where('hash', $hash)->first()
                ?? Reservation::query()->where('comment', $definition['comment'])->first()
                ?? new Reservation;

            $reservation->forceFill([
                'location_id' => $location->getKey(),
                'table_id' => $diningTable->getKey(),
                'customer_id' => $customer->getKey(),
                'first_name' => $customer->first_name,
                'last_name' => $customer->last_name,
                'email' => $customer->email,
                'telephone' => $customer->telephone,
                'reserve_date' => $definition['reserve_date'],
                'reserve_time' => $definition['reserve_time'],
                'guest_num' => $definition['guest_num'],
                'duration' => 90,
                'status_id' => $definition['status_id'],
                'status_updated_at' => now(),
                'assignee_id' => $admin->getKey(),
                'assignee_group_id' => $ownerGroup->getKey(),
                'notify' => false,
                'processed' => false,
                'comment' => $definition['comment'],
            ])->save();

            DB::table('reservations')
                ->where('reservation_id', $reservation->getKey())
                ->update([
                    'hash' => $hash,
                    'ip_address' => '127.0.0.1',
                    'user_agent' => 'TVG Dine demo seeder',
                ]);

            DB::table('reservation_tables')
                ->where('reservation_id', $reservation->getKey())
                ->delete();
            DB::table('reservation_tables')->insert([
                'reservation_id' => $reservation->getKey(),
                'dining_table_id' => $diningTable->getKey(),
                'table_id' => $diningTable->getKey(),
            ]);

            $reservation->forceFill(['hash' => $hash]);
            $reservations[$key] = $reservation;
        }

        return $reservations;
    }

    /**
     * @param  array<string, Customer>  $customers
     * @param  array<string, Reservation>  $reservations
     */
    private function seedWaitlist(Location $location, array $customers, array $reservations): void
    {
        $timestamp = now();

        DB::table('tvg_waitlist_entries')->updateOrInsert(
            ['public_id' => '10000000-0000-4000-8000-000000000001'],
            [
                'location_id' => $location->getKey(),
                'customer_id' => $customers['hoang_nam']->getKey(),
                'reservation_id' => null,
                'guest_name' => $customers['hoang_nam']->full_name,
                'telephone' => $customers['hoang_nam']->telephone,
                'email' => $customers['hoang_nam']->email,
                'party_size' => 3,
                'quoted_wait_minutes' => 20,
                'priority' => 0,
                'status' => 'waiting',
                'source' => 'walk_in',
                'notes' => '[TVG-DEMO] Khách ưu tiên khu vực không hút thuốc.',
                'notified_at' => null,
                'seated_at' => null,
                'cancelled_at' => null,
                'created_at' => $timestamp->copy()->subMinutes(10),
                'updated_at' => $timestamp,
            ],
        );

        DB::table('tvg_waitlist_entries')->updateOrInsert(
            ['public_id' => '10000000-0000-4000-8000-000000000002'],
            [
                'location_id' => $location->getKey(),
                'customer_id' => $customers['minh_anh']->getKey(),
                'reservation_id' => $reservations['confirmed']->getKey(),
                'guest_name' => $customers['minh_anh']->full_name,
                'telephone' => $customers['minh_anh']->telephone,
                'email' => $customers['minh_anh']->email,
                'party_size' => 2,
                'quoted_wait_minutes' => 5,
                'priority' => 1,
                'status' => 'notified',
                'source' => 'reservation',
                'notes' => '[TVG-DEMO] Đã nhắn khách đến quầy lễ tân.',
                'notified_at' => $timestamp,
                'seated_at' => null,
                'cancelled_at' => null,
                'created_at' => $timestamp->copy()->subMinutes(5),
                'updated_at' => $timestamp,
            ],
        );
    }

    private function seedPosAndKitchenStations(Location $location): void
    {
        $timestamp = now();

        DB::table('tvg_pos_terminals')->updateOrInsert(
            ['location_id' => $location->getKey(), 'code' => 'POS-01'],
            [
                'public_id' => '20000000-0000-4000-8000-000000000001',
                'name' => 'Quầy thu ngân chính',
                'device_uid' => 'tvg-demo-pos-01',
                'status' => 'active',
                'last_seen_at' => $timestamp,
                'settings' => json_encode(['currency' => 'VND', 'receipt_printer' => 'Demo Printer'], JSON_THROW_ON_ERROR),
                'created_at' => $timestamp,
                'updated_at' => $timestamp,
            ],
        );

        $stations = [
            [
                'code' => 'HOT',
                'name' => 'Bếp nóng',
                'display_color' => '#EF4444',
                'priority' => 10,
            ],
            [
                'code' => 'BAR',
                'name' => 'Quầy đồ uống',
                'display_color' => '#3B82F6',
                'priority' => 20,
            ],
        ];

        foreach ($stations as $station) {
            DB::table('tvg_kitchen_stations')->updateOrInsert(
                ['location_id' => $location->getKey(), 'code' => $station['code']],
                $station + [
                    'is_active' => true,
                    'settings' => json_encode(['demo' => true], JSON_THROW_ON_ERROR),
                    'created_at' => $timestamp,
                    'updated_at' => $timestamp,
                ],
            );
        }
    }
}
