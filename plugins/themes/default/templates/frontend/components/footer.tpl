{**
 * plugins/themes/default/templates/frontend/components/footer.tpl
 *
 * Unified Veridica Journals Multi-Column Footer
 * Rendered across the homepage and every inner page for consistent navigation.
 *}

			</div><!-- .pkp_structure_main -->
		</div><!-- .pkp_structure_content -->

		<footer class="veridica-site-footer pkp_structure_footer_wrapper" role="contentinfo">
			<a id="pkp_content_footer"></a>

			<div class="veridica-footer-top">
				<div class="veridica-footer-col">
					<h4 class="veridica-footer-heading">About</h4>
					<ul class="veridica-footer-links">
						<li><a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about"}">About Veridica Journals</a></li>
						<li><a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about"}#open-access">Diamond Open Access Policy</a></li>
						<li><a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about"}#peer-review">Peer Review &amp; Editorial Integrity</a></li>
						<li><a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about"}#journal-metadata">Indexing, ISSN &amp; Preservation</a></li>
						<li><a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="current"}">Current Published Issue</a></li>
						<li><a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive"}">Complete Issue Archive</a></li>
						<li><a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="oai"}?verb=Identify" target="_blank" rel="noopener">OAI-PMH Metadata Repository</a></li>
					</ul>
				</div>

				<div class="veridica-footer-col">
					<h4 class="veridica-footer-heading">Information for</h4>
					<ul class="veridica-footer-links">
						<li><a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="submissions"}">Authors &amp; Submission Guide</a></li>
						<li><a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="submissions"}#templates">LaTeX &amp; Word Templates</a></li>
						<li><a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="editorialMasthead"}">Editors &amp; Editorial Masthead</a></li>
						<li><a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about"}#peer-review">Peer Reviewers &amp; Ethics</a></li>
						<li><a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about"}#journal-metadata">Librarians &amp; Institutions</a></li>
						<li><a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="search"}">Researchers &amp; Article Search</a></li>
						<li><a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="contact"}">Contact Editorial Office</a></li>
					</ul>
				</div>

				<div class="veridica-footer-col veridica-footer-col-social">
					<h4 class="veridica-footer-heading">Journal Infrastructure</h4>
					<p class="veridica-footer-blurb">
						Peer-reviewed Diamond Open Access publishing with zero APCs, permanent Crossref DOIs, and CC BY 4.0 licensing.
					</p>
					{if $currentJournal && ($currentJournal->getData('onlineIssn') || $currentJournal->getData('printIssn'))}
						<div class="veridica-footer-issn-row">
							{if $currentJournal->getData('onlineIssn')}
								<span class="veridica-footer-issn">e-ISSN {$currentJournal->getData('onlineIssn')|escape}</span>
							{/if}
							{if $currentJournal->getData('printIssn')}
								<span class="veridica-footer-issn">p-ISSN {$currentJournal->getData('printIssn')|escape}</span>
							{/if}
						</div>
					{/if}
					<div class="veridica-social-row">
						<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="submissions"}" class="veridica-social-btn" aria-label="Submit Manuscript" title="Submit Manuscript">
							<svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"></path><polyline points="17 8 12 3 7 8"></polyline><line x1="12" y1="3" x2="12" y2="15"></line></svg>
						</a>
						<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="search"}" class="veridica-social-btn" aria-label="Search Archive" title="Search Archive">
							<svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="8"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line></svg>
						</a>
						<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="contact"}" class="veridica-social-btn" aria-label="Contact Editorial Office" title="Contact Editorial Office">
							<svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path><polyline points="22,6 12,13 2,6"></polyline></svg>
						</a>
						<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="oai"}?verb=Identify" target="_blank" rel="noopener" class="veridica-social-btn" aria-label="OAI-PMH Feed" title="OAI-PMH Metadata">
							<svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 11a9 9 0 0 1 9 9"></path><path d="M4 4a16 16 0 0 1 16 16"></path><circle cx="5" cy="19" r="1"></circle></svg>
						</a>
					</div>
				</div>
			</div>

			<div class="veridica-footer-bottom">
				<div class="veridica-footer-bottom-links">
					<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about"}">About Veridica</a>
					<span>&bull;</span>
					<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="contact"}">Contact us</a>
					<span>&bull;</span>
					<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="privacy"}">Privacy Policy</a>
					<span>&bull;</span>
					<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="privacy"}#data-protection">Data Governance</a>
					<span>&bull;</span>
					<a href="https://creativecommons.org/licenses/by/4.0/" target="_blank" rel="noopener">CC BY 4.0 Open Access</a>
				</div>
				<div class="veridica-footer-copyright">
					Copyright &copy; {$smarty.now|date_format:"%Y"} by Veridica Publishing Group. All rights reserved.
				</div>
			</div>

			<button type="button" class="veridica-back-to-top" id="veridicaBackToTop" aria-label="Back to top">
				<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="18 15 12 9 6 15"></polyline></svg>
			</button>
		</footer>

	</div><!-- .pkp_structure_page -->

	<script>
	{literal}
	(function() {
		document.addEventListener('DOMContentLoaded', function() {
			var topBtn = document.getElementById('veridicaBackToTop');
			if (topBtn) {
				topBtn.addEventListener('click', function() {
					window.scrollTo({ top: 0, behavior: 'smooth' });
				});
			}

			var mobileToggle = document.getElementById('veridicaMobileNavToggle');
			var mainNav = document.getElementById('veridicaMainNav');
			if (mobileToggle && mainNav) {
				mobileToggle.addEventListener('click', function() {
					var isOpen = mainNav.classList.toggle('is-mobile-open');
					mobileToggle.setAttribute('aria-expanded', isOpen ? 'true' : 'false');
				});
			}

			var dropdowns = document.querySelectorAll('.veridica-nav-dropdown');
			dropdowns.forEach(function(dd) {
				var btn = dd.querySelector('.veridica-dropdown-toggle');
				if (!btn) return;
				btn.addEventListener('click', function(e) {
					e.preventDefault();
					e.stopPropagation();
					var wasOpen = dd.classList.contains('is-open');
					dropdowns.forEach(function(other) {
						other.classList.remove('is-open');
						var ob = other.querySelector('.veridica-dropdown-toggle');
						if (ob) ob.setAttribute('aria-expanded', 'false');
					});
					if (!wasOpen) {
						dd.classList.add('is-open');
						btn.setAttribute('aria-expanded', 'true');
					}
				});
			});

			document.addEventListener('click', function() {
				dropdowns.forEach(function(dd) {
					dd.classList.remove('is-open');
					var btn = dd.querySelector('.veridica-dropdown-toggle');
					if (btn) btn.setAttribute('aria-expanded', 'false');
				});
			});

			document.addEventListener('keydown', function(e) {
				if (e.key === 'Escape') {
					dropdowns.forEach(function(dd) {
						dd.classList.remove('is-open');
						var btn = dd.querySelector('.veridica-dropdown-toggle');
						if (btn) btn.setAttribute('aria-expanded', 'false');
					});
				}
			});
		});
	})();
	{/literal}
	</script>

	{load_script context="frontend"}
	{call_hook name="Templates::Common::Footer::PageFooter"}
</body>
</html>
