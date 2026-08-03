<?php

return [
    'enabled' => env('TVG_DEMO_DATA_ENABLED', false),

    'admin' => [
        'name' => env('TVG_DEMO_ADMIN_NAME', 'Trần Gia Hân'),
        'username' => env('TVG_DEMO_ADMIN_USERNAME', 'tvg_admin'),
        'email' => env('TVG_DEMO_ADMIN_EMAIL', 'admin@tvgdine.test'),
        'password' => env('TVG_DEMO_ADMIN_PASSWORD', 'TvgDine@2026!'),
    ],

    'customer_password' => env('TVG_DEMO_CUSTOMER_PASSWORD', 'Customer@2026!'),
];
