<script setup lang="ts">
import AppHead from '@/components/AppHead.vue'
import FlashAlerts from '@/components/FlashAlerts.vue'

const props = defineProps<{
    title: string
    description?: string
}>()
</script>

<template>
    <div>
        <AppHead
            :title="props.title"
            :description="props.description"
        />

        <div class="flex h-screen items-center justify-center px-4">
            <UButton
                icon="i-lucide-chevron-left"
                to="/"
                size="xl"
                color="neutral"
                variant="subtle"
                class="absolute top-8 left-8 z-10 rounded-full"
            />
            <div class="flex w-full max-w-md flex-col gap-4">
                <FlashAlerts />
                <UPageCard variant="subtle">
                    <slot />
                </UPageCard>
            </div>
        </div>
    </div>
</template>
