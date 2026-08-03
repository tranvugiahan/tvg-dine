<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tvg_customer_preferences', function (Blueprint $table): void {
            $table->id();
            $table->unsignedBigInteger('customer_id')->index();
            $table->unsignedBigInteger('location_id')->nullable()->index();
            $table->date('birth_date')->nullable()->index();
            $table->unsignedBigInteger('preferred_dining_area_id')->nullable();
            $table->unsignedBigInteger('preferred_dining_table_id')->nullable();
            $table->string('preferred_seating')->nullable();
            $table->json('dietary_preferences')->nullable();
            $table->json('allergen_ids')->nullable();
            $table->json('favorite_menu_ids')->nullable();
            $table->boolean('email_marketing_consent')->default(false);
            $table->boolean('sms_marketing_consent')->default(false);
            $table->timestamp('marketing_consent_at')->nullable();
            $table->string('marketing_consent_source')->nullable();
            $table->text('service_notes')->nullable();
            $table->timestamps();

            $table->unique(['customer_id', 'location_id'], 'tvg_customer_location_preference_uq');
        });

        Schema::create('tvg_membership_tiers', function (Blueprint $table): void {
            $table->id();
            $table->string('code', 40)->unique();
            $table->string('name');
            $table->unsignedInteger('minimum_points')->default(0);
            $table->decimal('earning_rate', 12, 4)->default(1);
            $table->decimal('discount_percentage', 7, 4)->default(0);
            $table->unsignedSmallInteger('priority')->default(0);
            $table->boolean('is_active')->default(true);
            $table->json('benefits')->nullable();
            $table->timestamps();
        });

        Schema::create('tvg_customer_memberships', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->unsignedBigInteger('customer_id')->unique();
            $table->foreignId('tier_id')->constrained('tvg_membership_tiers')->restrictOnDelete();
            $table->string('membership_number', 40)->unique();
            $table->string('status', 32)->default('active');
            $table->unsignedBigInteger('points_balance')->default(0);
            $table->unsignedBigInteger('lifetime_points')->default(0);
            $table->date('joined_at');
            $table->date('expires_at')->nullable();
            $table->timestamps();

            $table->index(['tier_id', 'status'], 'tvg_membership_tier_status_idx');
        });

        Schema::create('tvg_loyalty_transactions', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->foreignId('membership_id')->constrained('tvg_customer_memberships')->restrictOnDelete();
            $table->unsignedBigInteger('location_id')->nullable()->index();
            $table->string('transaction_type', 32)->index();
            $table->bigInteger('points');
            $table->unsignedBigInteger('balance_after');
            $table->string('source_type', 100)->nullable();
            $table->unsignedBigInteger('source_id')->nullable();
            $table->unsignedBigInteger('performed_by_user_id')->nullable()->index();
            $table->timestamp('expires_at')->nullable();
            $table->text('description')->nullable();
            $table->timestamps();

            $table->index(['membership_id', 'created_at'], 'tvg_loyalty_member_created_idx');
            $table->index(['source_type', 'source_id'], 'tvg_loyalty_source_idx');
        });

        Schema::create('tvg_marketing_campaigns', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->string('code', 40)->unique();
            $table->string('name');
            $table->string('channel', 20);
            $table->string('status', 32)->default('draft');
            $table->string('subject')->nullable();
            $table->longText('content');
            $table->json('segment_rules')->nullable();
            $table->json('metadata')->nullable();
            $table->unsignedBigInteger('created_by_user_id')->index();
            $table->timestamp('scheduled_at')->nullable();
            $table->timestamp('started_at')->nullable();
            $table->timestamp('completed_at')->nullable();
            $table->timestamps();
        });

        Schema::create('tvg_campaign_recipients', function (Blueprint $table): void {
            $table->id();
            $table->foreignId('campaign_id')->constrained('tvg_marketing_campaigns')->cascadeOnDelete();
            $table->unsignedBigInteger('customer_id')->index();
            $table->string('destination');
            $table->string('status', 32)->default('pending');
            $table->string('provider_message_id')->nullable()->index();
            $table->timestamp('sent_at')->nullable();
            $table->timestamp('delivered_at')->nullable();
            $table->timestamp('opened_at')->nullable();
            $table->timestamp('clicked_at')->nullable();
            $table->timestamp('failed_at')->nullable();
            $table->text('failure_reason')->nullable();
            $table->timestamps();

            $table->unique(['campaign_id', 'customer_id'], 'tvg_campaign_customer_uq');
        });

        Schema::create('tvg_customer_recommendations', function (Blueprint $table): void {
            $table->id();
            $table->unsignedBigInteger('customer_id')->index();
            $table->unsignedBigInteger('location_id')->nullable()->index();
            $table->unsignedBigInteger('menu_id')->index();
            $table->decimal('score', 10, 6);
            $table->string('model_version', 64);
            $table->json('reasons')->nullable();
            $table->timestamp('generated_at');
            $table->timestamp('expires_at')->nullable();
            $table->timestamps();

            $table->unique(['customer_id', 'location_id', 'menu_id', 'model_version'], 'tvg_customer_menu_model_uq');
        });

        Schema::create('tvg_shift_templates', function (Blueprint $table): void {
            $table->id();
            $table->unsignedBigInteger('location_id')->index();
            $table->string('code', 40);
            $table->string('name');
            $table->time('start_time');
            $table->time('end_time');
            $table->unsignedSmallInteger('break_minutes')->default(0);
            $table->boolean('is_active')->default(true);
            $table->timestamps();

            $table->unique(['location_id', 'code'], 'tvg_shift_template_code_uq');
        });

        Schema::create('tvg_staff_shifts', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->unsignedBigInteger('location_id')->index();
            $table->unsignedBigInteger('user_id')->index();
            $table->foreignId('shift_template_id')->nullable()->constrained('tvg_shift_templates')->nullOnDelete();
            $table->unsignedBigInteger('assigned_role_id')->nullable()->index();
            $table->dateTime('starts_at');
            $table->dateTime('ends_at');
            $table->unsignedSmallInteger('break_minutes')->default(0);
            $table->string('status', 32)->default('scheduled');
            $table->unsignedBigInteger('created_by_user_id')->index();
            $table->text('notes')->nullable();
            $table->timestamps();

            $table->index(['location_id', 'starts_at', 'ends_at'], 'tvg_shift_location_time_idx');
            $table->index(['user_id', 'starts_at', 'ends_at'], 'tvg_shift_user_time_idx');
        });

        Schema::create('tvg_attendance_records', function (Blueprint $table): void {
            $table->id();
            $table->foreignId('staff_shift_id')->nullable()->constrained('tvg_staff_shifts')->nullOnDelete();
            $table->unsignedBigInteger('location_id')->index();
            $table->unsignedBigInteger('user_id')->index();
            $table->foreignId('terminal_id')->nullable()->constrained('tvg_pos_terminals')->nullOnDelete();
            $table->dateTime('clocked_in_at');
            $table->dateTime('clocked_out_at')->nullable();
            $table->unsignedSmallInteger('break_minutes')->default(0);
            $table->string('status', 32)->default('open');
            $table->string('clock_in_method', 32)->default('manual');
            $table->string('clock_out_method', 32)->nullable();
            $table->unsignedBigInteger('adjusted_by_user_id')->nullable()->index();
            $table->text('adjustment_reason')->nullable();
            $table->timestamps();

            $table->index(['user_id', 'clocked_in_at'], 'tvg_attendance_user_clock_idx');
        });

        Schema::create('tvg_performance_reviews', function (Blueprint $table): void {
            $table->id();
            $table->unsignedBigInteger('location_id')->nullable()->index();
            $table->unsignedBigInteger('user_id')->index();
            $table->unsignedBigInteger('reviewer_user_id')->index();
            $table->date('period_start');
            $table->date('period_end');
            $table->decimal('overall_score', 5, 2)->nullable();
            $table->json('scores')->nullable();
            $table->text('strengths')->nullable();
            $table->text('improvements')->nullable();
            $table->text('goals')->nullable();
            $table->string('status', 32)->default('draft');
            $table->timestamp('acknowledged_at')->nullable();
            $table->timestamps();

            $table->unique(['user_id', 'period_start', 'period_end'], 'tvg_review_user_period_uq');
        });

        Schema::create('tvg_training_records', function (Blueprint $table): void {
            $table->id();
            $table->unsignedBigInteger('user_id')->index();
            $table->unsignedBigInteger('location_id')->nullable()->index();
            $table->string('course_code', 64)->nullable();
            $table->string('course_name');
            $table->string('provider')->nullable();
            $table->string('status', 32)->default('assigned');
            $table->date('assigned_at')->nullable();
            $table->date('completed_at')->nullable();
            $table->date('expires_at')->nullable()->index();
            $table->decimal('score', 5, 2)->nullable();
            $table->string('certificate_reference')->nullable();
            $table->json('metadata')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tvg_training_records');
        Schema::dropIfExists('tvg_performance_reviews');
        Schema::dropIfExists('tvg_attendance_records');
        Schema::dropIfExists('tvg_staff_shifts');
        Schema::dropIfExists('tvg_shift_templates');
        Schema::dropIfExists('tvg_customer_recommendations');
        Schema::dropIfExists('tvg_campaign_recipients');
        Schema::dropIfExists('tvg_marketing_campaigns');
        Schema::dropIfExists('tvg_loyalty_transactions');
        Schema::dropIfExists('tvg_customer_memberships');
        Schema::dropIfExists('tvg_membership_tiers');
        Schema::dropIfExists('tvg_customer_preferences');
    }
};
