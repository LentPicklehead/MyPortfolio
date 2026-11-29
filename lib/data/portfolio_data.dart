class ProjectItem {
  final String title;
  final String client;
  final String category;
  final String description;
  final List<String> milestones;
  final List<String> frontendTech;
  final List<String> backendTech;
  final List<String> cloudTech;
  final String? externalUrl;

  const ProjectItem({
    required this.title,
    required this.client,
    required this.category,
    required this.description,
    required this.milestones,
    required this.frontendTech,
    required this.backendTech,
    required this.cloudTech,
    this.externalUrl,
  });

  List<String> get allTech => [
        ...frontendTech,
        ...backendTech,
        ...cloudTech,
      ];
}

class WorkExperienceItem {
  final String role;
  final String company;
  final String period;
  final String summary;
  final List<String> achievements;

  const WorkExperienceItem({
    required this.role,
    required this.company,
    required this.period,
    required this.summary,
    required this.achievements,
  });
}

class EducationItem {
  final String degree;
  final String institution;
  final String period;
  final String highlight;
  final String details;

  const EducationItem({
    required this.degree,
    required this.institution,
    required this.period,
    required this.highlight,
    required this.details,
  });
}

class TestimonialItem {
  final String author;
  final String role;
  final String quote;

  const TestimonialItem({
    required this.author,
    required this.role,
    required this.quote,
  });
}

class TechSkillGroup {
  final String title;
  final List<String> skills;

  const TechSkillGroup({
    required this.title,
    required this.skills,
  });
}

class PortfolioData {
  static const String name = 'Phil Hope';
  static const String fullLegalName = 'Phillip Douglas Hope';
  static const String title = 'Full Stack Developer';
  static const String location = 'Brisbane, Queensland, Australia';
  static const String email = 'phil_hope@live.com';
  static const String github = 'https://github.com/LentPicklehead';
  static const String linkedin = 'https://www.linkedin.com/in/phil-hope-2b3858a0/';
  static const String website = 'https://philhope.dev';

  static const String heroBio =
      'Based in Brisbane, I build reliable web and mobile software across .NET, Angular, React, Flutter, and Azure. Before moving into software development, I spent eight years on the repair bench diagnosing faults down to the circuit board, and that habit of patient, methodical problem-solving still shapes every system I write today.';

  static const String aboutMeFull =
      'My career in technology started at a repair bench with a multimeter and a soldering iron. For eight years I worked as a hardware technician, tracking down board-level faults and repairing consumer electronics at high volume. Spending every day isolating why something failed gave me a calm, methodical approach to debugging, and eventually led me from fixing hardware to building software from the ground up.\n\n'
      'Since moving into software development in 2020, I have worked across fintech, healthcare, workforce management, and commercial web platforms. That work has ranged from migrating financial CRM systems into Azure and building multi-factor authentication flows, through to shipping cross-platform Flutter apps and untangling slow SQL queries across legacy databases. Along the way, I also spent time teaching web and database development at TAFE Queensland, which sharpened how I explain complex systems and work with non-technical stakeholders.\n\n'
      'Away from the desk, I am a husband and proud dad. When I have spare time, I am usually out hiking or camping with the family, playing games, or seeing how far I can push my home PC running local LLMs.';

  static const List<TechSkillGroup> skillGroups = [
    TechSkillGroup(
      title: 'Front End',
      skills: [
        'Flutter & Dart',
        'TypeScript & JavaScript',
        'Angular',
        'Ionic Framework',
        'React & Next.js',
        'HTML5 & CSS',
        'Sass / SCSS',
        'Bootstrap 5',
      ],
    ),
    TechSkillGroup(
      title: 'Back End & APIs',
      skills: [
        '.NET 7 & C#',
        'Entity Framework',
        'Node.js',
        'Symfony & PHP',
        'RESTful APIs',
        'C++',
        'Python',
        'Azure API Management',
        'Authentication & JWT',
      ],
    ),
    TechSkillGroup(
      title: 'Cloud & DevOps',
      skills: [
        'Azure DevOps & CI/CD',
        'Azure App Services',
        'Azure Logic Apps',
        'AWS EC2',
        'IIS & Windows Server',
        'Docker',
        'Bash & PowerShell Scripting',
        'Google Firebase',
      ],
    ),
    TechSkillGroup(
      title: 'Databases & Storage',
      skills: [
        'Azure SQL / MSSQL',
        'Google Cloud Firestore',
        'PostgreSQL',
        'MySQL',
        'Doctrine ORM',
        'Database Optimisation',
      ],
    ),
  ];

  static const List<ProjectItem> projects = [
    ProjectItem(
      title: 'Client Portal Authentication & Security',
      client: 'DDH Graham Ltd',
      category: 'Security & Auth',
      description:
      'Built multi-factor authentication and session security for a wealth management portal to meet Australian financial compliance standards.',
      milestones: [
        'Implemented SMS multi-factor verification flows for logins and sensitive account actions.',
        'Built secure password recovery, token refresh, and session timeout handling.',
        'Configured API routing and access policies through Azure API Management.',
      ],
      frontendTech: ['Angular', 'TypeScript'],
      backendTech: ['.NET 7', 'C#', 'Identity Server'],
      cloudTech: ['Azure App Service', 'Azure API Management'],
      externalUrl: 'https://mm.ddhgraham.com.au/',
    ),
    ProjectItem(
      title: 'Azure Infrastructure & Database Migration',
      client: 'Australian Money Market (AMM)',
      category: 'Cloud & DevOps',
      description:
          'Planned and carried out the migration of a core financial CRM from a single IIS virtual machine to Azure App Service and Azure SQL.',
      milestones: [
        'Moved legacy on-premises databases and web applications into Azure with minimal cutover disruption.',
        'Improved day-to-day reliability, scaling capacity, and disaster recovery readiness.',
        'Completed the transition with zero data loss across active high-value financial accounts.',
      ],
      frontendTech: ['Angular', 'TypeScript'],
      backendTech: ['.NET 7', 'C#', 'Entity Framework', 'Azure SQL'],
      cloudTech: ['Azure App Service'],
      externalUrl: 'https://moneymarket.com.au',
    ),
    ProjectItem(
      title: 'Automated CI/CD Deployment Pipelines',
      client: 'Australian Money Market (AMM)',
      category: 'Cloud & DevOps',
      description:
          'Set up and maintained weekly release pipelines across development, staging, and production environments in Azure DevOps.',
      milestones: [
        'Automated build and deployment steps, cutting manual release time and human error.',
        'Added clear staging sign-offs and reliable rollback paths before production releases.',
        'Supported steady weekly delivery across both the core CRM and Strata platforms.',
      ],
      frontendTech: [],
      backendTech: [],
      cloudTech: ['Azure DevOps', 'Azure Repos', 'Azure Pipelines'],
      externalUrl: 'https://moneymarket.com.au',
    ),
    ProjectItem(
      title: 'Cloud Reporting & Secure Delivery Services',
      client: 'Australian Money Market (AMM)',
      category: 'Back End & APIs',
      description:
          'Built standalone Azure Functions and Logic Apps to run heavy financial reporting jobs outside the main application.',
      milestones: [
        'Created scheduled jobs to generate reports from live production data without slowing client portals.',
        'Set up encrypted SFTP workflows for automated institutional file transfers.',
        'Built automated email delivery with audit logging for client statements and reports.',
      ],
      frontendTech: [],
      backendTech: ['.NET 7', 'C#'],
      cloudTech: ['Azure Logic Apps', 'Azure Functions'],
      externalUrl: 'https://moneymarket.com.au',
    ),
    ProjectItem(
      title: 'Real-Time Identity Verification Integration',
      client: 'DDH Graham Ltd',
      category: 'Back End & APIs',
      description:
          'Built multi-step client onboarding forms with live identity checks to catch fraud early and reduce manual compliance work.',
      milestones: [
        'Integrated the third-party Illion API to verify customer identity documents in real time.',
        'Simplified the application flow for new wealth management clients.',
        'Cut down manual back-office verification for the operations team.',
      ],
      frontendTech: ['Angular', 'TypeScript', 'Sass'],
      backendTech: ['.NET 7', 'C#', 'Illion API', 'Entity Framework'],
      cloudTech: ['Azure App Service'],
      externalUrl: 'https://mm.ddhgraham.com.au/',
    ),
    ProjectItem(
      title: 'Strata Platform Performance Optimisation',
      client: 'Australian Money Market (AMM)',
      category: 'Full Stack',
      description:
          'Maintained and tuned an investment and deposit platform used daily by body corporate and strata management organisations.',
      milestones: [
        'Tracked down and fixed complex reconciliation bugs and data mismatches.',
        'Tuned slow queries and transaction processing to stay responsive during peak banking hours.',
        'Kept uptime at 99.9% without disrupting daily banking operations.',
      ],
      frontendTech: ['Angular', 'TypeScript', 'Bootstrap'],
      backendTech: ['.NET 7', 'C#', 'Entity Framework', 'Azure SQL'],
      cloudTech: ['Azure App Service'],
      externalUrl: 'https://strata.moneymarket.com.au/',
    ),
    ProjectItem(
      title: 'Real-Time Geolocation Token System',
      client: 'Cameron Capital Group',
      category: 'Mobile & Flutter',
      description:
          'Built location-based discovery features for a mobile rewards app so users could find and collect digital tokens at real-world venues.',
      milestones: [
        'Wrote proximity queries in Cloud Firestore to load nearby tokens quickly.',
        'Tuned location updates to minimise battery drain while on the move.',
        'Built an interactive Google Maps view showing live token locations.',
      ],
      frontendTech: ['Flutter', 'Dart', 'Google Maps API'],
      backendTech: ['Cloud Firestore', 'Cloud Functions'],
      cloudTech: ['Google Cloud Platform'],
    ),
    ProjectItem(
      title: 'Cross-Platform Loyalty Rewards App',
      client: 'Cameron Capital Group',
      category: 'Mobile & Flutter',
      description:
          'Developed a mobile and web rewards app where members could claim perks and trade or gift digital tokens with friends.',
      milestones: [
        'Shipped a shared Flutter interface across iOS, Android, and web.',
        'Built user sign-in with Firebase Authentication alongside real-time in-app chat.',
        'Designed the Firestore data model to handle peer-to-peer token transfers safely.',
      ],
      frontendTech: ['Flutter', 'Dart', 'Custom Animations'],
      backendTech: ['Firebase Auth', 'Cloud Firestore'],
      cloudTech: ['Firebase Hosting'],
    ),
    ProjectItem(
      title: 'Legacy Database Optimisation & Sync Resolution',
      client: 'Brizbrain & Spine',
      category: 'Back End & APIs',
      description:
          'Investigated and fixed severe slowdowns in a specialist clinic portal caused by cross-database query bottlenecks.',
      milestones: [
        'Pinpointed slow SQL queries running across two separate MSSQL instances.',
        'Added targeted caching and asynchronous loading to remove page freezes.',
        'Made daily theatre and appointment scheduling noticeably faster for surgeons and clinic staff.',
      ],
      frontendTech: ['JavaScript', 'HTML5', 'CSS'],
      backendTech: ['PHP', 'Symfony', 'Doctrine ORM', 'MSSQL'],
      cloudTech: ['Apache', 'Ubuntu Linux'],
      externalUrl: 'https://www.brizbrain.com.au/',
    ),
    ProjectItem(
      title: 'High-Volume Workforce Roster Grid',
      client: 'The Access Group / Definitiv',
      category: 'Front End',
      description:
          'Built a responsive workforce rostering grid capable of rendering and editing thousands of shifts at once without browser lag.',
      milestones: [
        'Combined AG Grid with SvelteJS and TypeScript to keep scrolling and inline edits smooth.',
        'Handled complex shift validation rules and client-side state updates.',
        'Connected the grid cleanly to .NET 7 backend endpoints.',
      ],
      frontendTech: ['SvelteJS', 'AG Grid', 'TypeScript'],
      backendTech: ['.NET 7', 'C#'],
      cloudTech: ['Azure Cloud'],
      externalUrl: 'https://www.theaccessgroup.com/en-au/products/definitiv/',
    ),
    ProjectItem(
      title: 'Automated Employee Onboarding Workflows',
      client: 'The Access Group / Definitiv',
      category: 'Full Stack',
      description:
          'Created guided digital onboarding forms to replace manual paperwork and speed up HR data collection.',
      milestones: [
        'Built multi-step forms with clear field validation for tax, superannuation, and banking details.',
        'Automated backend checks before writing employee records to the core payroll database.',
        'Cut manual HR data entry time by roughly 40%.',
      ],
      frontendTech: ['SvelteJS', 'TypeScript', 'Razor'],
      backendTech: ['.NET 7', 'C#', 'Entity Framework', 'Azure SQL'],
      cloudTech: ['Azure DevOps'],
      externalUrl: 'https://www.theaccessgroup.com/en-au/products/definitiv/',
    ),
    ProjectItem(
      title: 'Core Web Vitals Optimisation & Theme Rebuild',
      client: 'Fork Force Australia',
      category: 'Front End',
      description:
          'Rebuilt the frontend and theme architecture of a 12-year-old commercial website to improve search rankings and page speed.',
      milestones: [
        'Replaced a bloated legacy WordPress theme without relying on heavy frontend libraries.',
        'Wrote clean PHP, semantic HTML, and vanilla JavaScript to keep page weight low.',
        'Delivered strong gains across Google Core Web Vitals and mobile load times.',
      ],
      frontendTech: ['CSS', 'Vanilla JavaScript', 'HTML5'],
      backendTech: ['PHP', 'WordPress Custom Theme', 'MySQL'],
      cloudTech: ['WP Engine', 'NGINX'],
    ),
    ProjectItem(
      title: 'Legacy Inventory & Website Integration',
      client: 'Fork Force Australia',
      category: 'Cloud & DevOps',
      description:
          'Connected an internal FileMaker Pro inventory system to public websites so stock listings stayed accurate automatically.',
      milestones: [
        'Synced FileMaker Pro equipment data directly with online product catalogues.',
        'Set up Zapier and REST API workflows to route customer enquiries to sales staff.',
        'Configured automated deployment pipelines on WP Engine.',
      ],
      frontendTech: [],
      backendTech: ['FileMaker Pro', 'REST APIs', 'PHP'],
      cloudTech: ['WP Engine', 'Zapier Automation'],
    ),
    ProjectItem(
      title: 'Headless CMS & Campaign Microsites',
      client: 'Fork Force Australia',
      category: 'Full Stack',
      description:
          'Built a suite of fast campaign microsites backed by headless CMS platforms so marketing teams could publish pages independently.',
      milestones: [
        'Built responsive sites with Next.js, React, TypeScript, and TailwindCSS.',
        'Connected Contentful and Prismic via GraphQL for structured content editing.',
        'Set up automated preview and production deployments on Vercel and Netlify.',
      ],
      frontendTech: ['Next.js', 'GatsbyJS', 'React', 'TypeScript', 'TailwindCSS'],
      backendTech: ['Contentful', 'Prismic', 'GraphQL'],
      cloudTech: ['Vercel', 'Netlify'],
    ),
    ProjectItem(
      title: 'Corporate Web Portal & Hosting',
      client: 'Flying Donkey IT',
      category: 'Full Stack',
      description:
          'Built and hosted a fast, responsive company web portal backed by .NET and AWS infrastructure.',
      milestones: [
        'Developed responsive page layouts and navigation in Angular 16.',
        'Built reusable UI components and subtle interface transitions.',
        'Managed hosting across AWS EC2, IIS, and Windows Server 2022.',
      ],
      frontendTech: ['Angular 16', 'TypeScript', 'Bootstrap', 'Sass'],
      backendTech: ['.NET 7', 'C#', 'Entity Framework'],
      cloudTech: ['AWS EC2', 'IIS', 'Windows Server 2022'],
      externalUrl: 'https://flyingdonkey.com.au/',
    ),
    ProjectItem(
      title: 'Marketing Analytics & Event Tracking',
      client: 'Flying Donkey IT',
      category: 'Front End',
      description:
          'Added structured analytics tracking across the website so the marketing team could measure conversions accurately.',
      milestones: [
        'Rolled out Google Tag Manager across key landing pages and enquiry flows.',
        'Configured custom event tracking for form submissions and user interactions.',
        'Gave the marketing team reliable conversion data to guide ad spend.',
      ],
      frontendTech: ['Angular 16', 'TypeScript', 'Google Tag Manager'],
      backendTech: [],
      cloudTech: [],
      externalUrl: 'https://flyingdonkey.com.au/',
    ),
  ];

  static const List<WorkExperienceItem> experiences = [
    WorkExperienceItem(
      role: 'Full Stack Developer (Freelance / Self-employed)',
      company: 'XAVROM Digital Solutions',
      period: '01/2021 – Present',
      summary:
          'Delivering end-to-end web, API, and mobile software projects for Australian businesses.',
      achievements: [
        'Design and build full-stack web applications, REST APIs (.NET and Symfony), and cross-platform Flutter apps.',
        'Set up cloud hosting, SQL databases, and automated CI/CD pipelines on Microsoft Azure.',
        'Rebuild slow legacy sites with a focus on usability and Core Web Vitals optimisation, lifting search visibility and customer enquiries.',
        'Ship iOS and Android apps backed by Flutter and Google Firebase.',
      ],
    ),
    WorkExperienceItem(
      role: 'Web Developer',
      company: 'Fork Force Australia',
      period: '05/2024 – 10/2024',
      summary:
          'Brought in as lead web developer to rebuild the main company website, maintain campaign microsites, and connect internal inventory tools.',
      achievements: [
        'Rebuilt a 12-year-old custom WordPress site from scratch using clean PHP, CSS, and vanilla JavaScript to keep load times fast.',
        'Automated deployments across Vercel and WP Engine, supported by Zapier integrations and PowerShell scripts.',
        'Built new features across Contentful, Prismic, and internal FileMaker Pro systems.',
      ],
    ),
    WorkExperienceItem(
      role: 'Full Stack Developer / DevOps Engineer',
      company: 'Flying Donkey IT',
      period: '04/2022 – 01/2024',
      summary:
          'Built full-stack web applications, managed Azure infrastructure, and ran CI/CD release pipelines for fintech, payroll, and healthcare clients.',
      achievements: [
        'Managed weekly production releases for financial services clients including Australian Money Market and DDH Graham Ltd.',
        'Built Azure DevOps build and release pipelines that cut manual deployment work and reduced release downtime.',
        'Implemented multi-factor authentication and identity verification flows to meet financial compliance requirements.',
        'Delivered production features across .NET 7, C#, Angular, React, Svelte, PHP, and Azure SQL.',
      ],
    ),
    WorkExperienceItem(
      role: 'Tertiary Teacher – ICT (Web & Database)',
      company: 'TAFE Queensland',
      period: '08/2021 – 04/2022',
      summary:
          'Taught Diploma-level web development and database design courses, supporting students moving into software careers.',
      achievements: [
        'Delivered classes across the Diploma of Database Design & Development, Diploma of Web Development, and Diploma of IT.',
        'Guided students through HTML, CSS, JavaScript, PHP, SQL, and normalised relational database design.',
        'Practised breaking down complex technical ideas into clear, practical lessons for people from all backgrounds.',
      ],
    ),
    WorkExperienceItem(
      role: 'Flutter Developer (Android / iOS / Web)',
      company: 'Cameron Capital Group',
      period: '01/2021 – 09/2021',
      summary:
          'Led the development of a real-time loyalty and rewards app across mobile and web using Flutter, Dart, and Google Firebase.',
      achievements: [
        'Built and shipped the cross-platform app for iOS, Android, and web from a single Flutter codebase.',
        'Designed Cloud Firestore schemas, real-time listeners, and location-based token discovery.',
        'Built custom UI animations, peer-to-peer token trading flows, and in-app chat.',
      ],
    ),
    WorkExperienceItem(
      role: 'Hardware Systems Technician',
      company: 'EB Games – Refurbishment Centre',
      period: '11/2012 – 02/2020',
      summary:
          'Spent eight years diagnosing board-level faults, reworking surface-mount components, and repairing high-volume consumer electronics.',
      achievements: [
        'Diagnosed and repaired thousands of consoles, phones, and tablets across PlayStation, Xbox, Nintendo, and Apple hardware.',
        'Built a patient, root-cause approach to fault-finding that carries directly into debugging complex software systems.',
        'Gained a practical grounding in computer hardware, memory, and low-level system behaviour.',
      ],
    ),
  ];

  static const List<EducationItem> education = [
    EducationItem(
      degree: 'Bachelor of Information Technology',
      institution: 'University of Southern Queensland',
      period: '06/2025 – Present (Final Year)',
      highlight: 'GPA: 6.58 / 7.0',
      details:
          'Majoring in Software Application Development. Four subjects remaining on a light two-subject trimester load, and available for full-time software engineering roles.',
    ),
    EducationItem(
      degree: 'Diploma of Database Design & Development',
      institution: 'TAFE Queensland',
      period: '01/2020 – 12/2020',
      highlight: 'Awarded Graduate of the Year',
      details:
          'Graduate of the year. Recognised for academic results, steady leadership in group projects, and helping classmates work through tough coursework.',
    ),
  ];

  static const List<TestimonialItem> testimonials = [
    TestimonialItem(
      author: 'Rachell Cliff',
      role: 'Cyber Security Consultant & Fellow Alumni',
      quote:
          'Phil is someone who always goes the extra mile to help others succeed. Not only was he a top performer in our class, but he was also incredibly generous with his time, assisting others with their assignments. Any company that hires Phil will gain a valuable asset—both professionally and personally.',
    ),
    TestimonialItem(
      author: 'John Perry',
      role: 'Tertiary Teacher & Software Engineer',
      quote:
          'Phil has a tenacity to go deep into problem domains that other developers would fear to tread. He has the focus to put an enormous amount of hours into technologies and frameworks that he knows will net efficiency gains for the long term. I highly recommend Phil.',
    ),
  ];
}
