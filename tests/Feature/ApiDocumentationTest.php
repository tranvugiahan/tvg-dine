<?php

namespace Tests\Feature;

use DateTimeImmutable;
use DateTimeInterface;
use Tests\TestCase;

class ApiDocumentationTest extends TestCase
{
    protected function setUp(): void
    {
        parent::setUp();

        config()->set('tvg-api.docs.enabled', true);
        config()->set('tvg-api.docs.specification', base_path('docs/api/openapi.yaml'));
    }

    public function test_swagger_ui_is_available_and_uses_local_assets(): void
    {
        $response = $this->get('/api/docs');

        $response
            ->assertOk()
            ->assertHeader('Cache-Control', 'no-store, private')
            ->assertHeader('Referrer-Policy', 'no-referrer')
            ->assertHeader('X-Content-Type-Options', 'nosniff')
            ->assertHeader('X-Frame-Options', 'DENY')
            ->assertSee('/tvg/swagger-ui/swagger-ui.css', false)
            ->assertSee('/tvg/swagger-ui/swagger-ui-bundle.js', false)
            ->assertSee('/tvg/swagger-ui/swagger-ui-standalone-preset.js', false)
            ->assertSee('api\\/openapi.yaml', false)
            ->assertSee('persistAuthorization: false', false)
            ->assertDontSee('persistAuthorization: true', false)
            ->assertDontSee('cdn.jsdelivr.net', false)
            ->assertDontSee('unpkg.com', false);

        $this->assertFileExists(public_path('tvg/swagger-ui/swagger-ui.css'));
        $this->assertFileExists(public_path('tvg/swagger-ui/swagger-ui-bundle.js'));
        $this->assertFileExists(public_path('tvg/swagger-ui/swagger-ui-standalone-preset.js'));
    }

    public function test_openapi_specification_is_served_as_yaml(): void
    {
        $this->get('/api/openapi.yaml')
            ->assertOk()
            ->assertHeader('Content-Type', 'application/yaml; charset=UTF-8')
            ->assertHeader('X-Content-Type-Options', 'nosniff')
            ->assertSee('openapi: 3.1.0', false);
    }

    public function test_documentation_endpoints_are_hidden_when_disabled(): void
    {
        config()->set('tvg-api.docs.enabled', false);

        $this->get('/api/docs')->assertNotFound();
        $this->get('/api/openapi.yaml')->assertNotFound();
    }

    public function test_health_endpoint_reports_the_database_is_available(): void
    {
        $response = $this->getJson('/api/tvg/v1/health');

        $response
            ->assertOk()
            ->assertJson([
                'status' => 'ok',
                'service' => 'tvg-dine-api',
                'checks' => ['database' => 'ok'],
            ])
            ->assertJsonStructure(['status', 'service', 'checks' => ['database'], 'timestamp']);

        $timestamp = $response->json('timestamp');

        $this->assertIsString($timestamp);
        $this->assertInstanceOf(
            DateTimeImmutable::class,
            DateTimeImmutable::createFromFormat(DateTimeInterface::ATOM, $timestamp) ?: null,
        );
    }
}
