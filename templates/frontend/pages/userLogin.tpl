{**
 * templates/frontend/pages/userLogin.tpl
 *
 * Veridica Journals — Unified Editorial Login Screen
 * Wrapped cleanly inside the global Veridica header.tpl & footer.tpl shell.
 *}
{include file="frontend/components/header.tpl" pageTitle="user.login"}

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=IBM+Plex+Mono:wght@400;500&display=swap" rel="stylesheet">

<div class="v-login-root">
    <div class="v-login-main">
        <div class="v-shell">
            <div class="v-login-grid">

                <!-- Left Column: Editorial Journal Context & Author Guidance -->
                <div class="v-login-context">
                    <div class="v-catalog-badge">
                        <span class="v-mono">VER-AUTH-PORTAL &bull; ISSN 2984-712X</span>
                    </div>

                    <h1 class="v-context-title">
                        Editorial &amp; Reviewer Authentication
                    </h1>

                    <p class="v-context-desc">
                        Sign in to the Veridica scholarly publishing platform to submit manuscripts, monitor double-blind peer review proceedings, or access editorial decision queues.
                    </p>

                    <div class="v-context-pillars">
                        <div class="v-context-item">
                            <span class="v-context-label">Authors</span>
                            <span class="v-context-sub">Track real-time submission status, revision requests, and production galley proofs.</span>
                        </div>
                        <div class="v-context-item">
                            <span class="v-context-label">Reviewers</span>
                            <span class="v-context-sub">Access assigned blinded manuscripts, scorecards, and confidential evaluation rubrics.</span>
                        </div>
                        <div class="v-context-item">
                            <span class="v-context-label">Editorial Board</span>
                            <span class="v-context-sub">Manage reviewer assignments, section curation, and publication scheduling.</span>
                        </div>
                    </div>

                    <div class="v-context-footer">
                        <span class="v-mono">Diamond Open Access &bull; CC BY 4.0 &bull; COPE Compliant</span>
                    </div>
                </div>

                <!-- Right Column: The Focused Credential Card -->
                <div class="v-login-form-col">
                    <div class="v-login-card">

                        <div class="v-card-header">
                            <h2 class="v-card-title">Sign in</h2>
                            <p class="v-card-sub">Enter your credentials to access your scholarly account.</p>
                        </div>

                        {if $loginMessage}
                            <div class="v-login-notice">
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="16" x2="12" y2="12"></line><line x1="12" y1="8" x2="12.01" y2="8"></line></svg>
                                <span>{translate key=$loginMessage}</span>
                            </div>
                        {/if}

                        {if $error}
                            <div class="v-login-error">
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>
                                <span>{translate key=$error reason=$reason}</span>
                            </div>
                        {/if}

                        <form class="v-form" id="login" method="post" action="{$loginUrl}" role="form">
                            {csrf}
                            <input type="hidden" name="source" value="{$source|default:""|escape}" />

                            <div class="v-field">
                                <label for="username" class="v-label">Username or email</label>
                                <div class="v-input-wrap">
                                    <input type="text" name="username" id="username" class="v-login-input" value="{$username|default:""|escape}" required aria-required="true" autocomplete="username" autofocus>
                                </div>
                            </div>

                            <div class="v-field">
                                <div class="v-field-top">
                                    <label for="password" class="v-label">Password</label>
                                    <a href="{url page="login" op="lostPassword"}" class="v-link-forgot">Forgot password?</a>
                                </div>
                                <div class="v-input-wrap">
                                    <input type="password" name="password" id="password" class="v-login-input" value="{$password|default:""|escape}" maxlength="64" required aria-required="true" autocomplete="current-password">
                                </div>
                            </div>

                            <div class="v-field-remember">
                                <label class="v-checkbox-label">
                                    <input type="checkbox" name="remember" id="remember" value="1" {if $remember}checked="checked"{/if} class="v-checkbox">
                                    <span class="v-checkbox-text">Keep me signed in on this device</span>
                                </label>
                            </div>

                            {if $recaptchaPublicKey}
                                <div class="v-field v-captcha-wrap">
                                    <div class="g-recaptcha" data-sitekey="{$recaptchaPublicKey|escape}"></div>
                                </div>
                            {/if}

                            {if $altchaEnabled}
                                <div class="v-field v-captcha-wrap">
                                    <altcha-widget challengejson='{$altchaChallenge|@json_encode}' floating></altcha-widget>
                                </div>
                            {/if}

                            <div class="v-form-action">
                                <button type="submit" class="v-btn-submit">
                                    Sign in &rarr;
                                </button>
                            </div>
                        </form>

                        {if !$disableUserReg}
                            <div class="v-card-register-footer">
                                <span class="v-register-text">New to Veridica Journals?</span>
                                {capture assign=registerUrl}{url page="user" op="register" source=$source}{/capture}
                                <a href="{$registerUrl}" class="v-link-register">
                                    Register as an author or reviewer &rarr;
                                </a>
                            </div>
                        {/if}

                    </div><!-- .v-login-card -->
                </div><!-- .v-login-form-col -->

            </div><!-- .v-login-grid -->
        </div><!-- .v-shell -->
    </div><!-- .v-login-main -->
</div><!-- .v-login-root -->

<style>
{literal}
.v-login-root {
    --vl-bg:           #F6F8FB;
    --vl-surface:      #FFFFFF;
    --vl-hairline:     #DDE3ED;
    --vl-hairline-mid: #CBD5E1;
    --vl-text-1:       #001F3F;
    --vl-text-2:       #334155;
    --vl-text-muted:   #53647D;
    --vl-accent:       #001F3F;
    --vl-accent-gold:  #9E7428;
    --vl-gold-bg:      rgba(201, 168, 76, 0.12);
    --vl-ease:         cubic-bezier(0.22, 1, 0.36, 1);

    font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif !important;
    color: var(--vl-text-1) !important;
    background-color: var(--vl-bg) !important;
    -webkit-font-smoothing: antialiased !important;
}

.v-login-root #login {
    background: transparent !important;
    border: none !important;
    border-radius: 0 !important;
    box-shadow: none !important;
    padding: 0 !important;
    max-width: 100% !important;
    width: 100% !important;
}
.v-login-root #login::before {
    display: none !important;
    content: none !important;
}

.v-shell {
    max-width: 1240px;
    margin: 0 auto;
    padding: 0 24px;
    width: 100%;
    box-sizing: border-box;
}

.v-mono {
    font-family: 'IBM Plex Mono', ui-monospace, monospace;
    font-size: 11px;
    letter-spacing: 0.02em;
    font-variant-numeric: tabular-nums;
}

.v-login-main {
    padding: 56px 0 72px;
}

.v-login-grid {
    display: grid;
    grid-template-columns: 1fr 480px;
    gap: 64px;
    align-items: center;
}

.v-login-context { padding-right: 16px; }
.v-catalog-badge { margin-bottom: 16px; }
.v-catalog-badge .v-mono {
    color: var(--vl-accent-gold);
    background: var(--vl-gold-bg);
    border: 1px solid rgba(201, 168, 76, 0.45);
    padding: 4px 10px;
    border-radius: 4px;
}

.v-context-title {
    font-family: 'Lora', Georgia, serif;
    font-size: 34px;
    font-weight: 700;
    line-height: 1.25;
    color: var(--vl-text-1);
    margin: 0 0 16px 0;
    letter-spacing: -0.01em;
}

.v-context-desc {
    font-size: 15px;
    line-height: 1.65;
    color: var(--vl-text-2);
    margin: 0 0 32px 0;
    max-width: 520px;
}

.v-context-pillars {
    display: flex;
    flex-direction: column;
    gap: 16px;
    margin-bottom: 32px;
    border-left: 3px solid #C9A84C;
    padding-left: 16px;
}

.v-context-label {
    font-size: 14px;
    font-weight: 700;
    color: var(--vl-text-1);
    display: block;
    margin-bottom: 2px;
}

.v-context-sub {
    font-size: 13.5px;
    line-height: 1.5;
    color: var(--vl-text-muted);
    display: block;
}

.v-context-footer .v-mono { color: var(--vl-text-muted); }

.v-login-card {
    background: var(--vl-surface);
    border: 1px solid var(--vl-hairline);
    border-radius: 8px;
    padding: 36px 32px;
    box-shadow: 0 8px 28px rgba(0, 31, 63, 0.08);
}

.v-card-header {
    margin-bottom: 24px;
    border-bottom: none !important;
    padding-bottom: 0 !important;
}
.v-card-title {
    font-family: 'Lora', Georgia, serif;
    font-size: 24px;
    font-weight: 700;
    color: var(--vl-text-1);
    margin: 0 0 6px 0;
}
.v-card-sub {
    font-size: 13.5px;
    color: var(--vl-text-muted);
    margin: 0;
}

.v-login-notice {
    background: #EBF2FA;
    border: 1px solid #BFDBFE;
    color: #003366;
    font-size: 13px;
    padding: 10px 14px;
    border-radius: 6px;
    margin-bottom: 20px;
    display: flex;
    align-items: center;
    gap: 8px;
}

.v-login-error {
    background: #FEF2F2;
    border: 1px solid #FECACA;
    color: #991B1B;
    font-size: 13px;
    padding: 10px 14px;
    border-radius: 6px;
    margin-bottom: 20px;
    display: flex;
    align-items: center;
    gap: 8px;
}

.v-form { display: flex; flex-direction: column; gap: 20px; }
.v-field { display: flex; flex-direction: column; gap: 6px; }
.v-field-top { display: flex; justify-content: space-between; align-items: baseline; }
.v-label { font-size: 13px; font-weight: 600; color: var(--vl-text-1); }

.v-link-forgot {
    font-size: 12.5px;
    color: #00509E;
    text-decoration: none;
    font-weight: 500;
    transition: color 140ms var(--vl-ease);
}
.v-link-forgot:hover { color: #9E7428; text-decoration: underline; }

.v-login-input {
    width: 100% !important;
    height: 42px !important;
    background: #FFFFFF !important;
    border: 1px solid var(--vl-hairline-mid) !important;
    border-radius: 6px !important;
    padding: 0 14px !important;
    font-size: 14.5px !important;
    color: var(--vl-text-1) !important;
    box-sizing: border-box !important;
    outline: none !important;
    transition: border-color 140ms var(--vl-ease), box-shadow 140ms var(--vl-ease) !important;
}
.v-login-input:focus {
    border-color: #00509E !important;
    box-shadow: 0 0 0 3px rgba(0, 80, 158, 0.12) !important;
}

.v-field-remember { margin-top: -4px; }
.v-checkbox-label { display: inline-flex; align-items: center; gap: 8px; cursor: pointer; }
.v-checkbox { width: 16px; height: 16px; accent-color: var(--vl-accent); margin: 0; cursor: pointer; }
.v-checkbox-text { font-size: 13px; color: var(--vl-text-2); }

.v-form-action { margin-top: 4px; }
.v-btn-submit {
    width: 100%;
    height: 44px;
    background: #001F3F;
    color: #FFFFFF;
    font-size: 14px;
    font-weight: 600;
    border: 1px solid #C9A84C;
    border-radius: 6px;
    cursor: pointer;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 6px;
    transition: background 140ms var(--vl-ease), color 140ms var(--vl-ease);
}
.v-btn-submit:hover {
    background: #001226;
    color: #E8C97A;
}

.v-card-register-footer {
    margin-top: 24px;
    padding-top: 16px;
    text-align: center;
    display: flex;
    flex-direction: column;
    gap: 4px;
}
.v-register-text { font-size: 12.5px; color: var(--vl-text-muted); }
.v-link-register {
    font-size: 13px;
    font-weight: 600;
    color: #00509E;
    text-decoration: none;
    transition: color 140ms var(--vl-ease);
}
.v-link-register:hover { color: #9E7428; text-decoration: underline; }

@media (max-width: 960px) {
    .v-login-grid { grid-template-columns: 1fr; gap: 36px; }
    .v-login-context { padding-right: 0; }
    .v-context-title { font-size: 28px; }
}
@media (max-width: 600px) {
    .v-login-main { padding: 36px 0 48px; }
    .v-login-card { padding: 24px 20px; }
}
{/literal}
</style>

{include file="frontend/components/footer.tpl"}
