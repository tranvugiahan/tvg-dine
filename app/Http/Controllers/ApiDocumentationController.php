<?php

namespace App\Http\Controllers;

use Illuminate\Http\Response;
use Illuminate\Support\Facades\File;

class ApiDocumentationController extends Controller
{
    public function index(): Response
    {
        $this->ensureDocumentationIsEnabled();

        return response()->view('api.docs', [
            'specificationUrl' => route('tvg.openapi', absolute: false),
        ])->withHeaders([
            'Cache-Control' => 'no-store, private',
            'Content-Security-Policy' => "default-src 'self'; base-uri 'none'; connect-src 'self'; font-src 'self' data:; frame-ancestors 'none'; form-action 'none'; img-src 'self' data:; script-src 'self' 'unsafe-inline'; style-src 'self' 'unsafe-inline'; worker-src 'self' blob:",
            'Referrer-Policy' => 'no-referrer',
            'X-Content-Type-Options' => 'nosniff',
            'X-Frame-Options' => 'DENY',
        ]);
    }

    public function specification(): Response
    {
        $this->ensureDocumentationIsEnabled();

        $path = config('tvg-api.docs.specification');
        abort_unless(is_string($path) && File::isFile($path), 404);

        return response(File::get($path), 200, [
            'Content-Type' => 'application/yaml; charset=UTF-8',
            'Cache-Control' => 'no-store, private',
            'X-Content-Type-Options' => 'nosniff',
        ]);
    }

    private function ensureDocumentationIsEnabled(): void
    {
        abort_unless((bool) config('tvg-api.docs.enabled'), 404);
    }
}
