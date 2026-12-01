{**
 * templates/frontend/pages/indexJournal.tpl
 *
 * Veridica Journals Complete Modern Academic Homepage
 * Uses the unified global header.tpl & footer.tpl shell and wires every
 * interactive element, search, discipline hub, and resource card to real OJS routes.
 *}
{include file="frontend/components/header.tpl" pageTitleTranslated=$currentJournal->getLocalizedName()}

<div class="veridica-portal-root">

    <!-- ================================================================= -->
    <!-- 1. VERIDICA NAVY & GOLD DISCOVERY HERO SECTION                    -->
    <!-- ================================================================= -->
    <section class="veridica-hero-discovery" role="region" aria-label="Discover world-class research">
        <div class="veridica-hero-inner">
            <div class="veridica-hero-left">
                <h1 class="veridica-hero-headline">Discover world-class research</h1>

                <!-- Live Search Box linking to OJS Search -->
                <form class="veridica-search-box-form" method="get" action="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="search" op="search"}">
                    <div class="veridica-search-box-wrap">
                        <input type="text" name="query" class="veridica-search-input" placeholder="Enter search terms, DOI, or author name..." aria-label="Search query" required autocomplete="off">
                        <button type="submit" class="veridica-search-submit" aria-label="Submit search">
                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#001F3F" stroke-width="2.5"><circle cx="11" cy="11" r="8"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line></svg>
                        </button>
                    </div>
                    <div class="veridica-search-sublinks">
                        <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="search"}" class="veridica-adv-search-link">Advanced search &rarr;</a>
                    </div>
                </form>
            </div>

            <!-- Veridica 3D Layered Isometric Documents Graphic -->
            <div class="veridica-hero-right" aria-hidden="true">
                <div class="veridica-iso-graphic">
                    <svg viewBox="0 0 340 260" fill="none" xmlns="http://www.w3.org/2000/svg" class="veridica-iso-svg">
                        <defs>
                            <radialGradient id="vBackdropGlow" cx="65%" cy="40%" r="55%">
                                <stop offset="0%" stop-color="#E8C97A" stop-opacity="0.85"/>
                                <stop offset="50%" stop-color="#C9A84C" stop-opacity="0.4"/>
                                <stop offset="100%" stop-color="#001F3F" stop-opacity="0"/>
                            </radialGradient>
                            <linearGradient id="docGreen" x1="0" y1="0" x2="1" y2="1">
                                <stop offset="0%" stop-color="#52B788"/>
                                <stop offset="100%" stop-color="#1B4D3E"/>
                            </linearGradient>
                            <linearGradient id="docGold" x1="0" y1="0" x2="1" y2="1">
                                <stop offset="0%" stop-color="#F5DF9E"/>
                                <stop offset="40%" stop-color="#E5C37A"/>
                                <stop offset="100%" stop-color="#C99A46"/>
                            </linearGradient>
                            <linearGradient id="docRoyal" x1="0" y1="0" x2="1" y2="1">
                                <stop offset="0%" stop-color="#38BDF8"/>
                                <stop offset="100%" stop-color="#0284C7"/>
                            </linearGradient>
                            <linearGradient id="docNavy" x1="0" y1="0" x2="1" y2="1">
                                <stop offset="0%" stop-color="#00509E"/>
                                <stop offset="60%" stop-color="#003366"/>
                                <stop offset="100%" stop-color="#001F3F"/>
                            </linearGradient>
                            <filter id="vDocShadow" x="-15%" y="-15%" width="140%" height="140%">
                                <feDropShadow dx="-6" dy="10" stdDeviation="8" flood-color="#001226" flood-opacity="0.45"/>
                            </filter>
                        </defs>

                        <path d="M140 30 C220 -10, 310 20, 330 90 C350 160, 300 240, 220 250 C140 260, 110 210, 90 160 C70 110, 90 60, 140 30 Z" fill="url(#vBackdropGlow)" />

                        <g filter="url(#vDocShadow)">
                            <path d="M 190 40 L 290 60 L 260 170 L 160 150 Z" fill="url(#docGreen)"/>
                            <path d="M 190 40 L 195 48 L 165 158 L 160 150 Z" fill="#133527" opacity="0.6"/>
                            <rect x="200" y="70" width="60" height="6" rx="3" fill="#FFFFFF" opacity="0.8"/>
                            <rect x="200" y="85" width="45" height="4" rx="2" fill="#FFFFFF" opacity="0.6"/>
                        </g>

                        <g filter="url(#vDocShadow)">
                            <path d="M 165 65 L 265 85 L 235 195 L 135 175 Z" fill="url(#docGold)"/>
                            <path d="M 165 65 L 170 73 L 140 183 L 135 175 Z" fill="#8C651E" opacity="0.6"/>
                            <rect x="175" y="95" width="60" height="6" rx="3" fill="#FFFFFF" opacity="0.9"/>
                            <rect x="175" y="110" width="45" height="4" rx="2" fill="#FFFFFF" opacity="0.7"/>
                        </g>

                        <g filter="url(#vDocShadow)">
                            <path d="M 140 90 L 240 110 L 210 220 L 110 200 Z" fill="url(#docRoyal)"/>
                            <path d="M 140 90 L 145 98 L 115 208 L 110 200 Z" fill="#0369A1" opacity="0.6"/>
                            <rect x="150" y="120" width="60" height="6" rx="3" fill="#FFFFFF" opacity="0.8"/>
                            <rect x="150" y="135" width="40" height="4" rx="2" fill="#FFFFFF" opacity="0.6"/>
                        </g>

                        <g filter="url(#vDocShadow)">
                            <path d="M 115 115 L 215 135 L 185 245 L 85 225 Z" fill="url(#docNavy)"/>
                            <path d="M 115 115 L 120 123 L 90 233 L 85 225 Z" fill="#001428" opacity="0.7"/>
                            <rect x="125" y="145" width="60" height="6" rx="3" fill="#E8C97A" opacity="0.95"/>
                            <rect x="125" y="160" width="45" height="4" rx="2" fill="#FFFFFF" opacity="0.7"/>
                            <rect x="125" y="172" width="35" height="4" rx="2" fill="#FFFFFF" opacity="0.7"/>
                        </g>
                    </svg>
                </div>
            </div>
        </div>
    </section>


    <!-- ================================================================= -->
    <!-- MAIN CONTENT CONTAINER                                            -->
    <!-- ================================================================= -->
    <div class="veridica-main-container">

        <!-- ============================================================= -->
        <!-- 2. BROWSE RESEARCH BY DISCIPLINE                              -->
        <!-- ============================================================= -->
        <section class="veridica-section" id="discipline-section" aria-labelledby="head-discipline">
            <h2 id="head-discipline" class="veridica-section-title">Browse research by discipline</h2>

            <!-- 5 Discipline Cards Row -> Each maps to live indexed articles/issues -->
            <div class="veridica-discipline-grid">
                <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="search" op="search"}?query=Autonomous" class="veridica-discipline-card">
                    <span class="veridica-disc-title">Autonomous AI &amp; Alignment</span>
                    <span class="veridica-disc-bar"></span>
                </a>

                <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="search" op="search"}?query=Genomic" class="veridica-discipline-card">
                    <span class="veridica-disc-title">Biomedical Informatics &amp; Genomics</span>
                    <span class="veridica-disc-bar"></span>
                </a>

                <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="search" op="search"}?query=Quantum" class="veridica-discipline-card">
                    <span class="veridica-disc-title">Quantum Computing &amp; Architecture</span>
                    <span class="veridica-disc-bar"></span>
                </a>

                <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="search" op="search"}?query=Cryptographic" class="veridica-discipline-card">
                    <span class="veridica-disc-title">Post-Quantum Cryptography</span>
                    <span class="veridica-disc-bar"></span>
                </a>

                <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive"}" class="veridica-discipline-card">
                    <span class="veridica-disc-title">All Veridica Volumes</span>
                    <span class="veridica-disc-bar"></span>
                </a>
            </div>

            <!-- Divider Line -->
            <div class="veridica-divider-row">
                <span class="veridica-divider-line"></span>
                <span class="veridica-divider-text">&ndash; OR explore &ndash;</span>
                <span class="veridica-divider-line"></span>
            </div>

            <!-- 4 Exploration Outlined Pill Cards -->
            <div class="veridica-explore-grid">
                <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about"}#open-access" class="veridica-explore-card">
                    <span>Diamond Open Access Policy</span>
                </a>
                <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive"}" class="veridica-explore-card">
                    <span>Volume &amp; Issue Archive</span>
                </a>
                <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="current"}" class="veridica-explore-card">
                    <span>Current Published Issue</span>
                </a>
                <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="search"}" class="veridica-explore-card">
                    <span>Advanced Article &amp; Author Search</span>
                </a>
            </div>
        </section>


        <!-- ============================================================= -->
        <!-- 3. VERIDICA OPEN ACCESS PROMINENT BANNER                      -->
        <!-- ============================================================= -->
        <section class="veridica-oa-banner" id="open-access-banner" aria-label="Veridica Open Access">
            <div class="veridica-oa-content">
                <h2 class="veridica-oa-heading">Veridica Open Access</h2>
                <p class="veridica-oa-subheading">Veridica empowers researchers, librarians and readers through:</p>
                <ul class="veridica-oa-bullets">
                    <li>Zero-APC Diamond Open Access publishing with CC BY 4.0 copyright retention</li>
                    <li>Permanent Crossref DOI registration and OAI-PMH repository harvesting</li>
                    <li>Comprehensive author templates, double-blind peer review, and global discoverability</li>
                </ul>
                <div class="veridica-oa-action">
                    <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about"}#open-access" class="veridica-btn-navy">
                        Learn More
                    </a>
                </div>
            </div>

            <div class="veridica-oa-graphic-col" aria-hidden="true">
                <div class="veridica-lock-card">
                    <svg width="90" height="90" viewBox="0 0 24 24" fill="none" class="veridica-lock-svg">
                        <path d="M7 11V7a5 5 0 0 1 9.9-1" stroke="#E8C97A" stroke-width="2.6" stroke-linecap="round"/>
                        <rect x="4" y="11" width="16" height="11" rx="2.5" fill="#001F3F" stroke="#C9A84C" stroke-width="1.2"/>
                        <path d="M8.5 16.5L10.5 18.5L15.5 13.5" stroke="#E8C97A" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"/>
                    </svg>
                </div>
            </div>
        </section>


        <!-- ============================================================= -->
        <!-- 4. INFORMATION FOR (6 ICON CARDS GRID)                        -->
        <!-- ============================================================= -->
        <section class="veridica-section" aria-labelledby="head-information-for">
            <h2 id="head-information-for" class="veridica-section-title">Information for</h2>

            <div class="veridica-info-grid">
                <!-- 1. Authors -->
                <div class="veridica-info-card">
                    <div class="veridica-info-icon">
                        <svg width="42" height="42" viewBox="0 0 24 24" fill="#003366">
                            <path d="M16 11c1.66 0 2.99-1.34 2.99-3S17.66 5 16 5c-1.66 0-3 1.34-3 3s1.34 3 3 3zm-8 0c1.66 0 2.99-1.34 2.99-3S9.66 5 8 5C6.34 5 5 6.34 5 8s1.34 3 3 3zm0 2c-2.33 0-7 1.17-7 3.5V19h14v-2.5c0-2.33-4.67-3.5-7-3.5zm8 0c-.29 0-.62.02-.97.05 1.16.84 1.97 1.97 1.97 3.45V19h6v-2.5c0-2.33-4.67-3.5-7-3.5z"/>
                        </svg>
                    </div>
                    <h3 class="veridica-info-card-title">Authors</h3>
                    <p class="veridica-info-card-desc">
                        Formatting requirements, Word and LaTeX starter templates, double-blind anonymization rules, and our online manuscript submission portal.
                    </p>
                    <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="submissions"}" class="veridica-info-card-link">
                        Author Guidelines &amp; Submissions &rarr;
                    </a>
                </div>

                <!-- 2. Editors -->
                <div class="veridica-info-card">
                    <div class="veridica-info-icon">
                        <svg width="42" height="42" viewBox="0 0 24 24" fill="#003366">
                            <path d="M3 17.25V21h3.75L17.81 9.94l-3.75-3.75L3 17.25zM20.71 7.04c.39-.39.39-1.02 0-1.41l-2.34-2.34c-.39-.39-1.02-.39-1.41 0l-1.83 1.83 3.75 3.75 1.83-1.83z"/>
                        </svg>
                    </div>
                    <h3 class="veridica-info-card-title">Editors</h3>
                    <p class="veridica-info-card-desc">
                        Meet the Editor-in-Chief, discipline Section Editors, and international advisory masthead upholding COPE editorial independence.
                    </p>
                    <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="editorialMasthead"}" class="veridica-info-card-link">
                        Editorial Board &amp; Masthead &rarr;
                    </a>
                </div>

                <!-- 3. Reviewers -->
                <div class="veridica-info-card">
                    <div class="veridica-info-icon">
                        <svg width="42" height="42" viewBox="0 0 24 24" fill="#003366">
                            <path d="M20 2H4c-1.1 0-1.99.9-1.99 2L2 22l4-4h14c1.1 0 2-.9 2-2V4c0-1.1-.9-2-2-2zm-2 12H6v-2h12v2zm0-3H6V9h12v2zm0-3H6V6h12v2z"/>
                        </svg>
                    </div>
                    <h3 class="veridica-info-card-title">Reviewers</h3>
                    <p class="veridica-info-card-desc">
                        Learn about Veridica's four-stage double-blind peer review protocol, automated similarity screening, and ethical confidentiality standards.
                    </p>
                    <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about"}#peer-review" class="veridica-info-card-link">
                        Peer Review Guidelines &rarr;
                    </a>
                </div>

                <!-- 4. Societies & Partners -->
                <div class="veridica-info-card">
                    <div class="veridica-info-icon">
                        <svg width="42" height="42" viewBox="0 0 24 24" fill="#003366">
                            <path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
                        </svg>
                    </div>
                    <h3 class="veridica-info-card-title">Aims &amp; Scope</h3>
                    <p class="veridica-info-card-desc">
                        Explore our four core scientific pillars spanning AI alignment, biomedical informatics, quantum information, and societal computing.
                    </p>
                    <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about"}" class="veridica-info-card-link">
                        Explore Aims &amp; Scope &rarr;
                    </a>
                </div>

                <!-- 5. Librarians -->
                <div class="veridica-info-card">
                    <div class="veridica-info-icon">
                        <svg width="42" height="42" viewBox="0 0 24 24" fill="#003366">
                            <path d="M4 10v7h3v-7H4zm6 0v7h3v-7h-3zM2 22h19v-3H2v3zm14-12v7h3v-7h-3zm-5-7L2 6v2h19V6l-9-3z"/>
                        </svg>
                    </div>
                    <h3 class="veridica-info-card-title">Librarians</h3>
                    <p class="veridica-info-card-desc">
                        View e-ISSN / p-ISSN catalog identifiers, CLOCKSS and PKP PN preservation commitments, and OAI-PMH harvesting endpoints.
                    </p>
                    <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about"}#journal-metadata" class="veridica-info-card-link">
                        Institutional Metadata &amp; OAI-PMH &rarr;
                    </a>
                </div>

                <!-- 6. Editorial Office -->
                <div class="veridica-info-card">
                    <div class="veridica-info-icon">
                        <svg width="42" height="42" viewBox="0 0 24 24" fill="#003366">
                            <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm1 17.93c-3.95-.49-7-3.85-7-7.93 0-.62.08-1.21.21-1.79L9 15v1c0 1.1.9 2 2 2v1.93zm6.9-2.54c-.26-.81-1-1.39-1.9-1.39h-1v-3c0-.55-.45-1-1-1H8v-2h2c.55 0 1-.45 1-1V7h2c1.1 0 2-.9 2-2v-.41c2.93 1.19 5 4.06 5 7.41 0 2.08-.8 3.97-2.1 5.39z"/>
                        </svg>
                    </div>
                    <h3 class="veridica-info-card-title">Editorial Inquiries</h3>
                    <p class="veridica-info-card-desc">
                        Contact department editors regarding manuscript tracking, special issue proposals, galley proofs, or technical submission support.
                    </p>
                    <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="contact"}" class="veridica-info-card-link">
                        Contact Editorial Office &rarr;
                    </a>
                </div>
            </div>
        </section>


        <!-- ============================================================= -->
        <!-- 5. REAL CURRENT ISSUE ARTICLES (VERIDICA ARTICLE STREAM)      -->
        <!-- ============================================================= -->
        <section class="veridica-section" id="current-articles" aria-labelledby="head-current-articles">
            <div class="veridica-section-header-row">
                <div>
                    <h2 id="head-current-articles" class="veridica-section-title" style="margin-bottom: 4px;">
                        Latest Published Research
                    </h2>
                    <p class="veridica-section-subtitle">
                        {if $issue}
                            {$issueSeries|escape|default:$issue->getIssueIdentification()|escape} &bull; Diamond Open Access &bull; Peer-Reviewed
                        {else}
                            Peer-Reviewed Academic Articles in Current Volume
                        {/if}
                    </p>
                </div>
                <div>
                    <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive"}" class="veridica-btn-outline">
                        View Past Issues &rarr;
                    </a>
                </div>
            </div>

            {if $publishedSubmissions}
                <div class="veridica-articles-list">
                    {foreach name=sections from=$publishedSubmissions item=section}
                        {if $section.articles}
                            {foreach from=$section.articles item=article}
                                {assign var=publication value=$article->getCurrentPublication()}
                                {assign var=articlePath value=$publication->getData('urlPath')|default:$article->getId()}

                                <article class="veridica-article-item">
                                    <div class="veridica-art-badge-row">
                                        <span class="veridica-badge-type">{if $section.title}{$section.title|escape}{else}RESEARCH ARTICLE{/if}</span>
                                        <span class="veridica-badge-oa"><i class="fas fa-lock-open"></i> OPEN ACCESS</span>
                                        {if $publication->getData('pages')}
                                            <span class="veridica-art-meta-tag">pp. {$publication->getData('pages')|escape}</span>
                                        {/if}
                                        {if $publication->getData('datePublished')}
                                            <span class="veridica-art-meta-tag">Published {$publication->getData('datePublished')|date_format:$dateFormatShort}</span>
                                        {/if}
                                    </div>

                                    <h3 class="veridica-art-title">
                                        <a href="{url page="article" op="view" path=$articlePath}">
                                            {$publication->getLocalizedTitle(null, 'html')|strip_unsafe_html}
                                        </a>
                                    </h3>

                                    {if $publication->getData('authors')}
                                        <div class="veridica-art-authors">
                                            {foreach from=$publication->getData('authors') item=author name=authLoop}
                                                <span class="veridica-author-name">
                                                    {$author->getFullName()|escape}
                                                    {if $author->getData('orcid')}
                                                        <a href="{$author->getData('orcid')|escape}" target="_blank" rel="noopener" class="veridica-orcid-icon" title="ORCID iD">
                                                            <i class="fab fa-orcid"></i>
                                                        </a>
                                                    {/if}
                                                </span>{if !$smarty.foreach.authLoop.last}, {/if}
                                            {/foreach}
                                        </div>
                                    {/if}

                                    {if $publication->getLocalizedData('abstract')}
                                        <p class="veridica-art-abstract">
                                            {$publication->getLocalizedData('abstract')|strip_tags|truncate:260:"...":false|escape}
                                        </p>
                                    {/if}

                                    <div class="veridica-art-actions-row">
                                        <div class="veridica-art-galleys">
                                            {if $publication->getData('galleys')}
                                                {foreach from=$publication->getData('galleys') item=galley}
                                                    {if $galley->isPdfGalley()}
                                                        <a class="veridica-galley-btn veridica-btn-pdf" href="{url page="article" op="view" path=$articlePath|to_array:$galley->getBestGalleyId()}">
                                                            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline><line x1="16" y1="13" x2="8" y2="13"></line><line x1="16" y1="17" x2="8" y2="17"></line></svg>
                                                            <span>PDF</span>
                                                        </a>
                                                    {else}
                                                        <a class="veridica-galley-btn veridica-btn-html" href="{url page="article" op="view" path=$articlePath|to_array:$galley->getBestGalleyId()}">
                                                            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="16 18 22 12 16 6"></polyline><polyline points="8 6 2 12 8 18"></polyline></svg>
                                                            <span>{$galley->getGalleyLabel()|escape}</span>
                                                        </a>
                                                    {/if}
                                                {/foreach}
                                            {/if}
                                        </div>

                                        <a href="{url page="article" op="view" path=$articlePath}" class="veridica-read-link">
                                            <span>Full Article Details</span> &rarr;
                                        </a>
                                    </div>
                                </article>
                            {/foreach}
                        {/if}
                    {/foreach}
                </div>
            {else}
                <div class="veridica-article-item">
                    <p class="veridica-art-abstract" style="margin: 0;">No articles are published in the current issue yet. Browse the <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive"}">Issue Archive</a> to view past volumes.</p>
                </div>
            {/if}
        </section>


        <!-- ============================================================= -->
        <!-- 6. YOU MIGHT BE INTERESTED IN (4 FEATURE CARDS)               -->
        <!-- ============================================================= -->
        <section class="veridica-section" aria-labelledby="head-interested">
            <h2 id="head-interested" class="veridica-section-title">You might be interested in</h2>

            <div class="veridica-interested-grid">
                <!-- Card 1: Current Issue -->
                <div class="veridica-card-vertical">
                    <div class="veridica-card-header-icon">
                        <svg width="44" height="44" viewBox="0 0 24 24" fill="#001F3F">
                            <path d="M4 9v6h4l5 5V4L8 9H4zm13.5 3c0-1.77-1.02-3.29-2.5-4.03v8.05c1.48-.73 2.5-2.25 2.5-4.02zM14 3.23v2.06c2.89.86 5 3.54 5 6.71s-2.11 5.85-5 6.71v2.06c4.01-.91 7-4.49 7-8.77s-2.99-7.86-7-8.77z"/>
                        </svg>
                    </div>
                    <div class="veridica-card-body">
                        <h3 class="veridica-card-heading">{if $issue}{$issue->getIssueIdentification()|escape}{else}Current Issue Now Published{/if}</h3>
                        <p class="veridica-card-text">
                            Explore the full table of contents featuring peer-reviewed papers in autonomous AI alignment, single-cell genomics, and post-quantum security.
                        </p>
                    </div>
                    <div class="veridica-card-footer">
                        <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="current"}" class="veridica-card-btn">
                            Browse Current Issue
                        </a>
                    </div>
                </div>

                <!-- Card 2: Editorial Ethics & Masthead -->
                <div class="veridica-card-vertical">
                    <div class="veridica-card-header-icon">
                        <svg width="44" height="44" viewBox="0 0 48 48" fill="none" stroke="#001F3F" stroke-width="3.5" stroke-linecap="round" stroke-linejoin="round">
                            <circle cx="24" cy="22" r="5" fill="#001F3F"/>
                            <path d="M12 38c0-5.5 5.5-9 12-9s12 3.5 12 9" />
                            <path d="M7 21a17 17 0 0 1 34 0" />
                            <circle cx="9" cy="21" r="3.5" fill="#C9A84C" stroke="none"/>
                            <rect x="33" y="17" width="7" height="7" rx="1" fill="#C9A84C" stroke="none"/>
                            <circle cx="24" cy="7" r="3.5" fill="#C9A84C" stroke="none"/>
                        </svg>
                    </div>
                    <div class="veridica-card-body">
                        <h3 class="veridica-card-heading">Editorial Governance &amp; COPE Ethics</h3>
                        <p class="veridica-card-text">
                            &bull; Meet the <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="editorialMasthead"}">International Editorial Board &amp; Section Editors</a>.<br><br>
                            &bull; Review our <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about"}#peer-review">double-blind peer review &amp; similarity check protocols</a>.
                        </p>
                    </div>
                    <div class="veridica-card-footer">
                        <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="editorialMasthead"}" class="veridica-card-btn">
                            View Editorial Masthead
                        </a>
                    </div>
                </div>

                <!-- Card 3: Manuscript Templates & Guidelines -->
                <div class="veridica-card-vertical">
                    <div class="veridica-card-header-icon">
                        <svg width="44" height="44" viewBox="0 0 48 48" fill="#001F3F">
                            <path d="M22 10.5V36.5c-4.2-1.3-9-1.3-13.5 0V10.5c4.5-1.3 9.3-1.3 13.5 0zm4 0V36.5c4.2-1.3 9-1.3 13.5 0V10.5c-4.5-1.3-9.3-1.3-13.5 0z" fill="none" stroke="#001F3F" stroke-width="3.5" stroke-linejoin="round"/>
                            <path d="M12 18h7M12 24h7M12 30h5M29 18h7M29 24h7M29 30h5" stroke="#C9A84C" stroke-width="2.5" stroke-linecap="round"/>
                        </svg>
                    </div>
                    <div class="veridica-card-body">
                        <h3 class="veridica-card-heading">Author Preparation &amp; Templates</h3>
                        <p class="veridica-card-text">
                            Download official Word (.docx), LaTeX/Overleaf (.zip), and APA 7th CSL citation styles, and review our 5-phase submission lifecycle.
                        </p>
                    </div>
                    <div class="veridica-card-footer">
                        <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="submissions"}#templates" class="veridica-card-btn">
                            Get Manuscript Templates
                        </a>
                    </div>
                </div>

                <!-- Card 4: Veridica Profile -->
                <div class="veridica-card-vertical">
                    <div class="veridica-card-header-icon">
                        <svg width="44" height="44" viewBox="0 0 48 48" fill="#001F3F">
                            <rect x="30" y="8" width="3" height="32" fill="#001F3F"/>
                            <polygon points="33,9 43,14 33,19" fill="#C9A84C"/>
                            <circle cx="19" cy="14" r="5" fill="#001F3F"/>
                            <path d="M14 23h10l2 8h-4v9h-4v-9h-2l-2-8z" fill="#001F3F"/>
                        </svg>
                    </div>
                    <div class="veridica-card-body">
                        <h3 class="veridica-card-heading">Veridica Researcher Profile</h3>
                        <p class="veridica-card-text">
                            &bull; Submit new manuscripts and monitor editorial review decisions in real time.<br><br>
                            &bull; Connect your ORCID iD, manage reviewer assignments, and update notification preferences.
                        </p>
                    </div>
                    <div class="veridica-card-footer">
                        {if $isUserLoggedIn}
                            <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="submissions"}" class="veridica-card-btn">
                                Open Submission Dashboard
                            </a>
                        {else}
                            <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="login"}" class="veridica-card-btn">
                                Sign in / Create Profile
                            </a>
                        {/if}
                    </div>
                </div>
            </div>
        </section>


        <!-- ============================================================= -->
        <!-- 7. JOURNAL TOOLS & REPOSITORY ACCESS (ALL CLICKABLE LINKS)    -->
        <!-- ============================================================= -->
        <section class="veridica-section" aria-labelledby="head-also-veridica">
            <h2 id="head-also-veridica" class="veridica-section-title">Journal tools &amp; repository access</h2>

            <div class="veridica-also-grid">
                <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="current"}" class="veridica-also-item">
                    <h3 class="veridica-also-title">Current Issue TOC</h3>
                    <p class="veridica-also-sub">Full table of contents &amp; galleys</p>
                </a>
                <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive"}" class="veridica-also-item">
                    <h3 class="veridica-also-title">Past Issue Archive</h3>
                    <p class="veridica-also-sub">Browse all published volumes</p>
                </a>
                <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="search"}" class="veridica-also-item">
                    <h3 class="veridica-also-title">Article Search Console</h3>
                    <p class="veridica-also-sub">Filter by keyword, author &amp; date</p>
                </a>
                <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="submissions"}#templates" class="veridica-also-item">
                    <h3 class="veridica-also-title">Author Templates</h3>
                    <p class="veridica-also-sub">Word, LaTeX &amp; CSL citation packs</p>
                </a>
                <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="editorialMasthead"}" class="veridica-also-item">
                    <h3 class="veridica-also-title">Editorial Masthead</h3>
                    <p class="veridica-also-sub">Board members &amp; section editors</p>
                </a>
                <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="oai"}?verb=Identify" target="_blank" rel="noopener" class="veridica-also-item">
                    <h3 class="veridica-also-title">OAI-PMH Harvesting</h3>
                    <p class="veridica-also-sub">Machine-readable XML metadata</p>
                </a>
                <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="privacy"}" class="veridica-also-item">
                    <h3 class="veridica-also-title">Privacy &amp; Governance</h3>
                    <p class="veridica-also-sub">GDPR, DPDP &amp; manuscript secrecy</p>
                </a>
                <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="contact"}" class="veridica-also-item">
                    <h3 class="veridica-also-title">Editorial Helpdesk</h3>
                    <p class="veridica-also-sub">Direct inquiry &amp; support office</p>
                </a>
            </div>
        </section>

    </div><!-- .veridica-main-container -->

</div><!-- .veridica-portal-root -->

<style>
{literal}
.veridica-portal-root {
    font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif !important;
    color: var(--v-text) !important;
    background-color: #FFFFFF !important;
    overflow-x: hidden !important;
    -webkit-font-smoothing: antialiased !important;
}

/* 1. VERIDICA HERO DISCOVERY (NAVY & GOLD PALETTE) */
.veridica-hero-discovery {
    background: radial-gradient(circle at 82% 28%, rgba(201, 168, 76, 0.22) 0%, transparent 55%), linear-gradient(135deg, #001428 0%, #002244 45%, #003366 80%, #0B4F8A 100%);
    padding: 56px 24px 64px;
    position: relative;
    overflow: hidden;
}

.veridica-hero-inner {
    max-width: 1240px;
    margin: 0 auto;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 40px;
}

.veridica-hero-left {
    flex: 1;
    max-width: 640px;
    z-index: 2;
}

.veridica-hero-headline {
    color: #FFFFFF;
    font-family: 'Lora', Georgia, serif;
    font-size: 42px;
    font-weight: 700;
    letter-spacing: -0.6px;
    line-height: 1.15;
    margin: 0 0 28px 0;
    text-shadow: 0 2px 4px rgba(0,0,0,0.25);
}

.veridica-search-box-form {
    max-width: 580px;
}

.veridica-search-box-wrap {
    display: flex;
    align-items: center;
    background: #FFFFFF;
    border-radius: 4px;
    overflow: hidden;
    box-shadow: 0 8px 28px rgba(0, 18, 38, 0.35);
    border: 1px solid rgba(201, 168, 76, 0.3);
}

.veridica-search-input {
    flex: 1;
    border: none;
    outline: none;
    padding: 16px 20px;
    font-size: 15.5px;
    color: #1E293B;
    background: transparent;
}

.veridica-search-input::placeholder {
    color: #94A3B8;
}

.veridica-search-submit {
    background: var(--v-gold);
    border: none;
    padding: 16px 22px;
    cursor: pointer;
    display: flex;
    align-items: center;
    justify-content: center;
    transition: background 0.15s ease;
}

.veridica-search-submit:hover {
    background: var(--v-gold-light);
}

.veridica-search-sublinks {
    margin-top: 12px;
}

.veridica-adv-search-link {
    color: var(--v-gold-light);
    font-size: 13.5px;
    font-weight: 600;
    text-decoration: underline;
    text-underline-offset: 3px;
    opacity: 0.95;
    transition: opacity 0.15s ease, color 0.15s ease;
}

.veridica-adv-search-link:hover {
    color: #FFFFFF;
    opacity: 1;
}

.veridica-hero-right {
    flex: 0 0 360px;
    display: flex;
    justify-content: center;
    align-items: center;
    z-index: 1;
}

.veridica-iso-svg {
    width: 100%;
    max-width: 360px;
    height: auto;
    filter: drop-shadow(0 14px 32px rgba(0, 18, 38, 0.4));
}

/* MAIN LAYOUT WRAPPER */
.veridica-main-container {
    max-width: 1240px;
    margin: 0 auto;
    padding: 56px 24px 80px;
}

.veridica-section {
    margin-bottom: 64px;
}

.veridica-section-title {
    font-family: 'Lora', Georgia, serif;
    font-size: 28px;
    font-weight: 700;
    color: var(--v-navy);
    margin: 0 0 24px 0;
    letter-spacing: -0.4px;
}

.veridica-section-header-row {
    display: flex;
    justify-content: space-between;
    align-items: flex-end;
    margin-bottom: 24px;
    border-bottom: 2px solid var(--v-border-light);
    padding-bottom: 12px;
}

.veridica-section-subtitle {
    font-size: 13.5px;
    color: var(--v-text-muted);
    margin: 0;
    font-weight: 500;
}

/* 2. BROWSE RESEARCH BY DISCIPLINE */
.veridica-discipline-grid {
    display: grid;
    grid-template-columns: repeat(5, 1fr);
    gap: 16px;
}

.veridica-discipline-card {
    background: #FFFFFF;
    border: 1px solid var(--v-border);
    border-radius: 4px;
    padding: 24px 16px;
    text-align: center;
    text-decoration: none;
    box-shadow: var(--v-card-shadow);
    transition: all 0.2s ease;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    min-height: 84px;
}

.veridica-discipline-card:hover {
    border-color: var(--v-gold);
    box-shadow: var(--v-hover-shadow);
    transform: translateY(-2px);
}

.veridica-disc-title {
    font-size: 13.5px;
    font-weight: 600;
    color: var(--v-text);
    line-height: 1.35;
}

.veridica-disc-bar {
    width: 32px;
    height: 3px;
    background: var(--v-navy);
    border-radius: 2px;
    margin-top: 12px;
    transition: width 0.2s ease, background 0.2s ease;
}

.veridica-discipline-card:hover .veridica-disc-bar {
    width: 48px;
    background: var(--v-gold);
}

.veridica-divider-row {
    display: flex;
    align-items: center;
    justify-content: center;
    margin: 28px 0;
    gap: 16px;
}

.veridica-divider-line {
    flex: 1;
    height: 1px;
    background: #E2E8F0;
}

.veridica-divider-text {
    font-size: 13px;
    font-weight: 500;
    color: var(--v-text-muted);
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

.veridica-explore-grid {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 16px;
}

.veridica-explore-card {
    background: #FFFFFF;
    border: 1px solid #CBD5E1;
    border-radius: 4px;
    padding: 16px 20px;
    text-align: center;
    text-decoration: none;
    font-size: 13.5px;
    font-weight: 600;
    color: var(--v-navy);
    box-shadow: var(--v-card-shadow);
    transition: all 0.2s ease;
    display: flex;
    align-items: center;
    justify-content: center;
    min-height: 56px;
}

.veridica-explore-card:hover {
    border-color: var(--v-gold);
    background: #F8FAFC;
    transform: translateY(-1px);
    box-shadow: 0 4px 14px rgba(0, 31, 63, 0.08);
}

/* 3. VERIDICA OPEN ACCESS BANNER */
.veridica-oa-banner {
    background: #F8F9FA;
    border: 1px solid var(--v-border);
    border-radius: 8px;
    padding: 40px 48px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 40px;
    margin-bottom: 64px;
    box-shadow: var(--v-card-shadow);
}

.veridica-oa-content {
    flex: 1;
    max-width: 620px;
}

.veridica-oa-heading {
    font-family: 'Lora', Georgia, serif;
    font-size: 28px;
    font-weight: 700;
    color: var(--v-navy);
    margin: 0 0 12px 0;
    letter-spacing: -0.4px;
}

.veridica-oa-subheading {
    font-size: 15px;
    font-weight: 500;
    color: var(--v-text);
    margin: 0 0 16px 0;
}

.veridica-oa-bullets {
    list-style: disc;
    padding-left: 20px;
    margin: 0 0 24px 0;
    font-size: 14.5px;
    color: var(--v-text-muted);
    line-height: 1.8;
}

.veridica-btn-navy {
    background: var(--v-navy);
    color: #FFFFFF !important;
    font-size: 14px;
    font-weight: 600;
    padding: 11px 30px;
    border-radius: 4px;
    text-decoration: none;
    display: inline-block;
    border: 1px solid var(--v-gold);
    transition: all 0.15s ease;
}

.veridica-btn-navy:hover {
    background: var(--v-navy-dark);
    box-shadow: 0 4px 12px rgba(0, 31, 63, 0.25);
    color: var(--v-gold-light) !important;
}

.veridica-oa-graphic-col {
    flex: 0 0 280px;
    display: flex;
    justify-content: center;
}

.veridica-lock-card {
    background: linear-gradient(135deg, #001F3F 0%, #003366 100%);
    width: 220px;
    height: 140px;
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    box-shadow: 0 8px 24px rgba(0, 31, 63, 0.28);
    border: 1px solid rgba(201, 168, 76, 0.4);
}

/* 4. INFORMATION FOR */
.veridica-info-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 24px;
}

.veridica-info-card {
    background: #FFFFFF;
    border: 1px solid var(--v-border);
    border-radius: 6px;
    padding: 28px 24px;
    box-shadow: var(--v-card-shadow);
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    transition: all 0.2s ease;
}

.veridica-info-card:hover {
    transform: translateY(-2px);
    box-shadow: var(--v-hover-shadow);
    border-color: var(--v-gold);
}

.veridica-info-icon {
    margin-bottom: 16px;
}

.veridica-info-card-title {
    font-size: 18px;
    font-weight: 700;
    color: var(--v-text);
    margin: 0 0 10px 0;
}

.veridica-info-card-desc {
    font-size: 14px;
    line-height: 1.6;
    color: var(--v-text-muted);
    margin: 0 0 18px 0;
    flex: 1;
}

.veridica-info-card-link {
    font-size: 13.5px;
    font-weight: 600;
    color: var(--v-blue-accent);
    text-decoration: none;
    display: inline-flex;
    align-items: center;
    gap: 4px;
    transition: gap 0.15s ease, color 0.15s ease;
}

.veridica-info-card-link:hover {
    text-decoration: underline;
    color: var(--v-gold-dark);
    gap: 6px;
}

/* 5. VERIDICA ARTICLE STREAM */
.veridica-articles-list {
    display: flex;
    flex-direction: column;
    gap: 20px;
}

.veridica-article-item {
    background: #FFFFFF;
    border: 1px solid var(--v-border);
    border-radius: 6px;
    padding: 26px 28px;
    box-shadow: var(--v-card-shadow);
    transition: all 0.2s ease;
}

.veridica-article-item:hover {
    box-shadow: var(--v-hover-shadow);
    border-color: #CBD5E1;
}

.veridica-art-badge-row {
    display: flex;
    align-items: center;
    flex-wrap: wrap;
    gap: 10px;
    margin-bottom: 12px;
}

.veridica-badge-type {
    font-size: 11px;
    font-weight: 800;
    letter-spacing: 0.5px;
    color: var(--v-navy);
    background: var(--v-blue-light);
    padding: 3px 8px;
    border-radius: 3px;
    text-transform: uppercase;
}

.veridica-badge-oa {
    font-size: 11px;
    font-weight: 700;
    color: #059669;
    background: #ECFDF5;
    border: 1px solid #A7F3D0;
    padding: 3px 8px;
    border-radius: 3px;
    display: inline-flex;
    align-items: center;
    gap: 4px;
}

.veridica-art-meta-tag {
    font-size: 12.5px;
    color: #64748B;
    font-weight: 500;
}

.veridica-art-title {
    font-family: 'Lora', Georgia, serif;
    font-size: 22px;
    font-weight: 700;
    line-height: 1.35;
    margin: 0 0 10px 0;
}

.veridica-art-title a {
    color: var(--v-navy);
    text-decoration: none;
    transition: color 0.15s ease;
}

.veridica-art-title a:hover {
    color: var(--v-blue-accent);
}

.veridica-art-authors {
    font-size: 14px;
    color: #334155;
    margin-bottom: 12px;
    font-weight: 500;
}

.veridica-author-name {
    display: inline-flex;
    align-items: center;
    gap: 4px;
}

.veridica-orcid-icon {
    color: #A6CE39;
    font-size: 13px;
    text-decoration: none;
}

.veridica-art-abstract {
    font-size: 14.5px;
    line-height: 1.65;
    color: #475569;
    margin: 0 0 18px 0;
}

.veridica-art-actions-row {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 12px;
    border-top: 1px solid #F1F5F9;
    padding-top: 14px;
}

.veridica-art-galleys {
    display: flex;
    gap: 8px;
}

.veridica-galley-btn {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    font-size: 12px;
    font-weight: 700;
    padding: 6px 14px;
    border-radius: 4px;
    text-decoration: none;
    transition: all 0.15s ease;
}

.veridica-btn-pdf {
    background: #FEF2F2;
    color: #B91C1C;
    border: 1px solid #FECACA;
}

.veridica-btn-pdf:hover {
    background: #B91C1C;
    color: #FFFFFF;
}

.veridica-btn-html {
    background: var(--v-blue-light);
    color: var(--v-blue-accent);
    border: 1px solid #BFDBFE;
}

.veridica-btn-html:hover {
    background: var(--v-blue-accent);
    color: #FFFFFF;
}

.veridica-read-link {
    font-size: 13px;
    font-weight: 600;
    color: var(--v-navy);
    text-decoration: none;
    transition: color 0.15s ease;
}

.veridica-read-link:hover {
    color: var(--v-gold-dark);
    text-decoration: underline;
}

.veridica-btn-outline {
    border: 1px solid var(--v-navy);
    color: var(--v-navy);
    background: transparent;
    padding: 8px 18px;
    border-radius: 4px;
    font-size: 13px;
    font-weight: 600;
    text-decoration: none;
    transition: all 0.15s ease;
}

.veridica-btn-outline:hover {
    background: var(--v-navy);
    color: #FFFFFF;
}

/* 6. YOU MIGHT BE INTERESTED IN */
.veridica-interested-grid {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 20px;
}

.veridica-card-vertical {
    background: #FFFFFF;
    border: 1px solid var(--v-border);
    border-radius: 6px;
    overflow: hidden;
    box-shadow: var(--v-card-shadow);
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    transition: all 0.2s ease;
}

.veridica-card-vertical:hover {
    transform: translateY(-2px);
    box-shadow: var(--v-hover-shadow);
    border-color: var(--v-gold);
}

.veridica-card-header-icon {
    background: var(--v-blue-light);
    padding: 32px 20px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.veridica-card-body {
    padding: 24px 20px 20px;
    flex: 1;
}

.veridica-card-heading {
    font-size: 16px;
    font-weight: 700;
    color: var(--v-text);
    margin: 0 0 12px 0;
    line-height: 1.35;
}

.veridica-card-text {
    font-size: 13px;
    line-height: 1.6;
    color: var(--v-text-muted);
    margin: 0;
}

.veridica-card-text a {
    color: var(--v-navy);
    text-decoration: underline;
}

.veridica-card-footer {
    padding: 0 20px 24px;
}

.veridica-card-btn {
    display: block;
    width: 100%;
    text-align: center;
    border: 1px solid var(--v-navy);
    background: transparent;
    color: var(--v-navy);
    padding: 9px 12px;
    border-radius: 4px;
    font-size: 12.5px;
    font-weight: 600;
    text-decoration: none;
    transition: all 0.15s ease;
    box-sizing: border-box;
}

.veridica-card-btn:hover {
    background: var(--v-navy);
    color: #FFFFFF;
}

/* 7. JOURNAL TOOLS & REPOSITORY ACCESS (ALL LINK CARDS) */
.veridica-also-grid {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 16px;
}

.veridica-also-item {
    display: block;
    background: #FFFFFF;
    border: 1px solid var(--v-border);
    border-radius: 4px;
    padding: 20px 18px;
    box-shadow: var(--v-card-shadow);
    transition: all 0.2s ease;
    text-align: center;
    text-decoration: none;
}

.veridica-also-item:hover {
    border-color: var(--v-gold);
    transform: translateY(-2px);
    box-shadow: 0 4px 14px rgba(0, 31, 63, 0.1);
}

.veridica-also-title {
    font-size: 15px;
    font-weight: 700;
    color: var(--v-navy);
    margin: 0 0 4px 0;
}

.veridica-also-sub {
    font-size: 12px;
    color: var(--v-text-muted);
    margin: 0;
}

/* RESPONSIVE BREAKPOINTS */
@media (max-width: 1024px) {
    .veridica-discipline-grid { grid-template-columns: repeat(3, 1fr); }
    .veridica-explore-grid { grid-template-columns: repeat(2, 1fr); }
    .veridica-interested-grid { grid-template-columns: repeat(2, 1fr); }
    .veridica-also-grid { grid-template-columns: repeat(2, 1fr); }
}

@media (max-width: 768px) {
    .veridica-hero-inner { flex-direction: column; text-align: center; gap: 24px; }
    .veridica-hero-left { max-width: 100%; }
    .veridica-hero-headline { font-size: 30px; }
    .veridica-hero-right { display: none; }
    .veridica-discipline-grid { grid-template-columns: 1fr; }
    .veridica-explore-grid { grid-template-columns: 1fr; }
    .veridica-oa-banner { flex-direction: column; padding: 24px; text-align: center; }
    .veridica-oa-bullets { text-align: left; }
    .veridica-info-grid { grid-template-columns: 1fr; }
    .veridica-interested-grid { grid-template-columns: 1fr; }
    .veridica-also-grid { grid-template-columns: 1fr; }
}
{/literal}
</style>

{include file="frontend/components/footer.tpl"}
