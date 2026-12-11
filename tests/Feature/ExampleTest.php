<?php

use App\Models\User;
use Inertia\Testing\AssertableInertia as Assert;

uses(Illuminate\Foundation\Testing\RefreshDatabase::class);

it('shows the landing page to guests', function () {
    $response = $this->get(route('index', absolute: false));

    $response->assertOk()
        ->assertInertia(fn (Assert $page) => $page->component('Index', false));
});

it('redirects authenticated users to the dashboard', function () {
    $this->actingAs(User::factory()->create())
        ->get(route('index', absolute: false))
        ->assertRedirect(route('dashboard', absolute: false));
});
