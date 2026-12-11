<script setup lang="ts">
import { useForm } from '@inertiajs/vue3'
import { useToast } from '@nuxt/ui/composables'
import { useClipboard } from '@vueuse/core'
import { computed, ref, watch } from 'vue'
import SettingsLayout from '@/layouts/Settings.vue'
import { route } from '@/utils/route'

const props = defineProps<{
    twoFactorEnabled: boolean
    requiresConfirmation: boolean
    isConfirming: boolean
    qrCode: string | null
    setupKey: string | null
    recoveryCodes: string[]
}>()

const toast = useToast()

const setupModalOpen = ref(false)
const confirmationCode = ref<number[]>([])
const { copy, copied, isSupported: clipboardSupported } = useClipboard({ legacy: true })
const enableTwoFactorForm = useForm({})
const disableTwoFactorForm = useForm({})
const regenerateRecoveryCodesForm = useForm({})
const confirmForm = useForm<{ code: string }>({
    code: '',
})

const confirmationCodeIsComplete = computed(() => confirmationCode.value.join('').length === 6)

function submitConfirmationCode(): void {
    confirmForm.code = confirmationCode.value.map((digit) => String(digit)).join('')

    confirmForm.post(route('two-factor.confirm'), {
        preserveScroll: true,
        errorBag: 'confirmTwoFactorAuthentication',
        onSuccess: () => {
            confirmationCode.value = []
        },
    })
}

function resetConfirmState(): void {
    confirmationCode.value = []
    confirmForm.cancel()
    confirmForm.reset('code')
    confirmForm.clearErrors()
}

watch(setupModalOpen, (open) => {
    if (!open) {
        resetConfirmState()
    }
})

async function copySetupKey(): Promise<void> {
    if (!props.setupKey) {
        return
    }

    await copy(props.setupKey).then(() => {
        toast.add({
            color: 'success',
            title: 'Setup code copied to clipboard',
            icon: 'i-lucide-circle-check',
        })
    })
}

function enableTwoFactor(): void {
    enableTwoFactorForm.post(route('two-factor.enable'), {
        onSuccess: () => {
            setupModalOpen.value = true
        },
    })
}

function disableTwoFactor(): void {
    disableTwoFactorForm.delete(route('two-factor.disable'))
}

function regenerateRecoveryCodes(): void {
    regenerateRecoveryCodesForm.post(route('two-factor.regenerate-recovery-codes'))
}
</script>

<template>
    <SettingsLayout title="Two-factor authentication">
        <UCard
            title="Two-factor authentication"
            description="Manage your two-factor authentication settings"
            class="max-w-xl"
            variant="subtle"
        >
            <UBadge
                :color="props.twoFactorEnabled ? 'success' : 'error'"
                variant="subtle"
                class="mb-4"
            >
                {{ props.twoFactorEnabled ? 'Enabled' : 'Disabled' }}
            </UBadge>

            <p class="text-muted text-sm">
                {{
                    props.twoFactorEnabled
                        ? 'You will be prompted for a secure, random pin during login, which you can retrieve from the TOTP-supported application on your phone.'
                        : props.isConfirming
                          ? 'Setup is in progress. Confirm your authenticator code to finish enabling two-factor authentication.'
                          : 'When you enable two-factor authentication, you will be prompted for a secure pin during login. This pin can be retrieved from a TOTP-supported application on your phone.'
                }}
            </p>

            <div class="mt-4 flex flex-wrap items-center gap-3">
                <UButton
                    v-if="!props.twoFactorEnabled && !props.isConfirming"
                    type="button"
                    :loading="enableTwoFactorForm.processing"
                    :disabled="enableTwoFactorForm.processing"
                    @click="enableTwoFactor"
                >
                    Enable 2FA
                </UButton>

                <UButton
                    v-else-if="props.isConfirming"
                    @click="setupModalOpen = true"
                >
                    Continue setup
                </UButton>

                <UButton
                    v-if="props.twoFactorEnabled"
                    type="button"
                    color="error"
                    :loading="disableTwoFactorForm.processing"
                    :disabled="disableTwoFactorForm.processing"
                    @click="disableTwoFactor"
                >
                    Disable 2FA
                </UButton>
            </div>
        </UCard>

        <UModal
            v-if="props.isConfirming"
            v-model:open="setupModalOpen"
            title="Enable Two-Factor Authentication"
            description="To finish enabling two-factor authentication, scan the QR code or enter the setup code in your authenticator app"
            :ui="{ content: 'sm:max-w-md' }"
        >
            <template #body>
                <div class="grid w-full gap-5 text-center">
                    <div class="relative z-10 justify-self-center overflow-hidden border border-default p-3 rounded-lg">
                        <div
                            v-if="props.qrCode"
                            class="flex aspect-square size-full items-center justify-center"
                            v-html="props.qrCode"
                        />
                    </div>

                    <form
                        v-if="props.requiresConfirmation"
                        class="grid w-full gap-3 text-center"
                        @submit.prevent="submitConfirmationCode"
                    >
                        <UFormField
                            name="code"
                            :error="confirmForm.errors.code"
                        >
                            <div class="grid w-full justify-items-center">
                                <UPinInput
                                    id="code"
                                    v-model="confirmationCode"
                                    :ui="{ root: 'w-auto justify-center' }"
                                    :disabled="confirmForm.processing"
                                    :highlight="Boolean(confirmForm.errors.code)"
                                    :color="confirmForm.errors.code ? 'error' : 'primary'"
                                    :length="6"
                                    size="xl"
                                    type="number"
                                    autofocus
                                    otp
                                    required
                                />
                            </div>
                        </UFormField>

                        <UButton
                            type="submit"
                            block
                            size="xl"
                            :loading="confirmForm.processing"
                            :disabled="confirmForm.processing || !confirmationCodeIsComplete"
                        >
                            Confirm two-factor
                        </UButton>
                    </form>

                    <div
                        v-if="props.setupKey"
                        class="w-full space-y-3 text-left"
                    >
                        <USeparator label="or, enter the code manually" />

                        <UFieldGroup
                            class="w-full"
                            size="xl"
                        >
                            <UInput
                                :value="props.setupKey"
                                readonly
                                class="w-full font-mono"
                            />

                            <UButton
                                type="button"
                                color="neutral"
                                variant="subtle"
                                :icon="copied ? 'i-lucide-copy-check' : 'i-lucide-copy'"
                                :aria-label="copied ? 'Copied setup key' : 'Copy setup key'"
                                :disabled="!clipboardSupported"
                                @click="copySetupKey"
                            />
                        </UFieldGroup>
                    </div>
                </div>
            </template>
        </UModal>

        <UCard
            v-if="props.twoFactorEnabled && props.recoveryCodes.length > 0"
            title="2FA recovery codes"
            description="Recovery codes let you regain access if you lose your 2FA device. Store them in a secure password manager."
            class="max-w-xl"
            variant="subtle"
        >
            <div class="grid gap-2 rounded-lg border border-default p-4 sm:grid-cols-2">
                <code
                    v-for="code in props.recoveryCodes"
                    :key="code"
                    class="text-sm"
                    >{{ code }}</code
                >
            </div>

            <div class="mt-4 flex flex-wrap items-center gap-3">
                <UButton
                    type="button"
                    :loading="regenerateRecoveryCodesForm.processing"
                    :disabled="regenerateRecoveryCodesForm.processing"
                    @click="regenerateRecoveryCodes"
                >
                    Regenerate codes
                </UButton>
            </div>
        </UCard>
    </SettingsLayout>
</template>
