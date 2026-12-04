import 'blog_data.dart';

const List<BlogPost> blogPostsPart2 = [
  BlogPost(
    id: 'devops-weekly-releases-without-stress',
    title: 'Taking the Stress Out of Release Day',
    category: 'Skills & Growth',
    tags: ['DevOps & CI/CD', 'Azure & Cloud', 'Fintech', 'Performance'],
    publishedDate: '28th November 2026',
    readTime: '7 min read',
    blurb:
        'Automating weekly Azure DevOps pipelines and pulling heavy financial reporting out into serverless jobs proved that shipping more often is actually safer than shipping rarely.',
    imageAsset: 'assets/images/blog/cicd_pipelines.jpg',
    imageAlt:
        'Automated software pipeline passing through verification gates into cloud nodes. Image was generated using AI.',
    sections: [
      BlogSection(
        paragraphs: [
          'Anyone who has ever deployed software by remoting into a production server and dragging build folders across by hand knows that hollow feeling in your stomach while the application pool recycles. One forgotten config key or mismatched DLL can take down a live system, which tempts teams into batching changes up for weeks out of fear, accidentally making the eventual release ten times riskier.',
          'When managing weekly deployments across Australian Money Market’s core CRM and its Strata investment platform (which maintained 99.9% uptime for body corporate managers), removing human guesswork from release day was essential. Using Azure DevOps, Azure Repos, and multi-stage Azure Pipelines, we standardised every build so the exact same artefact moved cleanly through development, staging sign-off, and production with predictable rollback gates.',
        ],
      ),
      BlogSection(
        heading: 'Why Smaller, Automated Releases Fail Less Often',
        paragraphs: [
          'For years, traditional IT management assumed you had to choose between moving fast and staying stable. Nicole Forsgren, Jez Humble, and Gene Kim (2018) overturned that myth in Accelerate, analysing thousands of engineering teams through the DORA research programme. Their data showed that elite teams deploying frequently in small, automated batches had *both* dramatically lower change-failure rates and faster mean time to recovery, plus measurably lower deployment pain and developer burnout.',
          'Seeing that play out week after week in financial software made complete sense. When a weekly release only contains five well-scoped pull requests instead of fifty, staging verification is sharper, code reviews are honest, and if an edge case ever slips through, pinpointing the cause takes minutes instead of an all-hands war room.',
        ],
      ),
      BlogSection(
        heading: 'Keeping Heavy Batch Work Away From Live Users',
        paragraphs: [
          'Operational calm also meant respecting runtime boundaries. Financial platforms generate heavy scheduled statements, institutional data feeds, and audit-logged client emails. Running those batch jobs inside the main web application risks starving live customer requests of CPU and database connections right at peak banking hours.',
          'By pulling scheduled reporting out into standalone C#/.NET 7 Azure Functions and orchestrating encrypted institutional SFTP transfers and statement emails through Azure Logic Apps, the client portals stayed snappy regardless of report volume. Good DevOps is rarely glamorous, yet giving a business reliable weekly delivery without drama is one of the highest-leverage contributions an engineer can make.',
        ],
      ),
    ],
    infographicTitle: 'Two Habits That Kept Weekly Fintech Delivery Calm',
    infographicItems: [
      BlogInfographicItem(
        label: 'Build Once, Promote Safely',
        detail:
            'Identical artefacts promoted through Dev -> Staging approval -> Production with tested rollback paths.',
      ),
      BlogInfographicItem(
        label: 'Isolate Heavy Workloads',
        detail:
            'Offload scheduled SQL reporting, encrypted SFTP, and statement emails to Azure Functions & Logic Apps.',
      ),
      BlogInfographicItem(
        label: 'Keep Batch Sizes Small',
        detail:
            'Steady weekly cadences shrink blast radius and eliminate end-of-month deployment anxiety.',
      ),
    ],
    relatedLinks: [
      BlogLink(
        label: 'AMM Strata Platform',
        url: 'https://strata.moneymarket.com.au/',
      ),
    ],
    references: [
      'Forsgren, N., Humble, J., & Kim, G. (2018). Accelerate: The science of lean software and DevOps. IT Revolution Press.',
    ],
  ),
  BlogPost(
    id: 'cross-platform-flutter-loyalty-app',
    title: 'One Flutter Codebase, Three Very Different Targets',
    category: 'Project Case Studies',
    tags: ['Flutter & Mobile', 'Performance', 'Architecture'],
    publishedDate: '27th November 2026',
    readTime: '7 min read',
    blurb:
        'Shipping a geolocation loyalty and token-trading app across iOS, Android, and web taught me where cross-platform code shines—and where platform physics push back.',
    imageAsset: 'assets/images/blog/flutter_geolocation.jpg',
    imageAlt:
        'Minimalist mobile device hovering above an illuminated geolocation map grid. Image was generated using AI.',
    sections: [
      BlogSection(
        paragraphs: [
          'In early 2021, I took on the sole Flutter Developer role at Cameron Capital Group to build a loyalty and rewards platform from the ground up. The brief was ambitious for a lean team: members needed to walk around real-world retail precincts, spot nearby digital reward tokens on an interactive Google Map, collect and redeem perks in store, chat with friends in real time, and trade or gift tokens peer-to-peer, all running across iOS, Android, and web.',
          'Choosing Flutter and Dart alongside Google Firebase let us ship cohesive custom animations and shared business logic across all three platforms in a fraction of the time separate Swift, Kotlin, and React teams would have needed. Still, anyone who treats cross-platform development as "write once and forget the underlying device" runs into trouble quickly.',
        ],
      ),
      BlogSection(
        heading: 'Battery Budgets and Firestore Race Conditions',
        paragraphs: [
          'Our first real-world test hurdle was location polling. On a desktop simulator plugged into mains power, querying high-accuracy GPS every couple of seconds feels effortless. On an actual phone in someone’s pocket walking down Queen Street Mall, aggressive GPS wake-ups plus unthrottled Cloud Firestore reads chew through both mobile battery and cloud read quotas. Tuning movement distance filters, bounding geohash proximity queries, and caching map markers kept discovery responsive while staying gentle on hardware.',
          'The second challenge sat in the database layer. NoSQL document stores like Firestore are brilliant for real-time chat listeners and reactive UI streams, yet peer-to-peer asset trading demands strict transactional guarantees. If User A gifts a reward token to User B over flaky mobile reception on a train, you cannot allow a partial client write to either duplicate the token or make it vanish into thin air. Structuring ownership rules carefully and handling transfers atomically ensured balances stayed trustworthy.',
        ],
      ),
      BlogSection(
        heading: 'What Cross-Platform Actually Buys You',
        paragraphs: [
          'Looking back on those nine months, the biggest win from a shared Flutter codebase was not avoiding platform knowledge, it was spending our engineering budget on real product polish instead of duplicating form validation three times over.',
          'Cross-platform frameworks are force multipliers for small Australian product teams, provided the developer behind them still respects mobile OS lifecycle quirks, network drop-outs, and strict backend data integrity.',
        ],
      ),
    ],
    infographicTitle: 'Balancing UX Polish With Backend Integrity on Mobile',
    infographicItems: [
      BlogInfographicItem(
        label: 'Shared UI & Animations',
        detail:
            'Single Dart widget tree delivering consistent feel across iOS, Android, and web browsers.',
      ),
      BlogInfographicItem(
        label: 'Battery-Aware Geolocation',
        detail:
            'Distance-filtered GPS listeners paired with bounded Firestore proximity queries.',
      ),
      BlogInfographicItem(
        label: 'Safe Peer Token Transfers',
        detail:
            'Atomic balance updates and Firebase Auth rules preventing duplicate or lost reward tokens.',
      ),
    ],
  ),
  BlogPost(
    id: 'untangling-legacy-databases-and-rosters',
    title: 'Milliseconds Cost People Hours',
    category: 'Project Case Studies',
    tags: ['Performance', '.NET & SQL', 'Debugging', 'Web Standards'],
    publishedDate: '25th November 2026',
    readTime: '8 min read',
    blurb:
        'Tuning slow clinical databases and rendering thousands of workforce shifts without browser lag taught me that software speed is really about respecting people’s working day.',
    imageAsset: 'assets/images/blog/performance_grids.jpg',
    imageAlt:
        'High-speed synchronised data grid lines flowing cleanly between dual database cylinders. Image was generated using AI.',
    sections: [
      BlogSection(
        paragraphs: [
          'In developer post-mortems, latency often gets reduced to cold percentile charts, p95 response times, DOM paint metrics, or SQL query durations. What made performance tuning personal for me was seeing who sits on the other side of a slow spinner: a neurosurgical clinic coordinator trying to confirm patient lists while a phone rings, or a payroll officer checking two thousand employee shifts before pay run cut-off.',
          'Usability pioneer Jakob Nielsen (1993) established three human perception thresholds that have held true for over thirty years because they are wired into human attention, not hardware speeds: 0.1 seconds feels instantaneous, 1.0 second keeps a user’s train of thought intact, and anything approaching 10 seconds breaks concentration completely and pushes people to context-switch.',
        ],
      ),
      BlogSection(
        heading: 'Two Very Different Bottlenecks, One Underlying Lesson',
        paragraphs: [
          'At Brizbrain & Spine, the bottleneck lived deep in the backend data tier: PHP/Symfony pages were stalling because Doctrine ORM queries reached synchronously across two separate MSSQL instances before rendering the view. Breaking that synchronous chain with targeted caching and asynchronous loading pulled everyday appointment workflows back inside that one-second human flow window.',
          'On The Access Group’s Definitiv workforce platform, the challenge flipped to the browser and workflow layer. Enterprise roster managers needed to scroll, filter, and inline-edit thousands of shifts at once connected to .NET 7 endpoints. Naive DOM rendering chokes immediately at that scale. Pairing SvelteJS’s lightweight reactivity with AG Grid row/column virtualisation kept scrolling crisp at 60fps even under heavy validation rules. Alongside that work, replacing paper-heavy tax, superannuation, and bank forms with guided digital onboarding cut manual HR data entry time by roughly 40%.',
        ],
      ),
      BlogSection(
        heading: 'Performance Is Empathy Written in Code',
        paragraphs: [
          'Shaving three seconds off an internal enterprise screen rarely wins design awards, because outsiders never see internal admin tools. Yet if fifty staff members hit that screen forty times a day, three seconds of lag quietly steals more than four hundred hours of human focus every year, and breeds quiet resentment toward the software.',
          'Whether the fix sits in a SQL execution plan, an async API boundary, or virtualised frontend state, making everyday work tools fast and frictionless is one of the most tangible ways an engineer improves people’s working lives.',
        ],
      ),
    ],
    infographicTitle: 'Human Response Thresholds & Engineering Fixes',
    infographicItems: [
      BlogInfographicItem(
        label: '< 100ms (Instant Feel)',
        detail:
            'Achieved on Definitiv’s multi-thousand-shift roster via SvelteJS + AG Grid DOM virtualisation.',
      ),
      BlogInfographicItem(
        label: '< 1.0s (Unbroken Flow)',
        detail:
            'Restored on Brizbrain & Spine’s clinic portal by eliminating synchronous cross-MSSQL blocking.',
      ),
      BlogInfographicItem(
        label: 'Workflow Elimination (~40% Saved)',
        detail:
            'Guided .NET/Svelte employee onboarding validating tax & super details before hitting payroll SQL.',
      ),
    ],
    relatedLinks: [
      BlogLink(
        label: 'Brizbrain & Spine',
        url: 'https://www.brizbrain.com.au/',
      ),
      BlogLink(
        label: 'Definitiv Workforce Platform',
        url: 'https://www.theaccessgroup.com/en-au/products/definitiv/',
      ),
    ],
    references: [
      'Nielsen, J. (1993). Usability engineering. Morgan Kaufmann.',
    ],
  ),
  BlogPost(
    id: 'rebuilding-12-year-wordpress-theme',
    title: 'When Vanilla Code Beats a Modern Framework',
    category: 'Skills & Growth',
    tags: ['Web Standards', 'Performance', 'Architecture'],
    publishedDate: '1st December 2026',
    readTime: '7 min read',
    blurb:
        'Replacing a bloated 12-year-old commercial theme at Fork Force Australia with lean PHP, CSS, and vanilla JavaScript reminded me not to bring a bulldozer to every job.',
    imageAsset: 'assets/images/blog/web_vitals_rebuild.jpg',
    imageAlt:
        'Wireframe browser windows shedding heavy blocks into sleek aerodynamic performance lines. Image was generated using AI.',
    sections: [
      BlogSection(
        paragraphs: [
          'Our industry has a quiet habit of "resume-driven development" choosing heavy, fashionable architectures for straightforward problems because developers want a trendy framework on their LinkedIn profile. When I stepped in as lead web developer at Fork Force Australia in 2024 to overhaul their primary website, their existing digital storefront was running on a 12-year-old custom WordPress Genesis theme weighed down by overlapping scripts, legacy CSS, and sluggish mobile load times.',
          'I spend plenty of my life inside Angular, React, Next.js, and Flutter, so pitching a shiny full-scale SPA rewrite would have been easy. Looking honestly at how industrial equipment buyers actually use the site, though landing from Google search on a 4G phone in a warehouse yard to check forklift specs and submit an enquiry, shipping megabytes of client-side hydration made zero commercial sense.',
        ],
      ),
      BlogSection(
        heading: 'The Commercial Maths Behind Page Weight',
        paragraphs: [
          'A joint study by Deloitte Digital and Google (2020), Milliseconds Make Millions, analysed 30 million user sessions across commercial and lead-generation brands and found that improving mobile load speed by just 0.1 seconds (100 milliseconds) reduced bounce rates on information pages by 8.3% and lifted progression to lead-submission forms by 21.6%.',
          'To capture those gains cleanly, I rebuilt Fork Force’s custom WordPress theme from the ground up using semantic HTML5, lean modern CSS, clean PHP templates, and pure vanilla JavaScript, and zero unnecessary frontend libraries. Core Web Vitals jumped immediately because the browser had almost nothing redundant to parse. Behind the scenes, we still modernised operations thoroughly: syncing internal FileMaker Pro stock records automatically via REST APIs and routing sales enquiries reliably through Zapier and PowerShell automation on WP Engine.',
        ],
      ),
      BlogSection(
        heading: 'Save Heavy Tooling for Where It Earns Its Keep',
        paragraphs: [
          'Choosing vanilla web fundamentals on the flagship site did not mean rejecting modern Jamstack tools everywhere. Right alongside that rebuild, Fork Force’s marketing team needed rapid, independent campaign microsites, and for *that* workflow, Next.js, React, TailwindCSS, and GraphQL backed by Contentful and Prismic on Vercel and Netlify were the ideal fit.',
          'Knowing how to wield React, Angular, and .NET is table stakes for a full-stack developer. Knowing when *not* to reach for them—and letting crisp browser fundamentals do the heavy lifting—is where real engineering judgement shows up.',
        ],
      ),
    ],
    infographicTitle: 'Matching Web Architecture to Actual Business Need',
    infographicItems: [
      BlogInfographicItem(
        label: 'SEO & Lead-Gen Catalogue',
        detail:
            'Dependency-free PHP, semantic HTML, modern CSS, and vanilla JS for instant mobile paint.',
      ),
      BlogInfographicItem(
        label: 'Autonomous Marketing Campaigns',
        detail:
            'Next.js / React + Contentful & Prismic GraphQL deployed via Vercel for rapid content iteration.',
      ),
      BlogInfographicItem(
        label: 'Back-Office Stock Accuracy',
        detail:
            'Automated FileMaker Pro REST sync + Zapier enquiry routing removing manual double-entry.',
      ),
    ],
    references: [
      'Deloitte Digital & Google. (2020). Milliseconds make millions: Why mobile speed can slow or grow your business.',
    ],
  ),
  BlogPost(
    id: 'building-this-portfolio-with-ai-and-flutter',
    title: 'Why I Built My Portfolio in Flutter Web',
    category: 'ICT & AI Trends',
    tags: ['Flutter & Mobile', 'AI & LLMs', 'Security', 'Web Standards'],
    publishedDate: '3rd December 2026',
    readTime: '7 min read',
    blurb:
        'Most developer portfolios use static HTML templates; building mine in Flutter Web with Firebase gave me a powertool for responsive layout, security rules, and AI-assisted testing.',
    imageAsset: 'assets/images/blog/flutter_portfolio_build.jpg',
    imageAlt:
        'Multi-device dark and light responsive frames connected to a secure cloud database. Image was generated using AI.',
    sections: [
      BlogSection(
        paragraphs: [
          'If your only goal for a personal website is getting your CV online by Sunday afternoon, Flutter Web is objectively overkill, a static HTML or Astro template will load fast and take half an hour. I chose to engineer philhope.dev (and open-source the repository on GitHub) in Flutter for Web backed by Firebase for a different reason: I wanted the site itself to be a working piece of full-stack application engineering rather than a static brochure.',
          'Building a rich canvas-rendered web app immediately forces you to confront Flutter Web’s real-world trade-offs instead of sweeping them under the rug. On first deployment, production visitors hit a blank white flash for several seconds while the engine initialised. Fixing that meant stepping outside Dart into web/index.html to build a lightweight inline CSS loader matching the dark theme canvas, while making Firebase Anonymous Auth non-blocking so the first frame paints without waiting on a network handshake.',
        ],
      ),
      BlogSection(
        heading: 'Sweating the Responsive and Security Details',
        paragraphs: [
          'Testing across real 390px phone screens, 768px iPad viewports, and wide monitors exposed dozens of subtle layout traps: squished timeline badges on mobile CV cards, uneven card heights in two-column grids, horizontal filter pills that needed dynamic scroll chevrons on touchscreens, and respecting the user’s browser prefers-color-scheme setting with smooth light and dark palettes.',
          'Even a simple portfolio contact form deserves proper security hygiene. Rather than leaving a Cloud Firestore collection wide open to unauthenticated public writes—an easy way to invite spam bots or billing abuse—the app authenticates visitors silently via Firebase Anonymous Authentication and enforces strict Firestore security rules validating field types, non-empty strings, and denying all client-side reads, updates, and deletions.',
        ],
      ),
      BlogSection(
        heading: 'Using AI Without Handing Over the Wheel',
        paragraphs: [
          'I also used this build as a deliberate exercise in disciplined engineering: tackling theme refactors, and expanding automated widget tests across desktop, tablet, and mobile viewports. Every change was carefully planned and implemented, using static analysis, and layout verification while catching real bugs like RenderFlex overflows under wide fallback test fonts before they ever reached Firebase Hosting.',
          'A portfolio can tell employers you care about responsive UX, defensive backend rules, and automated tests, or it can quietly prove all three the moment they resize their browser window or inspect the repo.',
        ],
      ),
    ],
    infographicTitle: 'Under the Hood of philhope.dev',
    infographicItems: [
      BlogInfographicItem(
        label: 'Perceived Startup Speed',
        detail:
            'Zero-flash inline HTML/CSS preloader + unawaited async Firebase Auth startup.',
      ),
      BlogInfographicItem(
        label: 'Adaptive Multi-Viewport UI',
        detail:
            'System-default dark/light ThemeExtension, IntrinsicHeight grids, and mobile scroll affordances.',
      ),
      BlogInfographicItem(
        label: 'Locked-Down Contact Pipeline',
        detail:
            'Anonymous Auth + schema-validated Firestore rules + automated desktop/iPad/mobile widget tests.',
      ),
    ],
    relatedLinks: [
      BlogLink(
        label: 'Portfolio Source on GitHub',
        url: 'https://github.com/LentPicklehead/MyPortfolio',
      ),
    ],
  ),
  BlogPost(
    id: 'sustainable-engineering-and-family-values',
    title: 'Good Software Needs a Life Outside the Screen',
    category: 'Wellbeing & Career',
    tags: ['Resilience', 'Career Growth', 'Debugging'],
    publishedDate: '21st December 2026',
    readTime: '7 min read',
    blurb:
        'Camping and hiking with my family has solved more stubborn engineering problems for me than staring bleary-eyed at a monitor at midnight ever did.',
    imageAsset: 'assets/images/blog/sustainable_career.jpg',
    imageAlt:
        'Peaceful mountain trails blending with subtle circuit horizons at twilight. Image was generated using AI.',
    sections: [
      BlogSection(
        paragraphs: [
          'Every developer knows the experience of spending three frustrating hours staring at a mysterious error late on a Thursday night, finally giving up to go to bed, and spotting the exact one-line fix within five minutes of making a coffee the next morning. Early in my career, I used to feel guilty turning my PC off when a problem was still unsolved. Raising two energetic young boys and supporting my family cured me of that habit and unexpectedly made my engineering sharper.',
          'Cognitive neuroscientists have studied this effect extensively through the brain’s "default mode network" (Baird et al., 2012): when you step away from narrow, focused screen attention to walk outdoors or do something physical, background associative processing connects distant ideas that tunnel vision blocks out. Some of my best solutions to coding problems have turned up on a hiking track many kilometers away from mobile reception.',
        ],
      ),
      BlogSection(
        heading: 'What Economics Says About Crunch Hours',
        paragraphs: [
          'Tech culture has a lingering romanticism around sixty-hour weeks, yet hard economic evidence points straight the other way. Stanford economist John Pencavel (2014) examined working-hour output data and demonstrated that marginal productivity cliffs sharply past roughly 50 hours a week—to the point where someone working 70 hours produces virtually nothing useful more than someone working 55, largely because fatigue multiplies errors that take Monday and Tuesday to undo.',
          'In software, tired mistakes are uniquely expensive: a rushed SQL migration or a half-thought-out authentication check creates technical debt that haunts the whole team for months. Finishing with a two-subject trimester load at USQ while working, rather than overloading just to tick a degree off faster let me hold a high GPA and actually retain what I studied without short-changing time at home.',
        ],
      ),
      BlogSection(
        heading: 'Dependability Beats Heroics',
        paragraphs: [
          'When I look at what makes an engineer genuinely valuable to an organisation over three or five years, it is rarely midnight Slack messages. It is showing up rested on Monday morning with clear judgement, steady temper during production incidents, and enough fuel in the tank to mentor teammates generously.',
          'Building a sustainable life outside the terminal, camping with the kids, gaming, tinkering at a healthy pace is not a distraction from serious engineering. It is the foundation that keeps your work reliable for the long haul.',
        ],
      ),
    ],
    infographicTitle: 'Why Sustainable Pace Wins in Complex Engineering',
    infographicItems: [
      BlogInfographicItem(
        label: 'Diminishing Returns Past 50h',
        detail:
            'Fatigue inflates defect rates and code churn, erasing apparent extra hours (Pencavel, 2014).',
      ),
      BlogInfographicItem(
        label: 'Off-Screen Incubation',
        detail:
            'Stepping outdoors activates broader problem framing that breaks debugging tunnel vision.',
      ),
      BlogInfographicItem(
        label: 'Long-Term Team Retention',
        detail:
            'Clear boundaries prevent burnout and keep institutional system knowledge inside the team.',
      ),
    ],
    references: [
      'Baird, B., Smallwood, J., Mrazek, M. D., Kam, J. W., Franklin, M. S., & Schooler, J. W. (2012). Inspired by distraction: Mind wandering facilitates creative incubation. Psychological Science, 23(10), 1117–1122.',
      'Pencavel, J. (2014). The productivity of working hours. The Economic Journal, 125(589), 2052–2076.',
    ],
  ),
  BlogPost(
    id: 'saas-fintech-gov-sector-lessons',
    title: 'Same Job Title, Completely Different Rules',
    category: 'ICT & AI Trends',
    tags: ['Architecture', 'Security', 'Fintech', 'Career Growth'],
    publishedDate: '4th December 2026',
    readTime: '7 min read',
    blurb:
        'Working across wealth management, SaaS workforce tools, healthcare, and commercial web portals showed me how dramatically industry context rewrites what "good code" means.',
    imageAsset: 'assets/images/blog/sector_landscape.jpg',
    imageAlt:
        'Three architectural pillars connected by glowing compliance bridges. Image was generated using AI.',
    sections: [
      BlogSection(
        paragraphs: [
          'Browse ten job ads for a "Full Stack Developer" or "DevOps Engineer" in Brisbane or Sydney, and the bullet lists of languages look deceptively similar: C#, TypeScript, Angular or React, SQL, cloud pipelines. Yet having shipped commercial code across wealth management, enterprise payroll SaaS, specialist healthcare, and commercial marketing portals, I have learnt that identical job titles hide vastly different definitions of engineering success.',
          'Move from a commercial web project into Australian financial services like Australian Money Market (AMM) or DDH Graham and your risk tolerance changes overnight. On a marketing campaign microsite, shipping an experiment fast and measuring conversions via Google Tag Manager (as I implemented on Flying Donkey IT’s Angular 16 and AWS portal) is smart business. Inside a regulated deposit or wealth platform, "move fast and fix it later" violates APRA CPS 234 (2019), PCI-DSS v4.0 (2022), and customer trust.',
        ],
      ),
      BlogSection(
        heading: 'How Sector Risk Reshapes Architecture',
        paragraphs: [
          'Compare three major Australian employers of software talent—SaaS product companies, financial institutions, and public-sector agencies—and every architectural lever shifts. SaaS platforms like Definitiv live and die by UX responsiveness, multi-tenant efficiency, and smooth release cadence. Financial systems prioritise immutable audit trails, reconciliation accuracy, MFA, and Consumer Data Right security expectations.',
          'Step into Australian federal or state government ecosystems, and the Australian Cyber Security Centre’s Information Security Manual (ACSC, 2024), the Essential Eight maturity model (ACSC, 2023), data-residency boundaries, and AGSVA security clearances dictate infrastructure choices before a single line of application code is written.',
        ],
      ),
      BlogSection(
        heading: 'Context Awareness Is a Superpower',
        paragraphs: [
          'Developers who have only ever worked in one sector sometimes carry rigid habits into the next—either over-engineering simple commercial websites with bank-grade ceremony that stalls marketing teams, or bringing casual startup shortcuts into healthcare and financial databases where a quiet bug causes real harm.',
          'Having worked across that spectrum—from lean PHP/Next.js commercial builds and GTM analytics right through to compliant .NET 7 fintech portals and Azure pipelines—taught me to ask about risk appetite, regulatory rules, and business drivers first. Good architecture never exists in a vacuum; it fits the world the business actually operates in.',
        ],
      ),
    ],
    infographicTitle: 'How Primary Engineering Drivers Shift Across Sectors',
    infographicItems: [
      BlogInfographicItem(
        label: 'Commercial & SaaS',
        detail:
            'Feature velocity, Core Web Vitals, GTM conversion visibility, and low-friction UX.',
      ),
      BlogInfographicItem(
        label: 'Financial & Healthcare',
        detail:
            'Transactional accuracy, audit logging, APRA CPS 234 / OAIC privacy protection, and MFA.',
      ),
      BlogInfographicItem(
        label: 'Government & Defence',
        detail:
            'ACSC Essential Eight maturity, ISM controls, sovereign cloud boundaries, and cleared ops.',
      ),
    ],
    relatedLinks: [
      BlogLink(
        label: 'Flying Donkey IT Portal',
        url: 'https://flyingdonkey.com.au/',
      ),
    ],
    references: [
      'Australian Cyber Security Centre. (2023). Essential Eight maturity model. Australian Signals Directorate.',
      'Australian Cyber Security Centre. (2024). Information security manual (ISM). Australian Signals Directorate.',
      'Australian Prudential Regulation Authority. (2019). Prudential Standard CPS 234 Information Security.',
      'PCI Security Standards Council. (2022). Payment Card Industry Data Security Standard (Version 4.0).',
    ],
  ),
];
