<script setup lang="ts">
import SettingsLayout from '@/layouts/Settings.vue'
</script>

<template>
    <SettingsLayout
        title="Appearance"
    >
        <UCard
            title="Appearance settings"
            description="Update the appearance settings for your account"
            class="max-w-xl"
            variant="subtle"
        >
            <div class="max-w-xs">
                <UColorModeSelect class="w-full" />
            </div>
        </UCard>
    </SettingsLayout>
</template>
