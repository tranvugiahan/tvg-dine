<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\DB;
use Throwable;

class HealthController extends Controller
{
    public function __invoke(): JsonResponse
    {
        try {
            DB::connection()->getPdo();
        } catch (Throwable) {
            return response()->json([
                'status' => 'unavailable',
                'service' => 'tvg-dine-api',
                'checks' => ['database' => 'unavailable'],
                'timestamp' => now()->toAtomString(),
            ], 503, ['Cache-Control' => 'no-store']);
        }

        return response()->json([
            'status' => 'ok',
            'service' => 'tvg-dine-api',
            'checks' => ['database' => 'ok'],
            'timestamp' => now()->toAtomString(),
        ], 200, ['Cache-Control' => 'no-store']);
    }
}
