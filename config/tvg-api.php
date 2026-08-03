<?php

return [
    'docs' => [
        'enabled' => env('TVG_API_DOCS_ENABLED', env('APP_ENV', 'production') !== 'production'),
        'specification' => base_path('docs/api/openapi.yaml'),
    ],
];
