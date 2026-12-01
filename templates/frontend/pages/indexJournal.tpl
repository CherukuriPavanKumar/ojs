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
    <section class="veridica-hero-discovery" id="veridicaHeroSection" role="region" aria-label="Discover world-class research">
        <canvas id="veridicaHeroCanvas" class="veridica-hero-canvas" aria-hidden="true"></canvas>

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

            <!-- Interactive 3D Globe Stage + Quick Discipline Orbit Links -->
            <div class="veridica-hero-right" id="veridicaGlobeStage">
                <div class="veridica-globe-labels" aria-label="Featured research domains">
                    <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="search" op="search"}?query=Autonomous" class="veridica-orbit-chip veridica-chip-1" data-cluster="0">
                        <span class="veridica-chip-dot"></span>
                        <span>Autonomous AI</span>
                    </a>
                    <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="search" op="search"}?query=Genomic" class="veridica-orbit-chip veridica-chip-2" data-cluster="1">
                        <span class="veridica-chip-dot"></span>
                        <span>Genomics</span>
                    </a>
                    <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="search" op="search"}?query=Quantum" class="veridica-orbit-chip veridica-chip-3" data-cluster="2">
                        <span class="veridica-chip-dot"></span>
                        <span>Quantum</span>
                    </a>
                    <a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="search" op="search"}?query=Cryptographic" class="veridica-orbit-chip veridica-chip-4" data-cluster="3">
                        <span class="veridica-chip-dot"></span>
                        <span>Post-Quantum Crypto</span>
                    </a>
                </div>
            </div>
        </div>

        <button type="button" class="veridica-motion-toggle" id="veridicaMotionToggle" aria-label="Pause background animation" title="Pause background animation">
            <svg class="v-icon-pause" width="14" height="14" viewBox="0 0 24 24" fill="currentColor"><rect x="6" y="4" width="4" height="16" rx="1"/><rect x="14" y="4" width="4" height="16" rx="1"/></svg>
            <svg class="v-icon-play" width="14" height="14" viewBox="0 0 24 24" fill="currentColor" style="display:none;"><polygon points="6,4 20,12 6,20"/></svg>
            <span class="v-motion-label">Pause</span>
        </button>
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

/* 1. VERIDICA HERO DISCOVERY (NAVY & GOLD PALETTE + 3D CANVAS) */
.veridica-hero-discovery {
    background: radial-gradient(circle at 78% 46%, rgba(201, 168, 76, 0.16) 0%, transparent 52%), linear-gradient(135deg, #001022 0%, #001F3F 48%, #003366 85%, #08427B 100%);
    padding: 68px 24px 72px;
    min-height: 360px;
    display: flex;
    align-items: center;
    position: relative;
    overflow: hidden;
    cursor: grab;
}

.veridica-hero-discovery:active {
    cursor: grabbing;
}

.veridica-hero-canvas {
    position: absolute;
    inset: 0;
    width: 100%;
    height: 100%;
    display: block;
    z-index: 1;
    pointer-events: none;
}

.veridica-hero-inner {
    width: 100%;
    max-width: 1240px;
    margin: 0 auto;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 40px;
    position: relative;
    z-index: 2;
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
    flex: 0 0 460px;
    height: 290px;
    position: relative;
    display: flex;
    justify-content: center;
    align-items: center;
    z-index: 2;
    pointer-events: none;
}

.veridica-globe-labels {
    position: relative;
    width: 100%;
    height: 100%;
}

.veridica-orbit-chip {
    position: absolute;
    pointer-events: auto;
    display: inline-flex;
    align-items: center;
    gap: 7px;
    padding: 6px 12px;
    border-radius: 999px;
    background: rgba(0, 18, 38, 0.72);
    backdrop-filter: blur(8px);
    -webkit-backdrop-filter: blur(8px);
    border: 1px solid rgba(201, 168, 76, 0.42);
    color: #F8FAFC !important;
    font-size: 11.5px;
    font-weight: 600;
    letter-spacing: 0.2px;
    text-decoration: none;
    box-shadow: 0 6px 20px rgba(0, 10, 24, 0.38);
    transition: transform 0.2s cubic-bezier(0.22, 1, 0.36, 1), border-color 0.2s ease, background 0.2s ease, color 0.2s ease;
}

.veridica-orbit-chip:hover {
    transform: translateY(-2px) scale(1.03);
    border-color: #E8C97A;
    background: rgba(0, 31, 63, 0.92);
    color: #E8C97A !important;
}

.veridica-chip-dot {
    width: 6px;
    height: 6px;
    border-radius: 50%;
    background: #E8C97A;
    box-shadow: 0 0 8px rgba(232, 201, 122, 0.85);
}

.veridica-chip-1 { top: 20px; left: 26px; }
.veridica-chip-2 { top: 34px; right: 12px; }
.veridica-chip-3 { bottom: 30px; left: 14px; }
.veridica-chip-4 { bottom: 18px; right: 6px; }

@media (prefers-reduced-motion: no-preference) {
    .veridica-chip-1 { animation: vChipDrift 6.0s ease-in-out infinite; }
    .veridica-chip-2 { animation: vChipDrift 6.8s ease-in-out 0.9s infinite; }
    .veridica-chip-3 { animation: vChipDrift 6.4s ease-in-out 1.6s infinite; }
    .veridica-chip-4 { animation: vChipDrift 7.0s ease-in-out 0.4s infinite; }
}

.veridica-hero-discovery.is-paused .veridica-orbit-chip {
    animation-play-state: paused !important;
}

@keyframes vChipDrift {
    0%, 100% { transform: translateY(0px); }
    50% { transform: translateY(-4px); }
}

.veridica-motion-toggle {
    position: absolute;
    right: 18px;
    bottom: 14px;
    z-index: 3;
    display: inline-flex;
    align-items: center;
    gap: 6px;
    padding: 5px 11px;
    border-radius: 999px;
    background: rgba(0, 18, 38, 0.58);
    border: 1px solid rgba(201, 168, 76, 0.32);
    color: rgba(241, 245, 249, 0.85);
    font-size: 11px;
    font-weight: 600;
    cursor: pointer;
    transition: background 0.15s ease, border-color 0.15s ease, color 0.15s ease;
}

.veridica-motion-toggle:hover {
    background: rgba(0, 31, 63, 0.88);
    border-color: #E8C97A;
    color: #E8C97A;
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

<script>
{literal}
(function() {
    var hero = document.getElementById('veridicaHeroSection');
    var canvas = document.getElementById('veridicaHeroCanvas');
    var stage = document.getElementById('veridicaGlobeStage');
    var toggleBtn = document.getElementById('veridicaMotionToggle');
    if (!hero || !canvas) return;

    var ctx = canvas.getContext('2d');
    if (!ctx) return;

    var reducedMotion = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    var paused = reducedMotion;
    var rafId = null;

    var width = 0, height = 0, dpr = 1;
    var cx = 0, cy = 0, globeRadius = 128;

    // 3D Fibonacci Lattice Points
    var N = 136;
    var nodes = [];
    var goldenAngle = Math.PI * (3 - Math.sqrt(5));
    for (var i = 0; i < N; i++) {
        var y = 1 - (i / (N - 1)) * 2;
        var r = Math.sqrt(1 - y * y);
        var theta = goldenAngle * i;
        nodes.push({
            x: Math.cos(theta) * r,
            y: y,
            z: Math.sin(theta) * r,
            isHub: (i % 7 === 0),
            cluster: i % 4,
            pulse: Math.random() * Math.PI * 2
        });
    }

    // Precompute neighbor edges for crisp geodesic wireframe
    var edges = [];
    for (var a = 0; a < N; a++) {
        for (var b = a + 1; b < N; b++) {
            var dx = nodes[a].x - nodes[b].x;
            var dy = nodes[a].y - nodes[b].y;
            var dz = nodes[a].z - nodes[b].z;
            var distSq = dx * dx + dy * dy + dz * dz;
            if (distSq < 0.24) {
                edges.push([a, b, nodes[a].isHub || nodes[b].isHub]);
            }
        }
    }

    // Subtle atmospheric stars across hero backdrop
    var bgStars = [];
    for (var s = 0; s < 48; s++) {
        bgStars.push({
            rx: Math.random(),
            ry: Math.random(),
            size: 0.7 + Math.random() * 1.4,
            speedX: (Math.random() - 0.5) * 0.00018,
            speedY: (Math.random() - 0.5) * 0.00014,
            alpha: 0.14 + Math.random() * 0.25,
            gold: (s % 4 === 0)
        });
    }

    // Animated citation signal pulses traveling along sphere arcs
    var signals = [];
    var ripples = [];
    var hubIndices = nodes.map(function(n, idx) { return n.isHub ? idx : -1; }).filter(function(idx) { return idx >= 0; });

    function spawnSignal() {
        if (hubIndices.length < 2) return;
        var i1 = hubIndices[Math.floor(Math.random() * hubIndices.length)];
        var i2 = hubIndices[Math.floor(Math.random() * hubIndices.length)];
        if (i1 === i2) i2 = (i1 + 3) % N;
        signals.push({ from: i1, to: i2, t: 0, speed: 0.012 + Math.random() * 0.008 });
    }
    for (var k = 0; k < 4; k++) spawnSignal();

    // 3D Orbital Astrolabe Rings
    var rings = [
        { tiltX: 0.55, tiltZ: -0.32, scale: 1.24, speed: 0.35, color: 'rgba(232, 201, 122, 0.34)', dotColor: '#E8C97A' },
        { tiltX: -0.48, tiltZ: 0.46, scale: 1.38, speed: -0.24, color: 'rgba(125, 211, 252, 0.24)', dotColor: '#7DD3FC' },
        { tiltX: 1.18, tiltZ: 0.15, scale: 1.15, speed: 0.45, color: 'rgba(201, 168, 76, 0.22)', dotColor: '#F5DF9E' }
    ];

    // Interactive rotation & mouse parallax state
    var rotY = 0.4;
    var rotX = 0.22;
    var velY = 0.0032;
    var velX = 0;
    var targetTiltX = 0, targetTiltY = 0;
    var activeCluster = -1;
    var mouseX = -9999, mouseY = -9999;
    var dragging = false, lastDragX = 0, lastDragY = 0;
    var time = 0;

    function resize() {
        dpr = Math.min(window.devicePixelRatio || 1, 2);
        var rect = hero.getBoundingClientRect();
        width = Math.max(rect.width, 320);
        height = Math.max(rect.height, 260);
        canvas.width = Math.floor(width * dpr);
        canvas.height = Math.floor(height * dpr);
        ctx.setTransform(dpr, 0, 0, dpr, 0, 0);

        if (stage && window.innerWidth > 768) {
            var stageRect = stage.getBoundingClientRect();
            cx = (stageRect.left - rect.left) + stageRect.width * 0.5;
            cy = (stageRect.top - rect.top) + stageRect.height * 0.5;
            globeRadius = Math.min(stageRect.width * 0.30, 126);
        } else {
            cx = width * 0.5;
            cy = height * 0.52;
            globeRadius = Math.min(width, height) * 0.34;
        }
    }

    function rotatePoint(p, rx, ry) {
        // Y rotation
        var cosY = Math.cos(ry), sinY = Math.sin(ry);
        var x1 = p.x * cosY - p.z * sinY;
        var z1 = p.z * cosY + p.x * sinY;
        // X rotation
        var cosX = Math.cos(rx), sinX = Math.sin(rx);
        var y2 = p.y * cosX - z1 * sinX;
        var z2 = z1 * cosX + p.y * sinX;
        return { x: x1, y: y2, z: z2 };
    }

    function project(pt) {
        var fov = 3.2;
        var depth = fov / (fov - pt.z);
        return {
            px: cx + pt.x * globeRadius * depth,
            py: cy + pt.y * globeRadius * depth,
            z: pt.z,
            scale: depth
        };
    }

    function drawFrame() {
        ctx.clearRect(0, 0, width, height);

        // 1. Subtle radial aura centered on 3D globe (deep navy-gold blend, zero hard border)
        var aura = ctx.createRadialGradient(cx, cy, globeRadius * 0.15, cx, cy, globeRadius * 1.95);
        aura.addColorStop(0, 'rgba(11, 79, 138, 0.34)');
        aura.addColorStop(0.55, 'rgba(201, 168, 76, 0.08)');
        aura.addColorStop(1, 'rgba(0, 16, 34, 0)');
        ctx.fillStyle = aura;
        ctx.fillRect(0, 0, width, height);

        // 2. Drifting atmospheric background stars
        for (var s = 0; s < bgStars.length; s++) {
            var st = bgStars[s];
            if (!paused) {
                st.rx = (st.rx + st.speedX + 1) % 1;
                st.ry = (st.ry + st.speedY + 1) % 1;
            }
            var sx = st.rx * width;
            var sy = st.ry * height;
            ctx.beginPath();
            ctx.arc(sx, sy, st.size, 0, Math.PI * 2);
            ctx.fillStyle = st.gold
                ? 'rgba(232, 201, 122, ' + st.alpha + ')'
                : 'rgba(186, 230, 253, ' + st.alpha + ')';
            ctx.fill();

            if (mouseX > 0) {
                var mdx = sx - mouseX, mdy = sy - mouseY;
                var mdist = Math.sqrt(mdx * mdx + mdy * mdy);
                if (mdist < 120) {
                    ctx.beginPath();
                    ctx.moveTo(sx, sy);
                    ctx.lineTo(mouseX, mouseY);
                    ctx.strokeStyle = 'rgba(232, 201, 122, ' + ((1 - mdist / 120) * 0.18) + ')';
                    ctx.lineWidth = 0.7;
                    ctx.stroke();
                }
            }
        }

        // Skip globe on very narrow mobile where stage is hidden
        if (window.innerWidth <= 768) return;

        var rx = rotX + targetTiltX;
        var ry = rotY + targetTiltY;

        // 3. Draw 3D orbital rings (back half, then front half after globe)
        var projected = new Array(N);
        for (var i = 0; i < N; i++) {
            var rpt = rotatePoint(nodes[i], rx, ry);
            projected[i] = project(rpt);
            projected[i].node = nodes[i];
        }

        // Back orbital arcs
        for (var rIdx = 0; rIdx < rings.length; rIdx++) {
            var ring = rings[rIdx];
            var steps = 72;
            var prev = null;
            for (var k = 0; k <= steps; k++) {
                var ang = (k / steps) * Math.PI * 2;
                var raw = { x: Math.cos(ang) * ring.scale, y: 0, z: Math.sin(ang) * ring.scale };
                var rp = rotatePoint(raw, ring.tiltX + targetTiltX * 0.5, ring.tiltZ + time * ring.speed * 0.25);
                var pj = project(rp);
                if (prev && (pj.z < 0 || prev.z < 0)) {
                    ctx.beginPath();
                    ctx.moveTo(prev.px, prev.py);
                    ctx.lineTo(pj.px, pj.py);
                    ctx.strokeStyle = ring.color;
                    ctx.lineWidth = 0.9;
                    ctx.stroke();
                }
                prev = pj;
            }
        }

        // 4. Geodesic mesh edges
        for (var e = 0; e < edges.length; e++) {
            var pA = projected[edges[e][0]];
            var pB = projected[edges[e][1]];
            var avgZ = (pA.z + pB.z) * 0.5;
            var vis = Math.max(0.06, Math.min(1, (avgZ + 1.1) * 0.52));
            var isGoldEdge = edges[e][2];
            var highlighted = (activeCluster >= 0 && (pA.node.cluster === activeCluster || pB.node.cluster === activeCluster));

            ctx.beginPath();
            ctx.moveTo(pA.px, pA.py);
            ctx.lineTo(pB.px, pB.py);
            if (highlighted) {
                ctx.strokeStyle = 'rgba(232, 201, 122, ' + (vis * 0.72) + ')';
                ctx.lineWidth = 1.15;
            } else if (isGoldEdge) {
                ctx.strokeStyle = 'rgba(201, 168, 76, ' + (vis * 0.34) + ')';
                ctx.lineWidth = 0.85;
            } else {
                ctx.strokeStyle = 'rgba(125, 211, 252, ' + (vis * 0.22) + ')';
                ctx.lineWidth = 0.65;
            }
            ctx.stroke();
        }

        // 5. Depth-sorted vertices
        var sorted = projected.slice().sort(function(u, v) { return u.z - v.z; });
        for (var j = 0; j < sorted.length; j++) {
            var pt = sorted[j];
            var nd = pt.node;
            var alpha = Math.max(0.14, Math.min(1, (pt.z + 1.05) * 0.56));
            var isFocused = (activeCluster >= 0 && nd.cluster === activeCluster);
            var baseSize = nd.isHub ? 2.8 : 1.45;
            if (isFocused) baseSize *= 1.35;
            var rad = baseSize * pt.scale;

            if (nd.isHub || isFocused) {
                var glowAlpha = alpha * (0.35 + 0.2 * Math.sin(time * 2.4 + nd.pulse));
                ctx.beginPath();
                ctx.arc(pt.px, pt.py, rad * 2.8, 0, Math.PI * 2);
                ctx.fillStyle = 'rgba(232, 201, 122, ' + glowAlpha + ')';
                ctx.fill();
            }

            ctx.beginPath();
            ctx.arc(pt.px, pt.py, rad, 0, Math.PI * 2);
            ctx.fillStyle = (nd.isHub || isFocused)
                ? 'rgba(245, 223, 158, ' + alpha + ')'
                : 'rgba(186, 230, 253, ' + (alpha * 0.85) + ')';
            ctx.fill();
        }

        // 6. Citation signal pulses sweeping across great-circle-like arcs
        for (var sg = signals.length - 1; sg >= 0; sg--) {
            var sig = signals[sg];
            if (!paused) sig.t += sig.speed;
            if (sig.t >= 1) {
                var dest = projected[sig.to];
                if (dest.z > -0.2) {
                    ripples.push({ x: dest.px, y: dest.py, r: 3, alpha: 0.85 });
                }
                signals.splice(sg, 1);
                spawnSignal();
                continue;
            }
            var n1 = nodes[sig.from], n2 = nodes[sig.to];
            // Spherical slerp-like midpoint with subtle lift
            var mx = n1.x + (n2.x - n1.x) * sig.t;
            var my = n1.y + (n2.y - n1.y) * sig.t;
            var mz = n1.z + (n2.z - n1.z) * sig.t;
            var mlen = Math.sqrt(mx * mx + my * my + mz * mz) || 1;
            var lift = 1 + 0.14 * Math.sin(sig.t * Math.PI);
            var sp = project(rotatePoint({ x: (mx / mlen) * lift, y: (my / mlen) * lift, z: (mz / mlen) * lift }, rx, ry));

            if (sp.z > -0.35) {
                var tailT = Math.max(0, sig.t - 0.14);
                var tx = n1.x + (n2.x - n1.x) * tailT;
                var ty = n1.y + (n2.y - n1.y) * tailT;
                var tz = n1.z + (n2.z - n1.z) * tailT;
                var tlen = Math.sqrt(tx * tx + ty * ty + tz * tz) || 1;
                var tLift = 1 + 0.14 * Math.sin(tailT * Math.PI);
                var tp = project(rotatePoint({ x: (tx / tlen) * tLift, y: (ty / tlen) * tLift, z: (tz / tlen) * tLift }, rx, ry));

                var grad = ctx.createLinearGradient(tp.px, tp.py, sp.px, sp.py);
                grad.addColorStop(0, 'rgba(232, 201, 122, 0)');
                grad.addColorStop(1, 'rgba(255, 243, 196, 0.95)');
                ctx.beginPath();
                ctx.moveTo(tp.px, tp.py);
                ctx.lineTo(sp.px, sp.py);
                ctx.strokeStyle = grad;
                ctx.lineWidth = 2.0;
                ctx.stroke();

                ctx.beginPath();
                ctx.arc(sp.px, sp.py, 2.8 * sp.scale, 0, Math.PI * 2);
                ctx.fillStyle = '#FFF7D6';
                ctx.fill();
            }
        }

        // Arrival ripples
        for (var rpIdx = ripples.length - 1; rpIdx >= 0; rpIdx--) {
            var rip = ripples[rpIdx];
            if (!paused) {
                rip.r += 0.45;
                rip.alpha -= 0.025;
            }
            if (rip.alpha <= 0) {
                ripples.splice(rpIdx, 1);
                continue;
            }
            ctx.beginPath();
            ctx.arc(rip.x, rip.y, rip.r, 0, Math.PI * 2);
            ctx.strokeStyle = 'rgba(232, 201, 122, ' + rip.alpha + ')';
            ctx.lineWidth = 1.1;
            ctx.stroke();
        }

        // 7. Front orbital rings + orbiting satellite beacons
        for (var r2 = 0; r2 < rings.length; r2++) {
            var ring2 = rings[r2];
            var steps2 = 72;
            var prev2 = null;
            for (var k2 = 0; k2 <= steps2; k2++) {
                var ang2 = (k2 / steps2) * Math.PI * 2;
                var raw2 = { x: Math.cos(ang2) * ring2.scale, y: 0, z: Math.sin(ang2) * ring2.scale };
                var rp2 = rotatePoint(raw2, ring2.tiltX + targetTiltX * 0.5, ring2.tiltZ + time * ring2.speed * 0.25);
                var pj2 = project(rp2);
                if (prev2 && pj2.z >= 0 && prev2.z >= 0) {
                    ctx.beginPath();
                    ctx.moveTo(prev2.px, prev2.py);
                    ctx.lineTo(pj2.px, pj2.py);
                    ctx.strokeStyle = ring2.color;
                    ctx.lineWidth = 1.1;
                    ctx.stroke();
                }
                prev2 = pj2;
            }

            // Orbiting beacon dot on each ring
            var satAng = time * ring2.speed + r2 * 2.1;
            var satRaw = { x: Math.cos(satAng) * ring2.scale, y: 0, z: Math.sin(satAng) * ring2.scale };
            var satProj = project(rotatePoint(satRaw, ring2.tiltX + targetTiltX * 0.5, ring2.tiltZ + time * ring2.speed * 0.25));
            ctx.beginPath();
            ctx.arc(satProj.px, satProj.py, 5.5, 0, Math.PI * 2);
            ctx.fillStyle = 'rgba(232, 201, 122, 0.22)';
            ctx.fill();
            ctx.beginPath();
            ctx.arc(satProj.px, satProj.py, 2.5, 0, Math.PI * 2);
            ctx.fillStyle = ring2.dotColor;
            ctx.fill();
        }
    }

    function tick() {
        if (!paused) {
            time += 0.016;
            if (!dragging) {
                rotY += velY;
                rotX += velX;
                velY += (0.0032 - velY) * 0.04;
                velX *= 0.94;
            }
        }
        drawFrame();
        if (!paused) {
            rafId = window.requestAnimationFrame(tick);
        }
    }

    // Mouse / drag / cluster interactions
    hero.addEventListener('pointermove', function(e) {
        var rect = hero.getBoundingClientRect();
        mouseX = e.clientX - rect.left;
        mouseY = e.clientY - rect.top;
        var normX = (mouseX / width) - 0.5;
        var normY = (mouseY / height) - 0.5;
        targetTiltY += (normX * 0.35 - targetTiltY) * 0.12;
        targetTiltX += (normY * 0.25 - targetTiltX) * 0.12;

        if (dragging) {
            var dx = e.clientX - lastDragX;
            var dy = e.clientY - lastDragY;
            rotY += dx * 0.0065;
            rotX += dy * 0.0045;
            velY = dx * 0.0035;
            velX = dy * 0.0025;
            lastDragX = e.clientX;
            lastDragY = e.clientY;
            if (paused) drawFrame();
        }
    });

    hero.addEventListener('pointerdown', function(e) {
        if (e.target.closest('form, a, button, input')) return;
        dragging = true;
        lastDragX = e.clientX;
        lastDragY = e.clientY;
    });

    window.addEventListener('pointerup', function() {
        dragging = false;
    });

    hero.addEventListener('pointerleave', function() {
        mouseX = -9999;
        mouseY = -9999;
        targetTiltX = 0;
        targetTiltY = 0;
    });

    var chips = document.querySelectorAll('.veridica-orbit-chip');
    chips.forEach(function(chip) {
        chip.addEventListener('mouseenter', function() {
            activeCluster = parseInt(chip.getAttribute('data-cluster'), 10);
            if (paused) drawFrame();
        });
        chip.addEventListener('mouseleave', function() {
            activeCluster = -1;
            if (paused) drawFrame();
        });
    });

    if (toggleBtn) {
        function syncToggleUI() {
            var pauseIcon = toggleBtn.querySelector('.v-icon-pause');
            var playIcon = toggleBtn.querySelector('.v-icon-play');
            var lbl = toggleBtn.querySelector('.v-motion-label');
            if (paused) {
                hero.classList.add('is-paused');
                if (pauseIcon) pauseIcon.style.display = 'none';
                if (playIcon) playIcon.style.display = 'inline-block';
                if (lbl) lbl.textContent = 'Play';
                toggleBtn.setAttribute('aria-label', 'Play background animation');
                toggleBtn.setAttribute('title', 'Play background animation');
            } else {
                hero.classList.remove('is-paused');
                if (pauseIcon) pauseIcon.style.display = 'inline-block';
                if (playIcon) playIcon.style.display = 'none';
                if (lbl) lbl.textContent = 'Pause';
                toggleBtn.setAttribute('aria-label', 'Pause background animation');
                toggleBtn.setAttribute('title', 'Pause background animation');
            }
        }
        syncToggleUI();
        toggleBtn.addEventListener('click', function() {
            paused = !paused;
            syncToggleUI();
            if (!paused) {
                if (rafId) window.cancelAnimationFrame(rafId);
                rafId = window.requestAnimationFrame(tick);
            } else {
                if (rafId) window.cancelAnimationFrame(rafId);
                drawFrame();
            }
        });
    }

    window.addEventListener('resize', function() {
        resize();
        drawFrame();
    });

    resize();
    if (paused) {
        drawFrame();
    } else {
        rafId = window.requestAnimationFrame(tick);
    }
})();
{/literal}
</script>

{include file="frontend/components/footer.tpl"}
