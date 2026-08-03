<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tvg_waitlist_entries', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->unsignedBigInteger('location_id')->index();
            $table->unsignedBigInteger('customer_id')->nullable()->index();
            $table->unsignedBigInteger('reservation_id')->nullable()->index();
            $table->string('guest_name');
            $table->string('telephone', 40);
            $table->string('email', 96)->nullable();
            $table->unsignedSmallInteger('party_size');
            $table->unsignedSmallInteger('quoted_wait_minutes')->nullable();
            $table->unsignedSmallInteger('priority')->default(0);
            $table->string('status', 32)->default('waiting');
            $table->string('source', 32)->default('walk_in');
            $table->text('notes')->nullable();
            $table->timestamp('notified_at')->nullable();
            $table->timestamp('seated_at')->nullable();
            $table->timestamp('cancelled_at')->nullable();
            $table->timestamps();

            $table->index(['location_id', 'status', 'created_at'], 'tvg_waitlist_location_status_idx');
        });

        Schema::create('tvg_table_sessions', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->string('session_number', 40)->unique();
            $table->unsignedBigInteger('location_id')->index();
            $table->unsignedBigInteger('dining_table_id')->index();
            $table->unsignedBigInteger('reservation_id')->nullable()->index();
            $table->unsignedBigInteger('waitlist_entry_id')->nullable()->index();
            $table->unsignedBigInteger('customer_id')->nullable()->index();
            $table->unsignedBigInteger('primary_order_id')->nullable()->index();
            $table->unsignedSmallInteger('party_size');
            $table->string('status', 32)->default('seated');
            $table->timestamp('seated_at');
            $table->timestamp('closed_at')->nullable();
            $table->text('notes')->nullable();
            $table->timestamps();

            $table->foreign('waitlist_entry_id')->references('id')->on('tvg_waitlist_entries')->nullOnDelete();
            $table->index(['location_id', 'status', 'seated_at'], 'tvg_table_session_location_status_idx');
        });

        Schema::create('tvg_pos_terminals', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->unsignedBigInteger('location_id')->index();
            $table->string('code', 40);
            $table->string('name');
            $table->string('device_uid')->nullable()->unique();
            $table->string('status', 32)->default('active');
            $table->timestamp('last_seen_at')->nullable();
            $table->json('settings')->nullable();
            $table->timestamps();

            $table->unique(['location_id', 'code'], 'tvg_terminal_location_code_uq');
        });

        Schema::create('tvg_cash_shifts', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->string('shift_number', 40)->unique();
            $table->foreignId('terminal_id')->constrained('tvg_pos_terminals')->restrictOnDelete();
            $table->unsignedBigInteger('location_id')->index();
            $table->unsignedBigInteger('opened_by_user_id')->index();
            $table->unsignedBigInteger('closed_by_user_id')->nullable()->index();
            $table->string('currency_code', 3)->default('VND');
            $table->decimal('opening_cash', 19, 4)->default(0);
            $table->decimal('cash_sales', 19, 4)->default(0);
            $table->decimal('cash_in', 19, 4)->default(0);
            $table->decimal('cash_out', 19, 4)->default(0);
            $table->decimal('expected_cash', 19, 4)->default(0);
            $table->decimal('actual_cash', 19, 4)->nullable();
            $table->decimal('difference_amount', 19, 4)->nullable();
            $table->string('status', 32)->default('open');
            $table->timestamp('opened_at');
            $table->timestamp('closed_at')->nullable();
            $table->text('notes')->nullable();
            $table->timestamps();

            $table->index(['location_id', 'status', 'opened_at'], 'tvg_cash_shift_location_status_idx');
        });

        Schema::create('tvg_bills', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->string('bill_number', 40)->unique();
            $table->unsignedBigInteger('location_id')->index();
            $table->unsignedBigInteger('order_id')->index();
            $table->foreignId('table_session_id')->nullable()->constrained('tvg_table_sessions')->nullOnDelete();
            $table->unsignedBigInteger('original_bill_id')->nullable()->index();
            $table->unsignedBigInteger('merged_into_bill_id')->nullable()->index();
            $table->unsignedBigInteger('opened_by_user_id')->index();
            $table->unsignedBigInteger('closed_by_user_id')->nullable()->index();
            $table->string('status', 32)->default('open');
            $table->string('currency_code', 3)->default('VND');
            $table->decimal('subtotal', 19, 4)->default(0);
            $table->decimal('discount_amount', 19, 4)->default(0);
            $table->decimal('tax_amount', 19, 4)->default(0);
            $table->decimal('service_charge_amount', 19, 4)->default(0);
            $table->decimal('tip_amount', 19, 4)->default(0);
            $table->decimal('total_amount', 19, 4)->default(0);
            $table->decimal('paid_amount', 19, 4)->default(0);
            $table->decimal('balance_amount', 19, 4)->default(0);
            $table->timestamp('opened_at');
            $table->timestamp('closed_at')->nullable();
            $table->timestamps();

            $table->index(['order_id', 'status'], 'tvg_bill_order_status_idx');
        });

        Schema::create('tvg_bill_items', function (Blueprint $table): void {
            $table->id();
            $table->foreignId('bill_id')->constrained('tvg_bills')->cascadeOnDelete();
            $table->unsignedBigInteger('order_menu_id')->index();
            $table->unsignedBigInteger('menu_id')->nullable()->index();
            $table->string('item_name');
            $table->decimal('quantity', 12, 3);
            $table->decimal('unit_price', 19, 4);
            $table->decimal('discount_amount', 19, 4)->default(0);
            $table->decimal('tax_amount', 19, 4)->default(0);
            $table->decimal('total_amount', 19, 4);
            $table->json('options')->nullable();
            $table->timestamps();

            $table->unique(['bill_id', 'order_menu_id'], 'tvg_bill_item_order_menu_uq');
        });

        Schema::create('tvg_bill_payments', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->foreignId('bill_id')->constrained('tvg_bills')->cascadeOnDelete();
            $table->foreignId('cash_shift_id')->nullable()->constrained('tvg_cash_shifts')->nullOnDelete();
            $table->unsignedBigInteger('payment_log_id')->nullable()->index();
            $table->unsignedBigInteger('processed_by_user_id')->index();
            $table->string('payment_method', 64);
            $table->string('provider_reference')->nullable()->index();
            $table->string('idempotency_key', 100)->nullable()->unique();
            $table->string('currency_code', 3)->default('VND');
            $table->decimal('amount', 19, 4);
            $table->decimal('tendered_amount', 19, 4)->nullable();
            $table->decimal('change_amount', 19, 4)->default(0);
            $table->decimal('refunded_amount', 19, 4)->default(0);
            $table->string('status', 32)->default('pending');
            $table->timestamp('paid_at')->nullable();
            $table->json('metadata')->nullable();
            $table->timestamps();

            $table->index(['bill_id', 'status'], 'tvg_bill_payment_status_idx');
        });

        Schema::create('tvg_refunds', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->string('refund_number', 40)->unique();
            $table->foreignId('bill_payment_id')->constrained('tvg_bill_payments')->restrictOnDelete();
            $table->unsignedBigInteger('order_id')->index();
            $table->unsignedBigInteger('requested_by_user_id')->index();
            $table->unsignedBigInteger('approved_by_user_id')->nullable()->index();
            $table->unsignedBigInteger('processed_by_user_id')->nullable()->index();
            $table->decimal('amount', 19, 4);
            $table->string('reason_code', 64);
            $table->text('reason')->nullable();
            $table->string('provider_reference')->nullable();
            $table->string('status', 32)->default('requested');
            $table->timestamp('approved_at')->nullable();
            $table->timestamp('processed_at')->nullable();
            $table->timestamps();
        });

        Schema::create('tvg_kitchen_stations', function (Blueprint $table): void {
            $table->id();
            $table->unsignedBigInteger('location_id')->index();
            $table->string('code', 40);
            $table->string('name');
            $table->string('display_color', 16)->nullable();
            $table->unsignedSmallInteger('priority')->default(0);
            $table->boolean('is_active')->default(true);
            $table->json('settings')->nullable();
            $table->timestamps();

            $table->unique(['location_id', 'code'], 'tvg_kitchen_station_code_uq');
        });

        Schema::create('tvg_kitchen_station_categories', function (Blueprint $table): void {
            $table->id();
            $table->foreignId('station_id')->constrained('tvg_kitchen_stations')->cascadeOnDelete();
            $table->unsignedBigInteger('menu_category_id')->index();
            $table->timestamps();

            $table->unique(['station_id', 'menu_category_id'], 'tvg_station_category_uq');
        });

        Schema::create('tvg_kitchen_tickets', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->foreignId('station_id')->constrained('tvg_kitchen_stations')->restrictOnDelete();
            $table->unsignedBigInteger('location_id')->index();
            $table->unsignedBigInteger('order_id')->index();
            $table->unsignedBigInteger('order_menu_id')->nullable()->index();
            $table->unsignedInteger('sequence')->default(1);
            $table->unsignedSmallInteger('priority')->default(0);
            $table->string('status', 32)->default('queued');
            $table->unsignedInteger('target_seconds')->nullable();
            $table->timestamp('queued_at');
            $table->timestamp('started_at')->nullable();
            $table->timestamp('ready_at')->nullable();
            $table->timestamp('completed_at')->nullable();
            $table->timestamp('held_at')->nullable();
            $table->text('notes')->nullable();
            $table->timestamps();

            $table->index(['station_id', 'status', 'priority', 'queued_at'], 'tvg_kitchen_queue_idx');
        });

        Schema::create('tvg_kitchen_ticket_events', function (Blueprint $table): void {
            $table->id();
            $table->foreignId('ticket_id')->constrained('tvg_kitchen_tickets')->cascadeOnDelete();
            $table->unsignedBigInteger('user_id')->nullable()->index();
            $table->string('event_type', 40);
            $table->string('from_status', 32)->nullable();
            $table->string('to_status', 32)->nullable();
            $table->json('payload')->nullable();
            $table->timestamp('occurred_at');

            $table->index(['ticket_id', 'occurred_at'], 'tvg_kitchen_ticket_event_idx');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tvg_kitchen_ticket_events');
        Schema::dropIfExists('tvg_kitchen_tickets');
        Schema::dropIfExists('tvg_kitchen_station_categories');
        Schema::dropIfExists('tvg_kitchen_stations');
        Schema::dropIfExists('tvg_refunds');
        Schema::dropIfExists('tvg_bill_payments');
        Schema::dropIfExists('tvg_bill_items');
        Schema::dropIfExists('tvg_bills');
        Schema::dropIfExists('tvg_cash_shifts');
        Schema::dropIfExists('tvg_pos_terminals');
        Schema::dropIfExists('tvg_table_sessions');
        Schema::dropIfExists('tvg_waitlist_entries');
    }
};
