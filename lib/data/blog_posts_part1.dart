import 'blog_data.dart';

const List<BlogPost> blogPostsPart1 = [
  BlogPost(
    id: 'hardware-bench-to-cloud',
    title: 'What a Soldering Iron Taught Me About Debugging',
    category: 'Professional Identity',
    tags: ['Debugging', 'Architecture', 'Career Growth'],
    publishedDate: '30th November 2026',
    readTime: '8 min read',
    blurb:
        'Eight years of board-level electronics repair gave me a calm, methodical habit for isolating faults that still shapes how I debug .NET APIs and cloud systems today.',
    imageAsset: 'assets/images/blog/hardware_to_cloud.jpg',
    imageAlt:
        'Circuit board diagnostics transitioning into cloud architecture nodes. Image was generated using AI.',
    sections: [
      BlogSection(
        paragraphs: [
          'For eight years before I wrote a single line of software code, my workbench at EB Games Refurbishment Centre had a microscope, a multimeter, and a hot-air rework station sitting on it. Every day, pallets full of dead PlayStations, Xbox Console, Nintendo consoles, iPads, and iPhones arrived with vague fault tickets like "no power" or "freezes after ten minutes". Nobody handed me a stack trace. If you wanted to fix five or six complex issues, you had to measure, isolate, and prove what was broken before touching a soldering iron.',
          'When I enrolled in the Diploma of Database Design & Development at TAFE Queensland in 2020, I worried those eight years might look irrelevant on a developers CV. Plenty of classmates were younger and had been tinkering with web code since high school. Yet within a few weeks of coding, I noticed something unexpected: when code broke, many people immediately started changing lines at random, hoping the error message would disappear. On a circuit board, random part-swapping ruins pads and wastes hours. You learn very quickly to cut the problem space in half.',
        ],
      ),
      BlogSection(
        heading: 'Binary Search works on Motherboards and Microservices',
        paragraphs: [
          'David Agans (2002), in his classic book Debugging: The 9 Indispensable Rules, sums this up with two deceptively simple rules: "Quit thinking and look" and "Divide and conquer". On a dead motherboard, you do not stare at schematics guessing which one out of the four hundred capacitors might have shorted, you check the main 12V rail, then the 5V standby rail, then thermal hotspots under a camera until the fault has nowhere left to hide.',
          'That exact reflex saved me when I investigated severe slowdowns in the clinical scheduling portal at Brizbrain & Spine. Surgeons and administration staff were dealing with frustrating page freezes while trying to coordinate patient bookings. It would have been easy to blame legacy PHP templates or throw bigger server hardware at the symptom. Instead, I traced the request lifecycle from browser network timings down through Symfony and Doctrine ORM until the real culprit showed up: synchronous SQL queries spanning two separate MSSQL instances on every load. Once we saw the actual bottleneck clearly, targeted caching and asynchronous loading fixed the freezes without a risky rewrite.',
          'Physical repair work also leaves you with permanent respect for hardware limits. Cloud abstractions make it dangerously easy to forget that code still runs on silicon with finite memory, network hops, and battery chemistry. While building geolocation token discovery in Flutter for Cameron Capital Group, I treated mobile GPS polling the same way I used to treat current draw on handheld consoles, throttling wake-ups and bounding Firestore proximity queries so commuters could use the app without watching their battery go flat way too fast.',
        ],
      ),
      BlogSection(
        heading: 'Why Non-Linear Backgrounds Matter in Tech',
        paragraphs: [
          'Recent Australian Computer Society Digital Pulse reports (ACS & Deloitte Access Economics, 2025) point out that Australia cannot meet its long-term engineering and cloud architecture needs through linear school-to-university pipelines alone; cross-skilled professionals bring diagnostic habits that purely theoretical training struggles to replicate. Winning Graduate of the Year at TAFE at the end of 2020, and later receiving public feedback from my lecturer John Perry noting my willingness to dig deep into problem domains other developers avoid, finally convinced me to stop treating my hardware years as a footnote.',
          'Looking back, moving from physical boards to full-stack engineering and onward toward Solutions Architecture has been one continuous craft. Tools and cloud portals change every few years, whereas the patience to observe how a system actually behaves rather than how we wish it behaved never goes out of date.',
        ],
      ),
    ],
    infographicTitle: 'How Hardware Habits Translate to Software Systems',
    infographicItems: [
      BlogInfographicItem(
        label: 'Measure Before Changing',
        detail:
            'Checking voltage rails first -> Profiling SQL plans, logs, and network traces before editing code.',
      ),
      BlogInfographicItem(
        label: 'Respect Physical Limits',
        detail:
            'Thermal and battery draw awareness -> Lean mobile GPS polling and memory-conscious queries.',
      ),
      BlogInfographicItem(
        label: 'Divide and Conquer',
        detail:
            'Isolating board subsystems -> Narrowing failures cleanly across frontend, API gateway, and database.',
      ),
    ],
    relatedLinks: [
      BlogLink(
        label: 'Brizbrain & Spine Portal',
        url: 'https://www.brizbrain.com.au/',
      ),
    ],
    references: [
      'Agans, D. J. (2002). Debugging: The 9 indispensable rules for finding even the most elusive software and hardware problems. AMACOM.',
      'Australian Computer Society & Deloitte Access Economics. (2025). ACS Australia’s Digital Pulse: Unpacking the tech workforce.',
    ],
  ),
  BlogPost(
    id: 'teacher-to-architect-communication',
    title: 'Teaching Code Made Me a Better Engineer',
    category: 'Skills & Growth',
    tags: ['Communication', 'Architecture', 'Career Growth'],
    publishedDate: '1st December 2026',
    readTime: '7 min read',
    blurb:
        'Explaining relational databases and JavaScript to Diploma students at TAFE Queensland exposed my own blind spots and reshaped how I talk with non-technical stakeholders.',
    imageAsset: 'assets/images/blog/teaching_communication.jpg',
    imageAlt:
        'Collaborative dialogue illustrated with database wireframes between two nodes. Image was generated using AI.',
    sections: [
      BlogSection(
        paragraphs: [
          'There is a humbling moment every new teacher experiences in their first week. You explain a concept you have used comfortably in production for months, things like third-normal-form database design or asynchronous JavaScript callbacks—turn around from the whiteboard, and see twenty polite, completely blank faces looking back at you. Between August 2021 and April 2022, I taught Diploma-level web and database subjects at TAFE Queensland, and those blank stares taught me more about communication than any corporate workshop ever could.',
          'When you spend all day inside an IDE, you forget how many invisible mental shortcuts you rely on. Australian educational psychologist John Sweller (1988) called this interplay Cognitive Load Theory: working memory can only hold a handful of new elements at once, whereas experienced practitioners compress whole patterns—like foreign-key constraints, indexing, and join cardinality—into a single mental chunk. Throw five unfamiliar acronyms at a student or a business client in one sentence, and their working memory saturates immediately.',
        ],
      ),
      BlogSection(
        heading: 'Stripping Out Jargon Without Dumbing Things Down',
        paragraphs: [
          'To help career-changers from retail, trades, and administration pass demanding SQL and PHP assessments, I had to rebuild how I explained systems from the ground up. Instead of starting with abstract syntax, we started with real-world failure cases: what happens to an invoice history if a customer changes their surname and you did not separate the tables properly? Once people see the business problem clearly, the technical structure clicks into place naturally.',
          'When I moved back into full-time commercial delivery at Flying Donkey IT, that classroom habit paid off straight away. Sitting in meetings with stakeholders from Australian Money Market or compliance staff at DDH Graham, I noticed how often friction between developers and business owners comes down to mismatched vocabulary. Operations teams do not want a lecture on Identity Server token lifetimes or Azure App Service plans; they want clear trade-offs around risk, customer friction, and recovery times.',
        ],
      ),
      BlogSection(
        heading: 'Architecture Is a Social Discipline',
        paragraphs: [
          'Matthew Skelton and Manuel Pais (2019), in Team Topologies, argue that software architecture is inseparable from how teams communicate, echoing Conway’s Law that organisations inevitably design systems mirroring their communication boundaries. Looking back at feedback from fellow TAFE alumna and Cyber Security Consultant Rachell Cliff, who highlighted my habit of taking extra time to help out other classmates untangle tough assignments, I can see a consistent thread running through my best work.',
          'Anyone can make a simple problem sound complicated by hiding behind buzzwords. The real test of senior engineering, and the core reason I am working toward becoming a Solutions Architecture is taking a genuinely complex multi-service problem and making the trade-offs clear enough that developers, security leads, and executives can all understand and agree on the path forward.',
        ],
      ),
    ],
    infographicTitle: 'Applying Cognitive Load Principles Outside the Classroom',
    infographicItems: [
      BlogInfographicItem(
        label: 'Anchor to Concrete Outcomes',
        detail:
            'Start with the business risk or user pain before introducing schemas or cloud patterns.',
      ),
      BlogInfographicItem(
        label: 'Layer Complexity Gradually',
        detail:
            'Agree on high-level boundaries with stakeholders first; dive into implementation detail with devs second.',
      ),
      BlogInfographicItem(
        label: 'Treat Questions as Signal',
        detail:
            'Confusion in a room usually points to fuzzy architecture or unstated assumptions, not slow listeners.',
      ),
    ],
    references: [
      'Skelton, M., & Pais, M. (2019). Team topologies: Organizing business and technology teams for fast flow. IT Revolution Press.',
      'Sweller, J. (1988). Cognitive load during problem solving: Effects on learning. Cognitive Science, 12(2), 257–285.',
    ],
  ),
  BlogPost(
    id: 'local-llms-and-ai-literacy',
    title: 'Running Local LLMs on My Home Rig',
    category: 'ICT & AI Trends',
    tags: ['AI & LLMs', 'Security', 'Architecture'],
    publishedDate: '1st December 2026',
    readTime: '8 min read',
    blurb:
        'Experimenting with open-weight language models on my own PC stripped away AI hype and showed me why verification, refactoring, and security matter more now than ever.',
    imageAsset: 'assets/images/blog/local_llms_ai.jpg',
    imageAlt:
        'Desktop GPU workstation running a shielded local neural network lattice. Image was generated using AI.',
    sections: [
      BlogSection(
        paragraphs: [
          'On days when I am able to find some free time, one of my favourite hobbies is pulling down quantised open-weight large language models onto my home PC and watching what happens to GPU memory, context windows, and output quality as I push them to their limits. Running models locally on bare metal feels completely different to typing into a polished cloud chat box. When you see a smaller model confidently invent a non-existent .NET method the moment its context window fills up, any illusion that LLMs "understand" software evaporates.',
          'That hands-on perspective has shaped how I use AI in real software work. There is no denying the speed boost when scaffolding repetitive boilerplate, drafting test fixtures, or sanity-checking regexes. Yet two major pieces of empirical research match what I see in practice and should make every engineering team pause before putting AI code straight into production.',
        ],
      ),
      BlogSection(
        heading: 'What the Data Says About AI Churn and Security',
        paragraphs: [
          'First, GitClear’s (2024; 2025) longitudinal analysis of hundreds of millions of changed lines across commercial repositories uncovered a striking shift: for the first time on record, copy-pasted code blocks inside commits surpassed refactored ("moved") code, while short-term code churn, lines rewritten or deleted within two weeks of being authored climbed noticeably. Left unsupervised, AI assistants behave like hurried contractors who duplicate logic to close today’s ticket rather than keeping shared abstractions clean.',
          'Second, a landmark Stanford study by Perry, Srivastava, Kumar, and Boneh (2023) tested developers solving security-sensitive tasks with and without AI coding assistants. Participants using AI not only wrote significantly more insecure code across SQL injection and cryptographic tasks, they were also *more likely* to rate their vulnerable code as secure. Fluency creates a dangerous confidence trap: clean indentation and plausible variable names trick tired reviewers into skimming past subtle auth flaws.',
        ],
      ),
      BlogSection(
        heading: 'Data Sovereignty and the Human Bar',
        paragraphs: [
          'Running models locally also keeps data privacy front of mind. Having built software in Australian wealth management and healthcare, two sectors that consistently top the Office of the Australian Information Commissioner’s Notifiable Data Breaches reports (OAIC, 2025), pasting proprietary database schemas, customer payloads, or internal auth logic into external cloud prompts is an unacceptable compliance risk under APRA CPS 234.',
          'AI has permanently lowered the cost of producing raw syntax, and that is genuinely useful. The catch is that cheaper code production makes undisciplined repositories rot twice as fast. The engineers who bring the highest value to a team over the next decade will not be prompt typists; they will be people who understand system boundaries, enforce automated tests, refactor ruthlessly, and treat every generated block to a proper security audit.',
        ],
      ),
    ],
    infographicTitle: 'Guardrails I Follow When Using AI in Engineering',
    infographicItems: [
      BlogInfographicItem(
        label: 'Zero Proprietary Leakage',
        detail:
            'Never send client schemas, financial logic, or sensitive logs to unmanaged external endpoints.',
      ),
      BlogInfographicItem(
        label: 'Fight Copy-Paste Bloat',
        detail:
            'Refactor AI drafts into existing domain services rather than letting duplicated helpers accumulate.',
      ),
      BlogInfographicItem(
        label: 'Assume Subtle Security Bugs',
        detail:
            'Verify auth rules, input validation, and edge cases manually and with automated test suites.',
      ),
    ],
    references: [
      'GitClear. (2024). Coding on Copilot: 2023 data suggests downward pressure on code quality.',
      'GitClear. (2025). AI Copilot code quality: 2025 data suggests 4x growth in code clones.',
      'Office of the Australian Information Commissioner. (2025). Notifiable Data Breaches Report.',
      'Perry, N., Srivastava, M., Kumar, D., & Boneh, D. (2023). Do users write more insecure code with AI assistants? In Proceedings of the 2023 ACM SIGSAC Conference on Computer and Communications Security (pp. 2785–2799).',
    ],
  ),
  BlogPost(
    id: 'moving-from-coder-to-solutions-architect',
    title: 'Growing Past Tickets Into Architecture',
    category: 'Professional Identity',
    tags: ['Architecture', 'Azure & Cloud', 'Career Growth'],
    publishedDate: '2nd December 2026',
    readTime: '7 min read',
    blurb:
        'At some point, closing isolated feature tickets stops being enough when you can see upstream design choices creating tomorrow’s production headaches.',
    imageAsset: 'assets/images/blog/solutions_architect.jpg',
    imageAlt:
        'Isometric architectural model showing microservices, gateways, and database connections. Image was generated using AI.',
    sections: [
      BlogSection(
        paragraphs: [
          'Early in your development career, a good week is measured by how cleanly you finish the tickets assigned to you. You pick up an API endpoint or an Angular form, make the tests pass, get the pull request approved, and move on. Over the last couple of years, though, my attention kept drifting upstream. Whenever I fixed a reconciliation bug on a financial platform or untangled a slow clinical database query, I found myself asking why the surrounding system had allowed that coupling to form in the first place.',
          'Mark Richards and Neal Ford (2020), in Fundamentals of Software Architecture, made an observation that stuck with me: there are almost no "right" or "wrong" answers in software architecture, only trade-offs. Every choice, whether splitting a monolith, adding an asynchronous queue, or introducing a headless CMS, buys one quality attribute (like independent scalability or deployment speed) by spending another (like operational complexity or eventual consistency).',
        ],
      ),
      BlogSection(
        heading: 'Being Honest About the Gap Between Doing and Designing',
        paragraphs: [
          'Because I have worked across hardware repair, tertiary teaching, full-stack .NET/Angular/Flutter apps, and Azure DevOps pipelines, I naturally enjoy connecting dots across the whole stack. Even so, striving toward a formal Solutions Architect pathway meant doing a blunt audit of where my experience is strong versus where it still needs sharpening.',
          'Hands-on execution is comfortable territory for me, I have migrated live IIS servers into Azure App Service, wired up Azure API Management policies, and tuned production SQL under load. Where I aim to deliberately push myself now is moving from reactive implementation into upfront system modelling, and backing my practical cloud track record with formal Microsoft Azure DevOps and Architect certifications so hiring teams do not have to take my cloud background on faith.',
        ],
      ),
      BlogSection(
        heading: 'Architects Who Still Remember the Trenches',
        paragraphs: [
          'Everyone who has worked on a delivery team has met the wrong kind of architect: someone who drops a pristine Visio diagram onto a project, ignores deployment realities, and disappears before cutover night. Gregor Hohpe (2020) calls the antidote riding the "Architect Elevator"—travelling fluently between the boardroom, where cost and risk live, and the engine room, where build pipelines and database locks actually happen.',
          'As I wrap up my final four subjects in the Bachelor of Information Technology at USQ, that elevator metaphor captures the exact engineer I want to be: someone grounded enough in code and CI/CD to know where a design will hurt in production, and clear enough in plain English to help businesses choose trade-offs with their eyes open.',
        ],
      ),
    ],
    infographicTitle: 'Shifting Mindset From Feature Developer to Architect',
    infographicItems: [
      BlogInfographicItem(
        label: 'Developer Question',
        detail:
            '"How do I build this feature cleanly inside the current codebase?"',
      ),
      BlogInfographicItem(
        label: 'DevOps Question',
        detail:
            '"How do we ship, monitor, and roll back this change safely every week?"',
      ),
      BlogInfographicItem(
        label: 'Architect Question',
        detail:
            '"Which coupling, security, and cost trade-offs are we locking in for the next five years?"',
      ),
    ],
    references: [
      'Hohpe, G. (2020). The software architect elevator: Redefining the architect’s role in the digital enterprise. O’Reilly Media.',
      'Richards, M., & Ford, N. (2020). Fundamentals of software architecture: An engineering approach. O’Reilly Media.',
    ],
  ),
  BlogPost(
    id: 'iis-to-azure-zero-data-loss',
    title: 'Moving a Live Financial CRM Off One Server',
    category: 'Project Case Studies',
    tags: ['Azure & Cloud', '.NET & SQL', 'Fintech', 'Architecture'],
    publishedDate: '3rd December 2026',
    readTime: '7 min read',
    blurb:
        'Migrating Australian Money Market’s core CRM from a single IIS virtual machine into Azure taught me that boring, uneventful cutovers only happen through obsessive rehearsal.',
    imageAsset: 'assets/images/blog/azure_migration.jpg',
    imageAlt:
        'Luminous migration bridge transferring legacy server workloads into distributed cloud containers. Image was generated using AI.',
    sections: [
      BlogSection(
        paragraphs: [
          'A single virtual machine running both IIS and critical business workloads is the kind of setup that works quietly for years, right up until a Windows update hangs, or disk I/O spikes. During my time at Flying Donkey IT, I helped plan and execute the migration of Australian Money Market’s (AMM) core financial CRM and main application out of a single-VM bottleneck into Microsoft Azure App Services and managed Azure SQL Server.',
          'In cloud vendor case studies, migrations always sound effortless: spin up managed resources, point Entity Framework and .NET 7 at the new database, flip DNS, and celebrate. When real institutional and retail term-deposit funds are moving through the platform every business day, reality is far less forgiving. Zero data loss is not an aspirational KPI, it is the minimum requirement.',
        ],
      ),
      BlogSection(
        heading: 'Hunting Hidden Assumptions Before Cutover Night',
        paragraphs: [
          'The biggest risks in legacy-to-cloud migrations rarely sit in the headline C# controllers. They hide in the quiet assumptions accumulated over years of living on one persistent machine: code expecting local C:\\ drive temp folders to survive restarts, hardcoded machine timezones, IP allowlists tied to an old static address, or SQL queries whose execution plans behave subtly differently once moved to Azure SQL compatibility levels.',
          'Drawing on the reliability mindset popularised by Google’s Site Reliability Engineering teams (Beyer et al., 2016), we treated the cutover like an emergency drill long before touching production. We ran full dry-run exports into staging, timed every data transfer step so we knew our exact maintenance window down to the minute, verified row counts and financial balances, and documented an explicit rollback point where we could revert cleanly if health checks faltered.',
        ],
      ),
      BlogSection(
        heading: 'Why Boring Cutovers Are the Best Compliment',
        paragraphs: [
          'When migration weekend arrived, there were no heroics and no 3 a.m. panic fixes, the system came online cleanly on Azure App Service and Azure SQL with zero data loss, stronger scaling headroom, and vastly better disaster-recovery posture. Monday morning opened for staff and clients like any ordinary working day.',
          'Early in my career, I used to think impressive engineering looked dramatic. Moving a live financial CRM taught me the opposite. In infrastructure and enterprise software, drama usually means preparation was skipped. Designing a transition so thoroughly that nobody outside the room feels a bump is some of the most satisfying work in our industry.',
        ],
      ),
    ],
    infographicTitle: 'Anatomy of a Zero-Data-Loss Cloud Cutover',
    infographicItems: [
      BlogInfographicItem(
        label: '1. Decouple Host State',
        detail:
            'Audit local file writes, background tasks,timezone assumptions, and outbound IP rules.',
      ),
      BlogInfographicItem(
        label: '2. Rehearse & Time Dry-Runs',
        detail:
            'Measure exact Azure SQL import durations and verify .NET 7 / Entity Framework query plans in staging.',
      ),
      BlogInfographicItem(
        label: '3. Guard the Rollback Window',
        detail:
            'Define clear go/no-go checkpoints so reverting is a calm checklist, never a guesswork scramble.',
      ),
    ],
    relatedLinks: [
      BlogLink(
        label: 'Australian Money Market',
        url: 'https://moneymarket.com.au',
      ),
    ],
    references: [
      'Beyer, B., Jones, C., Petoff, J., & Murphy, N. R. (2016). Site reliability engineering: How Google runs production systems. O’Reilly Media.',
    ],
  ),
  BlogPost(
    id: 'banking-security-mfa-and-compliance',
    title: 'Why Good Security Should Never Feel Clunky',
    category: 'ICT & AI Trends',
    tags: ['Security', 'Fintech', '.NET & SQL', 'Azure & Cloud'],
    publishedDate: '4th December 2026',
    readTime: '8 min read',
    blurb:
        'Implementing MFA, token policies, and live Illion identity checks for DDH Graham showed me that usability and compliance reinforce each other when designed together.',
    imageAsset: 'assets/images/blog/banking_security.jpg',
    imageAlt:
        'Glowing digital security shield protecting financial data nodes. Image was generated using AI.',
    sections: [
      BlogSection(
        paragraphs: [
          'If you read through the Office of the Australian Information Commissioner’s Notifiable Data Breaches reports over the past several years (OAIC, 2025), two industries sit stubbornly at the very top of the target list: health service providers first, and financial services right behind them. Compromised credentials, phishing, and human error account for the overwhelming majority of incidents. When I worked on client authentication and onboarding systems for Brisbane wealth manager DDH Graham Ltd, those statistics were front of mind on every pull request.',
          'Our goal covered two fronts: hardening existing client and admin portal sessions with SMS multi-factor authentication, token refresh boundaries, and Azure API Management policies, while also embedding real-time identity document verification via the Illion API into multi-step Angular and .NET 7 onboarding forms.',
        ],
      ),
      BlogSection(
        heading: 'When Security Fights the User, Security Loses',
        paragraphs: [
          'More than twenty-five years ago, researchers Anne Adams and Martina Angela Sasse (1999) published a famous paper titled "Users Are Not the Enemy", demonstrating that when security controls are confusing or punishing, ordinary people inevitably invent unsafe workarounds, reusing weak passwords, abandoning half-finished forms, or calling support desks to bypass checks manually.',
          'In wealth management, many account holders are retirees or busy trustees managing significant savings. If an SMS verification step times out silently without clear feedback, or a password recovery flow drops session state mid-screen, users lose trust in the institution immediately. Spending extra effort on deterministic countdown states, clear validation messages, and graceful token expiry handling under Identity Server meant our security upgrade met strict APRA CPS 234 (2019) and OWASP expectations without triggering a spike in locked-out client calls.',
        ],
      ),
      BlogSection(
        heading: 'Compliance That Actually Saves Operations Time',
        paragraphs: [
          'Integrating live Illion KYC checks during new client applications drove the same lesson home from the back-office side. Previously, operations staff spent hours manually cross-checking identity paperwork before an account could progress. Verifying documents programmatically in real time caught invalid or fraudulent submissions at the front door while freeing staff from repetitive admin.',
          'Too many teams still treat security as a grudge tax bolted onto a sprint right before launch. Designing auth gateways, session lifecycles, and identity checks into the core user flow early turns compliance from a bottleneck into a genuine product advantage.',
        ],
      ),
    ],
    infographicTitle: 'Layered Portal Security Without User Friction',
    infographicItems: [
      BlogInfographicItem(
        label: 'Edge & API Routing',
        detail:
            'Azure API Management enforcing endpoint policies, rate limits, and clean boundary separation.',
      ),
      BlogInfographicItem(
        label: 'Predictable Auth Flows',
        detail:
            'Identity Server tokens, SMS MFA on sensitive actions, and clear UI feedback on session timeouts.',
      ),
      BlogInfographicItem(
        label: 'Automated KYC Onboarding',
        detail:
            'Live Illion API document verification cutting manual compliance toil while stopping fraud early.',
      ),
    ],
    relatedLinks: [
      BlogLink(
        label: 'DDH Graham Client Portal',
        url: 'https://mm.ddhgraham.com.au/',
      ),
    ],
    references: [
      'Adams, A., & Sasse, M. A. (1999). Users are not the enemy. Communications of the ACM, 42(12), 40–46.',
      'Australian Prudential Regulation Authority. (2019). Prudential Standard CPS 234 Information Security.',
      'Office of the Australian Information Commissioner. (2025). Notifiable Data Breaches Report.',
    ],
  ),
];
