<script setup lang="ts">
import { useForm, usePage } from '@inertiajs/vue3'
import { computed, nextTick, ref, useTemplateRef, watch } from 'vue'

import SettingsLayout from '@/layouts/Settings.vue'
import { route } from '@/utils/route'

const props = defineProps<{
    mustVerifyEmail: boolean
}>()

const page = usePage()
const user = computed(() => page.props.auth.user)
const deleteModalOpen = ref(false)
const showDeletePassword = ref(false)
const deletePasswordInput = useTemplateRef('deletePasswordInput')

const profileUpdateForm = useForm({
    name: user.value?.name ?? '',
    email: user.value?.email ?? '',
})

const resendVerificationForm = useForm({})

const deleteAccountForm = useForm({
    password: '',
})

function updateProfile(): void {
    profileUpdateForm.patch(route('profile.update'), {
        onSuccess: () => {
            profileUpdateForm.defaults()
        },
    })
}

function resendVerificationEmail(): void {
    resendVerificationForm.post(route('verification.send'))
}

function deleteAccount(): void {
    deleteAccountForm.delete(route('profile.destroy'), {
        onSuccess: () => {
            deleteAccountForm.reset()
            deleteModalOpen.value = false
            showDeletePassword.value = false
        },
        onError: async (errors) => {
            if (errors.password) {
                deleteAccountForm.reset('password')
                await nextTick()
                deletePasswordInput.value?.inputRef?.focus()
            }
        },
    })
}

watch(deleteModalOpen, async (open) => {
    if (open) {
        await nextTick()
        deletePasswordInput.value?.inputRef?.focus()
    }

    if (!open) {
        deleteAccountForm.reset()
        deleteAccountForm.clearErrors()
        showDeletePassword.value = false
    }
})
</script>

<template>
    <SettingsLayout
        title="Profile"
    >
        <UCard
            title="Profile"
            description="Update your name and email address"
            class="max-w-xl"
            variant="subtle"
        >
            <form
                class="space-y-4"
                @submit.prevent="updateProfile"
            >
                <UFormField
                    name="name"
                    label="Name"
                    required
                    :error="profileUpdateForm.errors?.name"
                >
                    <UInput
                        id="name"
                        v-model="profileUpdateForm.name"
                        name="name"
                        type="text"
                        autocomplete="name"
                        class="w-full"
                    />
                </UFormField>

                <UFormField
                    name="email"
                    label="Email address"
                    required
                    :error="profileUpdateForm.errors?.email"
                >
                    <UInput
                        id="email"
                        v-model="profileUpdateForm.email"
                        name="email"
                        type="email"
                        autocomplete="email"
                        class="w-full"
                    />
                </UFormField>

                <div
                    v-if="props.mustVerifyEmail && user && !user.emailVerifiedAt"
                    class="space-y-2"
                >
                    <p class="text-muted text-sm">Your email address is unverified.</p>
                    <UButton
                        type="button"
                        color="neutral"
                        variant="soft"
                        size="sm"
                        :loading="resendVerificationForm.processing"
                        :disabled="resendVerificationForm.processing"
                        @click="resendVerificationEmail"
                    >
                        Resend verification email
                    </UButton>
                </div>

                <div class="flex flex-wrap items-center gap-3">
                    <UButton
                        type="submit"
                        :loading="profileUpdateForm.processing"
                        :disabled="profileUpdateForm.processing"
                    >
                        Save
                    </UButton>

                </div>
            </form>
        </UCard>

        <UCard
            title="Delete account"
            description="Delete your account and all of its resources"
            class="max-w-xl"
            variant="subtle"
        >
            <UAlert
                description="Please proceed with caution, this cannot be undone."
                color="error"
            />
            <div class="mt-4 flex flex-wrap items-center gap-3">
                <UModal
                    v-model:open="deleteModalOpen"
                    title="Are you sure you want to delete your account?"
                    description="Once your account is deleted, all of its resources and data will also be permanently deleted. Please enter your password to confirm you would like to permanently delete your account."
                    :ui="{ footer: 'flex-wrap justify-end gap-3' }"
                >
                    <UButton color="error"> Delete account </UButton>

                    <template #body>
                        <form
                            id="delete-account-form"
                            class="space-y-4"
                            @submit.prevent="deleteAccount"
                        >
                            <UFormField
                                name="password"
                                label="Password"
                                required
                                :error="deleteAccountForm.errors?.password"
                            >
                                <UInput
                                    id="delete_password"
                                    ref="deletePasswordInput"
                                    v-model="deleteAccountForm.password"
                                    name="password"
                                    :type="showDeletePassword ? 'text' : 'password'"
                                    autocomplete="current-password"
                                    :ui="{ trailing: 'pe-1' }"
                                    class="w-full"
                                >
                                    <template #trailing>
                                        <UButton
                                            color="neutral"
                                            variant="link"
                                            size="sm"
                                            :icon="showDeletePassword ? 'i-lucide-eye-off' : 'i-lucide-eye'"
                                            :aria-label="showDeletePassword ? 'Hide password' : 'Show password'"
                                            :aria-pressed="showDeletePassword"
                                            aria-controls="delete_password"
                                            @click="showDeletePassword = !showDeletePassword"
                                        />
                                    </template>
                                </UInput>
                            </UFormField>
                        </form>
                    </template>
                    <template #footer>
                        <UButton
                            type="button"
                            color="neutral"
                            variant="soft"
                            @click="deleteModalOpen = false"
                        >
                            Cancel
                        </UButton>
                        <UButton
                            type="submit"
                            form="delete-account-form"
                            color="error"
                            :loading="deleteAccountForm.processing"
                            :disabled="deleteAccountForm.processing"
                        >
                            Delete account
                        </UButton>
                    </template>
                </UModal>
            </div>
        </UCard>
    </SettingsLayout>
</template>
