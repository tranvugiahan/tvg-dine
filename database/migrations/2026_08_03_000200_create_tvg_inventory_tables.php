<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tvg_units', function (Blueprint $table): void {
            $table->id();
            $table->string('code', 20)->unique();
            $table->string('name', 100);
            $table->string('symbol', 20);
            $table->string('category', 32);
            $table->unsignedTinyInteger('decimal_places')->default(3);
            $table->boolean('is_active')->default(true);
            $table->timestamps();
        });

        Schema::create('tvg_menu_nutrition', function (Blueprint $table): void {
            $table->id();
            $table->unsignedBigInteger('menu_id')->unique();
            $table->decimal('serving_size', 12, 3)->nullable();
            $table->string('serving_unit', 20)->nullable();
            $table->decimal('calories_kcal', 12, 3)->nullable();
            $table->decimal('protein_g', 12, 3)->nullable();
            $table->decimal('carbohydrate_g', 12, 3)->nullable();
            $table->decimal('fat_g', 12, 3)->nullable();
            $table->decimal('fiber_g', 12, 3)->nullable();
            $table->decimal('sodium_mg', 12, 3)->nullable();
            $table->json('additional_nutrients')->nullable();
            $table->timestamps();
        });

        Schema::create('tvg_menu_ingredients', function (Blueprint $table): void {
            $table->id();
            $table->unsignedBigInteger('menu_id')->index();
            $table->unsignedBigInteger('ingredient_id')->index();
            $table->foreignId('unit_id')->constrained('tvg_units')->restrictOnDelete();
            $table->decimal('quantity', 19, 6);
            $table->decimal('waste_percentage', 7, 4)->default(0);
            $table->boolean('is_optional')->default(false);
            $table->timestamps();

            $table->unique(['menu_id', 'ingredient_id'], 'tvg_menu_ingredient_uq');
        });

        Schema::create('tvg_menu_combos', function (Blueprint $table): void {
            $table->id();
            $table->unsignedBigInteger('menu_id')->unique();
            $table->string('pricing_mode', 32)->default('fixed');
            $table->unsignedSmallInteger('minimum_items')->default(1);
            $table->unsignedSmallInteger('maximum_items')->nullable();
            $table->boolean('is_active')->default(true);
            $table->json('settings')->nullable();
            $table->timestamps();
        });

        Schema::create('tvg_menu_combo_items', function (Blueprint $table): void {
            $table->id();
            $table->foreignId('combo_id')->constrained('tvg_menu_combos')->cascadeOnDelete();
            $table->unsignedBigInteger('child_menu_id')->index();
            $table->string('group_name')->default('default');
            $table->unsignedSmallInteger('minimum_quantity')->default(0);
            $table->unsignedSmallInteger('maximum_quantity')->default(1);
            $table->decimal('surcharge_amount', 19, 4)->default(0);
            $table->boolean('is_default')->default(false);
            $table->unsignedSmallInteger('sort_order')->default(0);
            $table->timestamps();

            $table->unique(['combo_id', 'child_menu_id', 'group_name'], 'tvg_combo_item_group_uq');
        });

        Schema::create('tvg_suppliers', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->string('code', 40)->unique();
            $table->string('name');
            $table->string('tax_number', 50)->nullable()->index();
            $table->string('email', 96)->nullable();
            $table->string('telephone', 40)->nullable();
            $table->text('address')->nullable();
            $table->unsignedSmallInteger('payment_term_days')->default(0);
            $table->string('currency_code', 3)->default('VND');
            $table->string('status', 32)->default('active');
            $table->json('metadata')->nullable();
            $table->timestamps();
            $table->softDeletes();
        });

        Schema::create('tvg_supplier_contacts', function (Blueprint $table): void {
            $table->id();
            $table->foreignId('supplier_id')->constrained('tvg_suppliers')->cascadeOnDelete();
            $table->string('name');
            $table->string('job_title')->nullable();
            $table->string('email', 96)->nullable();
            $table->string('telephone', 40)->nullable();
            $table->boolean('is_primary')->default(false);
            $table->timestamps();
        });

        Schema::create('tvg_supplier_items', function (Blueprint $table): void {
            $table->id();
            $table->foreignId('supplier_id')->constrained('tvg_suppliers')->cascadeOnDelete();
            $table->string('stockable_type', 100);
            $table->unsignedBigInteger('stockable_id');
            $table->foreignId('unit_id')->constrained('tvg_units')->restrictOnDelete();
            $table->string('supplier_sku', 100)->nullable();
            $table->decimal('last_cost', 19, 4)->nullable();
            $table->decimal('minimum_order_quantity', 19, 6)->default(0);
            $table->unsignedInteger('lead_time_days')->default(0);
            $table->boolean('is_preferred')->default(false);
            $table->timestamps();

            $table->unique(['supplier_id', 'stockable_type', 'stockable_id'], 'tvg_supplier_stockable_uq');
        });

        Schema::create('tvg_purchase_requisitions', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->string('requisition_number', 40)->unique();
            $table->unsignedBigInteger('location_id')->index();
            $table->unsignedBigInteger('requested_by_user_id')->index();
            $table->unsignedBigInteger('approved_by_user_id')->nullable()->index();
            $table->string('status', 32)->default('draft');
            $table->date('required_date')->nullable();
            $table->text('notes')->nullable();
            $table->timestamp('submitted_at')->nullable();
            $table->timestamp('approved_at')->nullable();
            $table->timestamps();
        });

        Schema::create('tvg_purchase_requisition_items', function (Blueprint $table): void {
            $table->id();
            $table->foreignId('purchase_requisition_id')->constrained('tvg_purchase_requisitions')->cascadeOnDelete();
            $table->string('stockable_type', 100);
            $table->unsignedBigInteger('stockable_id');
            $table->foreignId('unit_id')->constrained('tvg_units')->restrictOnDelete();
            $table->decimal('requested_quantity', 19, 6);
            $table->decimal('approved_quantity', 19, 6)->nullable();
            $table->text('notes')->nullable();
            $table->timestamps();

            $table->index(['stockable_type', 'stockable_id'], 'tvg_requisition_stockable_idx');
        });

        Schema::create('tvg_purchase_orders', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->string('purchase_order_number', 40)->unique();
            $table->unsignedBigInteger('location_id')->index();
            $table->foreignId('supplier_id')->constrained('tvg_suppliers')->restrictOnDelete();
            $table->unsignedBigInteger('requisition_id')->nullable()->index();
            $table->unsignedBigInteger('created_by_user_id')->index();
            $table->unsignedBigInteger('approved_by_user_id')->nullable()->index();
            $table->string('currency_code', 3)->default('VND');
            $table->string('status', 32)->default('draft');
            $table->date('order_date');
            $table->date('expected_date')->nullable();
            $table->decimal('subtotal', 19, 4)->default(0);
            $table->decimal('tax_amount', 19, 4)->default(0);
            $table->decimal('discount_amount', 19, 4)->default(0);
            $table->decimal('total_amount', 19, 4)->default(0);
            $table->text('notes')->nullable();
            $table->timestamp('approved_at')->nullable();
            $table->timestamps();

            $table->foreign('requisition_id')->references('id')->on('tvg_purchase_requisitions')->nullOnDelete();
        });

        Schema::create('tvg_purchase_order_items', function (Blueprint $table): void {
            $table->id();
            $table->foreignId('purchase_order_id')->constrained('tvg_purchase_orders')->cascadeOnDelete();
            $table->string('stockable_type', 100);
            $table->unsignedBigInteger('stockable_id');
            $table->foreignId('unit_id')->constrained('tvg_units')->restrictOnDelete();
            $table->decimal('ordered_quantity', 19, 6);
            $table->decimal('received_quantity', 19, 6)->default(0);
            $table->decimal('unit_cost', 19, 4);
            $table->decimal('tax_amount', 19, 4)->default(0);
            $table->decimal('discount_amount', 19, 4)->default(0);
            $table->decimal('line_total', 19, 4);
            $table->timestamps();

            $table->index(['stockable_type', 'stockable_id'], 'tvg_po_stockable_idx');
        });

        Schema::create('tvg_goods_receipts', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->string('receipt_number', 40)->unique();
            $table->foreignId('purchase_order_id')->constrained('tvg_purchase_orders')->restrictOnDelete();
            $table->unsignedBigInteger('location_id')->index();
            $table->unsignedBigInteger('received_by_user_id')->index();
            $table->string('supplier_document_number')->nullable();
            $table->string('status', 32)->default('draft');
            $table->timestamp('received_at');
            $table->text('notes')->nullable();
            $table->timestamps();
        });

        Schema::create('tvg_goods_receipt_items', function (Blueprint $table): void {
            $table->id();
            $table->foreignId('goods_receipt_id')->constrained('tvg_goods_receipts')->cascadeOnDelete();
            $table->foreignId('purchase_order_item_id')->constrained('tvg_purchase_order_items')->restrictOnDelete();
            $table->foreignId('unit_id')->constrained('tvg_units')->restrictOnDelete();
            $table->decimal('received_quantity', 19, 6);
            $table->decimal('accepted_quantity', 19, 6);
            $table->decimal('rejected_quantity', 19, 6)->default(0);
            $table->decimal('unit_cost', 19, 4);
            $table->string('batch_number')->nullable()->index();
            $table->date('expiry_date')->nullable()->index();
            $table->text('rejection_reason')->nullable();
            $table->timestamps();
        });

        Schema::create('tvg_stock_transfers', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->string('transfer_number', 40)->unique();
            $table->unsignedBigInteger('from_location_id')->index();
            $table->unsignedBigInteger('to_location_id')->index();
            $table->unsignedBigInteger('requested_by_user_id')->index();
            $table->unsignedBigInteger('shipped_by_user_id')->nullable()->index();
            $table->unsignedBigInteger('received_by_user_id')->nullable()->index();
            $table->string('status', 32)->default('draft');
            $table->timestamp('shipped_at')->nullable();
            $table->timestamp('received_at')->nullable();
            $table->text('notes')->nullable();
            $table->timestamps();
        });

        Schema::create('tvg_stock_transfer_items', function (Blueprint $table): void {
            $table->id();
            $table->foreignId('stock_transfer_id')->constrained('tvg_stock_transfers')->cascadeOnDelete();
            $table->string('stockable_type', 100);
            $table->unsignedBigInteger('stockable_id');
            $table->foreignId('unit_id')->constrained('tvg_units')->restrictOnDelete();
            $table->decimal('requested_quantity', 19, 6);
            $table->decimal('shipped_quantity', 19, 6)->nullable();
            $table->decimal('received_quantity', 19, 6)->nullable();
            $table->timestamps();

            $table->index(['stockable_type', 'stockable_id'], 'tvg_transfer_stockable_idx');
        });

        Schema::create('tvg_stock_movements', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->unsignedBigInteger('location_id')->index();
            $table->string('stockable_type', 100);
            $table->unsignedBigInteger('stockable_id');
            $table->foreignId('unit_id')->constrained('tvg_units')->restrictOnDelete();
            $table->string('movement_type', 40)->index();
            $table->string('source_type', 100)->nullable();
            $table->unsignedBigInteger('source_id')->nullable();
            $table->decimal('quantity', 19, 6);
            $table->decimal('unit_cost', 19, 4)->nullable();
            $table->decimal('total_cost', 19, 4)->nullable();
            $table->decimal('balance_after', 19, 6)->nullable();
            $table->string('batch_number')->nullable()->index();
            $table->date('expiry_date')->nullable()->index();
            $table->unsignedBigInteger('performed_by_user_id')->nullable()->index();
            $table->timestamp('occurred_at');
            $table->text('reason')->nullable();
            $table->timestamps();

            $table->index(['location_id', 'stockable_type', 'stockable_id', 'occurred_at'], 'tvg_stock_ledger_idx');
            $table->index(['source_type', 'source_id'], 'tvg_stock_source_idx');
        });

        Schema::create('tvg_stock_counts', function (Blueprint $table): void {
            $table->id();
            $table->uuid('public_id')->unique();
            $table->string('count_number', 40)->unique();
            $table->unsignedBigInteger('location_id')->index();
            $table->unsignedBigInteger('created_by_user_id')->index();
            $table->unsignedBigInteger('approved_by_user_id')->nullable()->index();
            $table->string('status', 32)->default('draft');
            $table->timestamp('counted_at')->nullable();
            $table->timestamp('approved_at')->nullable();
            $table->text('notes')->nullable();
            $table->timestamps();
        });

        Schema::create('tvg_stock_count_items', function (Blueprint $table): void {
            $table->id();
            $table->foreignId('stock_count_id')->constrained('tvg_stock_counts')->cascadeOnDelete();
            $table->string('stockable_type', 100);
            $table->unsignedBigInteger('stockable_id');
            $table->foreignId('unit_id')->constrained('tvg_units')->restrictOnDelete();
            $table->decimal('system_quantity', 19, 6);
            $table->decimal('counted_quantity', 19, 6)->nullable();
            $table->decimal('variance_quantity', 19, 6)->nullable();
            $table->decimal('unit_cost', 19, 4)->nullable();
            $table->decimal('variance_value', 19, 4)->nullable();
            $table->timestamps();

            $table->unique(['stock_count_id', 'stockable_type', 'stockable_id'], 'tvg_stock_count_item_uq');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tvg_stock_count_items');
        Schema::dropIfExists('tvg_stock_counts');
        Schema::dropIfExists('tvg_stock_movements');
        Schema::dropIfExists('tvg_stock_transfer_items');
        Schema::dropIfExists('tvg_stock_transfers');
        Schema::dropIfExists('tvg_goods_receipt_items');
        Schema::dropIfExists('tvg_goods_receipts');
        Schema::dropIfExists('tvg_purchase_order_items');
        Schema::dropIfExists('tvg_purchase_orders');
        Schema::dropIfExists('tvg_purchase_requisition_items');
        Schema::dropIfExists('tvg_purchase_requisitions');
        Schema::dropIfExists('tvg_supplier_items');
        Schema::dropIfExists('tvg_supplier_contacts');
        Schema::dropIfExists('tvg_suppliers');
        Schema::dropIfExists('tvg_menu_combo_items');
        Schema::dropIfExists('tvg_menu_combos');
        Schema::dropIfExists('tvg_menu_ingredients');
        Schema::dropIfExists('tvg_menu_nutrition');
        Schema::dropIfExists('tvg_units');
    }
};
