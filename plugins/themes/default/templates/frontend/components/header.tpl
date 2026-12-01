{**
 * plugins/themes/default/templates/frontend/components/header.tpl
 *
 * Unified Veridica Journals Frontend Header & Main Navigation Shell
 * Used across the homepage and every inner page so navigation, typography,
 * and visual structure stay 100% consistent site-wide.
 *}
{strip}
	{assign var="showingLogo" value=true}
	{if !$displayPageHeaderLogo}
		{assign var="showingLogo" value=false}
	{/if}
{/strip}
<!DOCTYPE html>
<html lang="{$currentLocale|replace:"_":"-"}" xml:lang="{$currentLocale|replace:"_":"-"}">
{if !$pageTitleTranslated}{capture assign="pageTitleTranslated"}{translate key=$pageTitle}{/capture}{/if}
{include file="frontend/components/headerHead.tpl"}
<body class="pkp_page_{$requestedPage|escape|default:"index"} pkp_op_{$requestedOp|escape|default:"index"}{if $showingLogo} has_site_logo{/if}" dir="{$currentLocaleLangDir|escape|default:"ltr"}">

	<link rel="preconnect" href="https://fonts.googleapis.com">
	<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
	<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&family=Lora:ital,wght@0,500;0,600;0,700;1,400&display=swap" rel="stylesheet">

	<div class="pkp_structure_page" id="top">

		{include file="frontend/components/skipLinks.tpl"}

		{* ================================================================= *}
		{* UNIFIED VERIDICA TOP HEADER & MAIN NAVIGATION BAR                 *}
		{* ================================================================= *}
		<header class="veridica-top-header" id="headerNavigationContainer" role="banner">
			<div class="veridica-header-container">
				<div class="veridica-brand-col">
					<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="index"}" class="veridica-logo-link" aria-label="Veridica Journals Home">
						<span class="veridica-logo-main">VERIDICA</span>
						<span class="veridica-logo-sub">JOURNALS</span>
						<span class="veridica-logo-badge">PEER-REVIEWED OPEN ACCESS</span>
					</a>
				</div>

				<div class="veridica-header-right">
					<div class="veridica-inst-access">
						<span class="veridica-inst-dot"></span>
						<span class="veridica-inst-label">FREE ONLINE ACCESS</span>
						<span class="veridica-inst-divider">|</span>
						<span class="veridica-inst-name">OPEN ACCESS NETWORK</span>
					</div>

					<div class="veridica-header-actions">
						{if $isUserLoggedIn}
							<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="submissions"}" class="veridica-header-user-btn">
								<svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="3" width="7" height="7"></rect><rect x="14" y="3" width="7" height="7"></rect><rect x="14" y="14" width="7" height="7"></rect><rect x="3" y="14" width="7" height="7"></rect></svg>
								<span>Dashboard</span>
							</a>
							<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="user" op="profile"}" class="veridica-header-user-btn">
								<svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path><circle cx="12" cy="7" r="4"></circle></svg>
								<span>{$loggedInUsername|default:"Profile"|escape}</span>
							</a>
							<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="login" op="signOut"}" class="veridica-header-btn-secondary">
								<span>Sign Out</span>
							</a>
						{else}
							<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="login"}" class="veridica-header-user-btn">
								<svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path><circle cx="12" cy="7" r="4"></circle></svg>
								<span>Access / Sign In</span>
							</a>
							<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="user" op="register"}" class="veridica-header-btn-secondary">
								<span>Register</span>
							</a>
						{/if}
						<button type="button" class="veridica-mobile-nav-toggle" id="veridicaMobileNavToggle" aria-expanded="false" aria-controls="veridicaMainNav" aria-label="Toggle navigation menu">
							<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><line x1="3" y1="6" x2="21" y2="6"></line><line x1="3" y1="12" x2="21" y2="12"></line><line x1="3" y1="18" x2="21" y2="18"></line></svg>
						</button>
					</div>
				</div>
			</div>

			{* MAIN NAVIGATION BAR *}
			<nav class="veridica-main-nav" id="veridicaMainNav" aria-label="Main Navigation">
				<div class="veridica-nav-container">
					<div class="veridica-nav-items">
						<div class="veridica-nav-dropdown">
							<button type="button" class="veridica-nav-link veridica-dropdown-toggle" aria-expanded="false" aria-haspopup="true">
								<span>Browse by discipline</span>
								<svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="6 9 12 15 18 9"></polyline></svg>
							</button>
							<div class="veridica-dropdown-menu" role="menu">
								<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="search" op="search"}?query=Autonomous" role="menuitem">Artificial Intelligence &amp; Autonomous Agents</a>
								<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="search" op="search"}?query=Genomic" role="menuitem">Biomedical Informatics &amp; Genomics</a>
								<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="search" op="search"}?query=Quantum" role="menuitem">Quantum Systems &amp; Post-Quantum Security</a>
								<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="search" op="search"}?query=Multi-Agent" role="menuitem">Foundation Models &amp; Multi-Agent Computing</a>
								<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive"}" role="menuitem">All Published Issues</a>
							</div>
						</div>

						<div class="veridica-nav-dropdown">
							<button type="button" class="veridica-nav-link veridica-dropdown-toggle" aria-expanded="false" aria-haspopup="true">
								<span>Information for</span>
								<svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="6 9 12 15 18 9"></polyline></svg>
							</button>
							<div class="veridica-dropdown-menu" role="menu">
								<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="submissions"}" role="menuitem">Authors &amp; Submissions</a>
								<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="editorialMasthead"}" role="menuitem">Editors &amp; Editorial Board</a>
								<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about"}#peer-review" role="menuitem">Peer Reviewers &amp; Ethics</a>
								<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about"}#journal-metadata" role="menuitem">Librarians &amp; Institutions</a>
								<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="contact"}" role="menuitem">Contact Editorial Office</a>
							</div>
						</div>

						<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="current"}" class="veridica-nav-link{if $requestedPage == 'issue' && $requestedOp == 'current'} is-active{/if}">Current Issue</a>
						<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive"}" class="veridica-nav-link{if $requestedPage == 'issue' && $requestedOp == 'archive'} is-active{/if}">Archives</a>
						<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about"}#open-access" class="veridica-nav-link">Open Access</a>
						<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="submissions"}" class="veridica-nav-link{if $requestedPage == 'about' && $requestedOp == 'submissions'} is-active{/if}">Submit Manuscript</a>
						<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about"}" class="veridica-nav-link{if $requestedPage == 'about' && ($requestedOp == 'index' || !$requestedOp)} is-active{/if}">About</a>
						<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="search"}" class="veridica-nav-link{if $requestedPage == 'search'} is-active{/if}">Search</a>
					</div>
				</div>
			</nav>
		</header>

		<div class="pkp_structure_content">
			<div class="pkp_structure_main" role="main">
				<a id="pkp_content_main"></a>
