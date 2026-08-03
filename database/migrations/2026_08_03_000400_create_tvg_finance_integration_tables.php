<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tvg_delivery_partners', function (Blueprint $table): void {
            $table->id();
            $table->string('code', 40)->unique();
            $table->string('name');
            $table->string('adapter_class')->nullable();
            $table->string('status', 32)->default('active');
            $table->json('settings')->nullable();
            $table->timestamps();
        });

        Schema::create('tvg_delivery_jobs', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->unsignedBigInteger('location_id')->index();
            $table->unsignedBigInteger('order_id')->index();
            $table->foreignId('delivery_partner_id')->nullable()->constrained('tvg_delivery_partners')->nullOnDelete();
            $table->string('external_reference')->nullable()->index();
            $table->string('status', 32)->default('pending');
            $table->string('driver_name')->nullable();
            $table->string('driver_telephone', 40)->nullable();
            $table->string('vehicle_plate', 32)->nullable();
            $table->decimal('delivery_fee', 19, 4)->default(0);
            $table->dateTime('estimated_pickup_at')->nullable();
            $table->dateTime('picked_up_at')->nullable();
            $table->dateTime('estimated_delivery_at')->nullable();
            $table->dateTime('delivered_at')->nullable();
            $table->decimal('current_latitude', 10, 7)->nullable();
            $table->decimal('current_longitude', 10, 7)->nullable();
            $table->json('metadata')->nullable();
            $table->timestamps();

            $table->index(['location_id', 'status', 'created_at'], 'tvg_delivery_location_status_idx');
        });

        Schema::create('tvg_delivery_events', function (Blueprint $table): void {
            $table->id();
            $table->foreignId('delivery_job_id')->constrained('tvg_delivery_jobs')->cascadeOnDelete();
            $table->string('event_type', 40);
            $table->string('from_status', 32)->nullable();
            $table->string('to_status', 32)->nullable();
            $table->decimal('latitude', 10, 7)->nullable();
            $table->decimal('longitude', 10, 7)->nullable();
            $table->json('payload')->nullable();
            $table->timestamp('occurred_at');

            $table->index(['delivery_job_id', 'occurred_at'], 'tvg_delivery_event_time_idx');
        });

        Schema::create('tvg_cash_movements', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->foreignId('cash_shift_id')->constrained('tvg_cash_shifts')->restrictOnDelete();
            $table->unsignedBigInteger('location_id')->index();
            $table->unsignedBigInteger('performed_by_user_id')->index();
            $table->unsignedBigInteger('approved_by_user_id')->nullable()->index();
            $table->string('movement_type', 32);
            $table->string('reason_code', 64);
            $table->string('currency_code', 3)->default('VND');
            $table->decimal('amount', 19, 4);
            $table->text('description')->nullable();
            $table->timestamp('occurred_at');
            $table->timestamps();

            $table->index(['cash_shift_id', 'occurred_at'], 'tvg_cash_movement_shift_idx');
        });

        Schema::create('tvg_daily_closings', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->string('closing_number', 40)->unique();
            $table->unsignedBigInteger('location_id')->index();
            $table->date('business_date');
            $table->unsignedBigInteger('closed_by_user_id')->index();
            $table->unsignedBigInteger('approved_by_user_id')->nullable()->index();
            $table->string('currency_code', 3)->default('VND');
            $table->decimal('gross_sales', 19, 4)->default(0);
            $table->decimal('discounts', 19, 4)->default(0);
            $table->decimal('refunds', 19, 4)->default(0);
            $table->decimal('taxes', 19, 4)->default(0);
            $table->decimal('service_charges', 19, 4)->default(0);
            $table->decimal('tips', 19, 4)->default(0);
            $table->decimal('net_sales', 19, 4)->default(0);
            $table->decimal('cash_expected', 19, 4)->default(0);
            $table->decimal('cash_actual', 19, 4)->default(0);
            $table->decimal('cash_variance', 19, 4)->default(0);
            $table->string('status', 32)->default('draft');
            $table->timestamp('closed_at')->nullable();
            $table->timestamp('approved_at')->nullable();
            $table->json('summary')->nullable();
            $table->timestamps();

            $table->unique(['location_id', 'business_date'], 'tvg_daily_closing_location_date_uq');
        });

        Schema::create('tvg_payment_reconciliations', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->string('reconciliation_number', 40)->unique();
            $table->unsignedBigInteger('location_id')->index();
            $table->string('payment_method', 64);
            $table->string('provider')->nullable();
            $table->date('period_start');
            $table->date('period_end');
            $table->string('currency_code', 3)->default('VND');
            $table->decimal('system_amount', 19, 4)->default(0);
            $table->decimal('provider_amount', 19, 4)->default(0);
            $table->decimal('fee_amount', 19, 4)->default(0);
            $table->decimal('variance_amount', 19, 4)->default(0);
            $table->string('status', 32)->default('open');
            $table->unsignedBigInteger('reconciled_by_user_id')->nullable()->index();
            $table->timestamp('reconciled_at')->nullable();
            $table->json('details')->nullable();
            $table->timestamps();

            $table->index(['location_id', 'period_start', 'period_end'], 'tvg_reconciliation_period_idx');
        });

        Schema::create('tvg_financial_journals', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->string('journal_number', 40)->unique();
            $table->unsignedBigInteger('location_id')->nullable()->index();
            $table->date('business_date')->index();
            $table->string('source_type', 100)->nullable();
            $table->unsignedBigInteger('source_id')->nullable();
            $table->string('status', 32)->default('draft');
            $table->string('description')->nullable();
            $table->unsignedBigInteger('created_by_user_id')->index();
            $table->unsignedBigInteger('posted_by_user_id')->nullable()->index();
            $table->timestamp('posted_at')->nullable();
            $table->timestamps();

            $table->index(['source_type', 'source_id'], 'tvg_financial_journal_source_idx');
        });

        Schema::create('tvg_financial_journal_lines', function (Blueprint $table): void {
            $table->id();
            $table->foreignId('journal_id')->constrained('tvg_financial_journals')->cascadeOnDelete();
            $table->string('account_code', 64)->index();
            $table->string('account_name');
            $table->string('currency_code', 3)->default('VND');
            $table->decimal('debit_amount', 19, 4)->default(0);
            $table->decimal('credit_amount', 19, 4)->default(0);
            $table->string('dimension_type', 64)->nullable();
            $table->string('dimension_value')->nullable();
            $table->text('description')->nullable();
            $table->timestamps();
        });

        Schema::create('tvg_integration_connections', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->unsignedBigInteger('location_id')->nullable()->index();
            $table->string('integration_type', 64);
            $table->string('provider', 64);
            $table->string('name');
            $table->string('status', 32)->default('inactive');
            $table->text('encrypted_credentials')->nullable();
            $table->json('settings')->nullable();
            $table->timestamp('last_synced_at')->nullable();
            $table->timestamp('last_failed_at')->nullable();
            $table->text('last_error')->nullable();
            $table->timestamps();

            $table->unique(['location_id', 'integration_type', 'provider'], 'tvg_connection_scope_uq');
        });

        Schema::create('tvg_webhook_deliveries', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->foreignId('connection_id')->nullable()->constrained('tvg_integration_connections')->nullOnDelete();
            $table->string('direction', 16);
            $table->string('event_type', 100)->index();
            $table->string('endpoint');
            $table->string('idempotency_key', 100)->nullable()->index();
            $table->unsignedSmallInteger('http_status')->nullable();
            $table->unsignedSmallInteger('attempt_count')->default(0);
            $table->string('status', 32)->default('pending');
            $table->json('headers')->nullable();
            $table->longText('payload')->nullable();
            $table->longText('response_body')->nullable();
            $table->timestamp('next_attempt_at')->nullable()->index();
            $table->timestamp('delivered_at')->nullable();
            $table->timestamp('failed_at')->nullable();
            $table->timestamps();

            $table->index(['status', 'next_attempt_at'], 'tvg_webhook_retry_idx');
        });

        Schema::create('tvg_idempotency_keys', function (Blueprint $table): void {
            $table->id();
            $table->string('scope', 64);
            $table->string('idempotency_key', 100);
            $table->string('request_hash', 64);
            $table->unsignedSmallInteger('response_status')->nullable();
            $table->longText('response_body')->nullable();
            $table->timestamp('locked_at')->nullable();
            $table->timestamp('completed_at')->nullable();
            $table->timestamp('expires_at')->index();
            $table->timestamps();

            $table->unique(['scope', 'idempotency_key'], 'tvg_idempotency_scope_key_uq');
        });

        Schema::create('tvg_audit_logs', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->unsignedBigInteger('location_id')->nullable()->index();
            $table->unsignedBigInteger('actor_user_id')->nullable()->index();
            $table->string('actor_type', 40)->default('admin_user');
            $table->unsignedBigInteger('terminal_id')->nullable()->index();
            $table->string('event_type', 100)->index();
            $table->string('auditable_type', 100);
            $table->string('auditable_id', 100);
            $table->string('request_id', 100)->nullable()->index();
            $table->string('ip_address', 45)->nullable();
            $table->text('user_agent')->nullable();
            $table->json('old_values')->nullable();
            $table->json('new_values')->nullable();
            $table->json('metadata')->nullable();
            $table->timestamp('occurred_at');

            $table->index(['auditable_type', 'auditable_id', 'occurred_at'], 'tvg_auditable_history_idx');
        });

        Schema::create('tvg_outbox_events', function (Blueprint $table): void {
            $table->id();
            $table->uuid('event_id')->unique();
            $table->string('aggregate_type', 100);
            $table->string('aggregate_id', 100);
            $table->string('event_type', 100)->index();
            $table->json('payload');
            $table->json('headers')->nullable();
            $table->unsignedSmallInteger('attempt_count')->default(0);
            $table->timestamp('available_at')->index();
            $table->timestamp('published_at')->nullable();
            $table->timestamp('failed_at')->nullable();
            $table->text('last_error')->nullable();
            $table->timestamps();

            $table->index(['published_at', 'available_at'], 'tvg_outbox_pending_idx');
            $table->index(['aggregate_type', 'aggregate_id'], 'tvg_outbox_aggregate_idx');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tvg_outbox_events');
        Schema::dropIfExists('tvg_audit_logs');
        Schema::dropIfExists('tvg_idempotency_keys');
        Schema::dropIfExists('tvg_webhook_deliveries');
        Schema::dropIfExists('tvg_integration_connections');
        Schema::dropIfExists('tvg_financial_journal_lines');
        Schema::dropIfExists('tvg_financial_journals');
        Schema::dropIfExists('tvg_payment_reconciliations');
        Schema::dropIfExists('tvg_daily_closings');
        Schema::dropIfExists('tvg_cash_movements');
        Schema::dropIfExists('tvg_delivery_events');
        Schema::dropIfExists('tvg_delivery_jobs');
        Schema::dropIfExists('tvg_delivery_partners');
    }
};
