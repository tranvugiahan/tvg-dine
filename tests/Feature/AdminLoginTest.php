<?php

namespace Tests\Feature;

use Tests\TestCase;

class AdminLoginTest extends TestCase
{
    public function test_the_admin_login_page_is_available(): void
    {
        $response = $this->get('/admin/login');

        $response->assertOk();
    }
}
