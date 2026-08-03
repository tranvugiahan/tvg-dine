<?php

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| is assigned the "api" middleware group. Enjoy building your API!
|
*/

use App\Http\Controllers\Api\HealthController;
use App\Http\Controllers\ApiDocumentationController;
use Illuminate\Support\Facades\Route;

Route::get('/docs', [ApiDocumentationController::class, 'index'])
    ->name('tvg.docs');
Route::get('/openapi.yaml', [ApiDocumentationController::class, 'specification'])
    ->name('tvg.openapi');

Route::prefix('tvg/v1')->name('tvg.v1.')->group(function (): void {
    Route::get('/health', HealthController::class)->name('health');
});
