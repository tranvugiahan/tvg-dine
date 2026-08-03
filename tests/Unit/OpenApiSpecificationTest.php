<?php

namespace Tests\Unit;

use PHPUnit\Framework\TestCase;
use Symfony\Component\Yaml\Yaml;

class OpenApiSpecificationTest extends TestCase
{
    /** @var array<string, mixed> */
    private array $document;

    protected function setUp(): void
    {
        parent::setUp();

        $path = dirname(__DIR__, 2).'/docs/api/openapi.yaml';

        $this->assertFileExists($path);

        $document = Yaml::parseFile($path);
        $this->assertIsArray($document);
        $this->document = $document;
    }

    public function test_contract_has_expected_version_paths_and_bearer_security(): void
    {
        $this->assertSame('3.1.0', $this->document['openapi'] ?? null);
        $this->assertIsArray($this->document['paths'] ?? null);

        $paths = $this->document['paths'];

        $this->assertArrayHasKey('/api/token', $paths);
        $this->assertArrayHasKey('/api/tvg/v1/health', $paths);
        $this->assertArrayHasKey('/api/tvg/v1/reservations', $paths);
        $this->assertArrayHasKey('/api/tvg/v1/orders', $paths);
        $this->assertArrayHasKey('/api/tvg/v1/kitchen/tickets', $paths);
        $this->assertSame([['bearerAuth' => []]], $this->document['security'] ?? null);

        $bearerAuth = $this->document['components']['securitySchemes']['bearerAuth'] ?? null;

        $this->assertIsArray($bearerAuth);
        $this->assertSame('http', $bearerAuth['type'] ?? null);
        $this->assertSame('bearer', $bearerAuth['scheme'] ?? null);
    }

    public function test_every_operation_id_is_present_and_unique(): void
    {
        $httpMethods = ['get', 'put', 'post', 'delete', 'options', 'head', 'patch', 'trace'];
        $operationIds = [];

        foreach ($this->document['paths'] as $path => $pathItem) {
            $this->assertIsArray($pathItem, sprintf('Path item %s must be an object.', $path));

            foreach ($httpMethods as $method) {
                if (! isset($pathItem[$method])) {
                    continue;
                }

                $operationId = $pathItem[$method]['operationId'] ?? null;

                $this->assertIsString(
                    $operationId,
                    sprintf('%s %s must define operationId.', strtoupper($method), $path),
                );
                $this->assertNotSame('', trim($operationId));
                $this->assertArrayNotHasKey(
                    $operationId,
                    $operationIds,
                    sprintf(
                        'operationId "%s" is duplicated by %s %s and %s.',
                        $operationId,
                        strtoupper($method),
                        $path,
                        $operationIds[$operationId] ?? 'another operation',
                    ),
                );

                $operationIds[$operationId] = strtoupper($method).' '.$path;
            }
        }

        $this->assertNotEmpty($operationIds);
    }

    public function test_every_operation_declares_its_implementation_status_and_responses(): void
    {
        $httpMethods = ['get', 'put', 'post', 'delete', 'options', 'head', 'patch', 'trace'];
        $statusCounts = [
            'implemented' => 0,
            'core' => 0,
            'planned' => 0,
        ];

        foreach ($this->document['paths'] as $path => $pathItem) {
            foreach ($httpMethods as $method) {
                if (! isset($pathItem[$method])) {
                    continue;
                }

                $operation = $pathItem[$method];
                $status = $operation['x-implementation-status'] ?? null;

                $this->assertIsString(
                    $status,
                    sprintf('%s %s must declare x-implementation-status.', strtoupper($method), $path),
                );
                $this->assertArrayHasKey(
                    $status,
                    $statusCounts,
                    sprintf('%s %s has an unsupported implementation status.', strtoupper($method), $path),
                );
                $this->assertNotEmpty(
                    $operation['responses'] ?? [],
                    sprintf('%s %s must define at least one response.', strtoupper($method), $path),
                );

                $statusCounts[$status]++;
            }
        }

        $this->assertSame(1, $statusCounts['implemented']);
        $this->assertSame(1, $statusCounts['core']);
        $this->assertGreaterThan(0, $statusCounts['planned']);
    }

    public function test_every_local_reference_resolves(): void
    {
        $references = array_values(array_unique($this->collectLocalReferences($this->document)));

        $this->assertNotEmpty($references);

        foreach ($references as $reference) {
            $this->assertTrue(
                $this->localReferenceExists($reference),
                sprintf('OpenAPI reference "%s" does not resolve.', $reference),
            );
        }
    }

    public function test_documented_string_patterns_accept_their_examples(): void
    {
        foreach (['CurrencyCode', 'MoneyAmount', 'Quantity'] as $schemaName) {
            $schema = $this->document['components']['schemas'][$schemaName];
            $pattern = $schema['pattern'];
            $example = $schema['example'];

            $this->assertSame(
                1,
                preg_match('~'.$pattern.'~D', $example),
                sprintf('%s example must satisfy its JSON Schema pattern.', $schemaName),
            );
        }

        $abilityPattern = $this->document['components']['schemas']['TokenRequest']['properties']['abilities']['items']['pattern'];

        foreach (['*', 'reservations:*', 'orders.update', 'kds-read'] as $ability) {
            $this->assertSame(1, preg_match('~'.$abilityPattern.'~D', $ability));
        }
    }

    /**
     * @return list<string>
     */
    private function collectLocalReferences(mixed $value): array
    {
        if (! is_array($value)) {
            return [];
        }

        $references = [];

        foreach ($value as $key => $child) {
            if ($key === '$ref' && is_string($child) && str_starts_with($child, '#/')) {
                $references[] = $child;
            }

            $references = [...$references, ...$this->collectLocalReferences($child)];
        }

        return $references;
    }

    private function localReferenceExists(string $reference): bool
    {
        $current = $this->document;
        $segments = explode('/', substr($reference, 2));

        foreach ($segments as $segment) {
            $segment = str_replace(['~1', '~0'], ['/', '~'], $segment);

            if (! is_array($current) || ! array_key_exists($segment, $current)) {
                return false;
            }

            $current = $current[$segment];
        }

        return true;
    }
}
