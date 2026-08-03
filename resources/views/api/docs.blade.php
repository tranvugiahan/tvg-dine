<!doctype html>
<html lang="vi">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="robots" content="noindex, nofollow">
    <title>TVG Dine API Documentation</title>
    <link rel="icon" type="image/png" sizes="32x32" href="/tvg/swagger-ui/favicon-32x32.png">
    <link rel="stylesheet" href="/tvg/swagger-ui/swagger-ui.css">
    <style>
        html { box-sizing: border-box; overflow-y: scroll; }
        *, *::before, *::after { box-sizing: inherit; }
        body { margin: 0; background: #f7f7f8; }
        .swagger-ui .topbar { background: #172026; }
        .swagger-ui .topbar .download-url-wrapper { display: none; }
    </style>
</head>
<body>
<div id="swagger-ui"></div>
<script src="/tvg/swagger-ui/swagger-ui-bundle.js"></script>
<script src="/tvg/swagger-ui/swagger-ui-standalone-preset.js"></script>
<script>
    window.addEventListener('load', function () {
        window.ui = SwaggerUIBundle({
            url: @json($specificationUrl),
            dom_id: '#swagger-ui',
            deepLinking: true,
            displayRequestDuration: true,
            filter: true,
            persistAuthorization: false,
            tryItOutEnabled: true,
            validatorUrl: null,
            presets: [
                SwaggerUIBundle.presets.apis,
                SwaggerUIStandalonePreset,
            ],
            plugins: [SwaggerUIBundle.plugins.DownloadUrl],
            layout: 'StandaloneLayout',
        });
    });
</script>
</body>
</html>
