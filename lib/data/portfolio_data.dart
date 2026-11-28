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
      "Hi! I'm Phil Hope, a Brisbane-based Full Stack Developer who loves turning messy, real-world problems into smooth web and mobile apps. Before diving deep into the software world, I spent 8 years working diagnosing and repairing hardware systems, which means I care just as much about what’s happening under the hood as I do about the pixels on the screen. Whether I’m building backends in .NET and Azure or crafting interfaces with Flutter, Angular, and React, I’m all about building things that are fast, scalable, and genuinely enjoyable to use";

  static const String aboutMeFull =
      "My path into technology started with a screwdriver and a multimeter. For 8 years, I worked as a hardware technician diagnosing faults, repairing motherboards, and trouble-shooting complex electronics. Inventively, that love for getting tinkering and problem solving led me drew me into software engineering, where I bring that same analytical curiosity to building complete, end-to-end full stack applications.\n\n"
      "Fast-forward to today, and I’ve helped build everything from mission-critical web platforms and banking-grade authentication systems to automated Azure CI/CD pipelines and cross-platform Flutter apps. When my laptop closes, I’m a lucky husband and proud dad. To mix it up, I am usually found out on a hiking trail or camping in the Australian outdoors, gaming, or pushing my PC to the brink while running the latest LLM's locally.";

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
        'Database Optimization',
      ],
    ),
  ];

  static const List<ProjectItem> projects = [
    ProjectItem(
      title: 'Azure Infrastructure & Database Migration',
      client: 'Australian Money Market (AMM)',
      category: 'Cloud & DevOps',
      description:
          'Helped plan and execute the migration of a mission-critical CRM system from a single virtual machine IIS hosting to a modern Azure App Service and Azure SQL Server.',
      milestones: [
        'Migrated legacy on-premise databases and applications to Azure Cloud.',
        'Significantly improved system uptime, scalability, and disaster recovery.',
        'Ensured zero data loss during high-value financial transaction periods.',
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
          'Designed and managed weekly continuous deployment workflows across development, staging, and production environments using Azure DevOps.',
      milestones: [
        'Automated build and release pipelines, reducing manual deployment time and errors.',
        'Implemented rigorous staging approvals and rollback strategies.',
        'Drove continuous feature delivery for both core CRM and Strata platforms.',
      ],
      frontendTech: [],
      backendTech: [],
      cloudTech: ['Azure DevOps', 'Azure Repos', 'Azure Pipelines'],
      externalUrl: 'https://moneymarket.com.au',
    ),
    ProjectItem(
      title: 'Cloud Reporting & Secure Delivery Microservices',
      client: 'Australian Money Market (AMM)',
      category: 'Back End & APIs',
      description:
          'Developed independent cloud micro-functions to handle heavy financial reporting loads without impacting core system performance.',
      milestones: [
        'Built automated services pulling live production data.',
        'Engineered secure SFTP pipelines for automated data transfer.',
        'Implemented secure, automated client email delivery systems.',
      ],
      frontendTech: [],
      backendTech: ['.NET 7', 'C#'],
      cloudTech: ['Azure Logic Apps', 'Azure Functions'],
      externalUrl: 'https://moneymarket.com.au',
    ),
    ProjectItem(
      title: 'Banking-Grade Authentication & Security',
      client: 'DDH Graham Ltd',
      category: 'Security & Auth',
      description:
          'Engineered highly secure authentication systems for a wealth management client portal, ensuring strict financial compliance.',
      milestones: [
        'Designed multi-factor SMS verification workflows.',
        'Implemented robust password recovery and session management.',
        'Coordinated secure API routing and policy enforcement via Azure API Management.',
      ],
      frontendTech: ['Angular', 'TypeScript'],
      backendTech: ['.NET 7', 'C#', 'Identity Server'],
      cloudTech: ['Azure App Service', 'Azure API Management'],
      externalUrl: 'https://mm.ddhgraham.com.au/',
    ),
    ProjectItem(
      title: 'Real-Time Identity Verification Integration',
      client: 'DDH Graham Ltd',
      category: 'Back End & APIs',
      description:
          'Built complex multi-stage onboarding forms incorporating real-time customer identity validation to prevent fraud.',
      milestones: [
        'Integrated third-party Illion API for live identity checks.',
        'Streamlined the onboarding process for high-profile wealth management clients.',
        'Reduced manual administrative verification overhead.',
      ],
      frontendTech: ['Angular', 'TypeScript', 'Sass'],
      backendTech: ['.NET 7', 'C#', 'Illion API', 'Entity Framework'],
      cloudTech: ['Azure App Service'],
      externalUrl: 'https://mm.ddhgraham.com.au/',
    ),
    ProjectItem(
      title: 'Strata Platform Performance Optimization',
      client: 'Australian Money Market (AMM)',
      category: 'Full Stack',
      description:
          'Maintained and optimized a key platform supporting investment and deposit operations for body corporate and strata management organizations.',
      milestones: [
        'Resolved mission-critical data discrepancies and bugs.',
        'Enhanced transaction processing performance under heavy loads.',
        'Maintained 99.9% uptime with zero disruption to daily bank operations.',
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
          'Engineered complex proximity-based queries for a loyalty rewards application, allowing users to discover and collect tokens in the physical world.',
      milestones: [
        'Implemented efficient geolocation queries with Firestore.',
        'Optimized location tracking for minimal battery consumption.',
        'Built real-time mapping UI rendering interactive tokens.',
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
          'Developed a complete mobile application allowing users to redeem perks, and trade or gift digital assets to peers.',
      milestones: [
        'Built full cross-platform UI for iOS, Android, and Web.',
        'Integrated Firebase Authentication and in-app messaging.',
        'Designed scalable NoSQL database schema for real-time asset trading.',
      ],
      frontendTech: ['Flutter', 'Dart', 'Custom Animations'],
      backendTech: ['Firebase Auth', 'Cloud Firestore'],
      cloudTech: ['Firebase Hosting'],
    ),
    ProjectItem(
      title: 'Legacy Database Optimization & Sync Resolution',
      client: 'Brizbrain & Spine',
      category: 'Back End & APIs',
      description:
          'Diagnosed and resolved severe latency issues in a doctor portal caused by inefficient queries across dual databases.',
      milestones: [
        'Identified bottleneck SQL queries spanning two distinct SQL server instances.',
        'Implemented optimized caching and asynchronous data retrieval.',
        'Greatly enhanced clinical scheduling efficiency for surgeons.',
      ],
      frontendTech: ['JavaScript', 'HTML5', 'CSS'],
      backendTech: ['PHP', 'Symfony', 'Doctrine ORM', 'MSSQL'],
      cloudTech: ['Apache', 'Ubuntu Linux'],
      externalUrl: 'https://www.brizbrain.com.au/',
    ),
    ProjectItem(
      title: 'High-Performance Interactive Roster Grid',
      client: 'The Access Group / Definitiv',
      category: 'Front End',
      description:
          'Engineered a highly responsive workforce scheduling grid capable of handling thousands of shift records simultaneously without UI lag.',
      milestones: [
        'Leveraged AG Grid with SvelteJS and TypeScript for silky smooth manipulation.',
        'Implemented complex data binding and state management.',
        'Integrated seamlessly with .NET 7 microservices backend.',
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
          'Built comprehensive and interactive employee onboarding flows to streamline HR data collection.',
      milestones: [
        'Designed complex multi-step validation forms.',
        'Automated data verification processes.',
        'Reduced HR manual data entry time by approximately 40%.',
      ],
      frontendTech: ['SvelteJS', 'TypeScript', 'Razor'],
      backendTech: ['.NET 7', 'C#', 'Entity Framework', 'Azure SQL'],
      cloudTech: ['Azure DevOps'],
      externalUrl: 'https://www.theaccessgroup.com/en-au/products/definitiv/',
    ),
    ProjectItem(
      title: 'Core Web Vitals Optimization & Theme Rebuild',
      client: 'Fork Force Australia',
      category: 'Front End',
      description:
          'Executed a complete UI/UX and architectural overhaul of a 12-year-old enterprise platform to maximize SEO and performance metrics.',
      milestones: [
        'Rebuilt legacy WordPress theme using zero heavy libraries.',
        'Utilized pure PHP and vanilla JavaScript for lightning-fast load times.',
        'Achieved significant improvements in Google Core Web Vitals.',
      ],
      frontendTech: ['CSS', 'Vanilla JavaScript', 'HTML5'],
      backendTech: ['PHP', 'WordPress Custom Theme', 'MySQL'],
      cloudTech: ['WP Engine', 'NGINX'],
    ),
    ProjectItem(
      title: 'Legacy System API Integration Pipeline',
      client: 'Fork Force Australia',
      category: 'Cloud & DevOps',
      description:
          'Architected an automated bridge between modern web properties and legacy internal inventory systems.',
      milestones: [
        'Integrated FileMaker Pro inventory systems with online web product catalogs.',
        'Configured automated Zapier API bridges for lead and data routing.',
        'Designed continuous deployment pipelines on WP Engine.',
      ],
      frontendTech: [],
      backendTech: ['FileMaker Pro', 'REST APIs', 'PHP'],
      cloudTech: ['WP Engine', 'Zapier Automation'],
    ),
    ProjectItem(
      title: 'Headless CMS & JAMstack Portals',
      client: 'Fork Force Australia',
      category: 'Full Stack',
      description:
          'Developed a series of targeted, high-performance JAMstack mini-sites backed by Headless CMS architectures.',
      milestones: [
        'Engineered dynamic landing experiences using Next.js, React, and TailwindCSS.',
        'Configured Headless CMS workflows with Contentful, Prismic, and GraphQL.',
        'Automated deployments via Vercel CI/CD pipelines.',
      ],
      frontendTech: ['Next.js', 'GatsbyJS', 'React', 'TypeScript', 'TailwindCSS'],
      backendTech: ['Contentful', 'Prismic', 'GraphQL'],
      cloudTech: ['Vercel', 'Netlify'],
    ),
    ProjectItem(
      title: 'Corporate Web Portal Engineering',
      client: 'Flying Donkey IT',
      category: 'Full Stack',
      description:
          'Engineered a modern corporate web portal focused on seamless user experience and performance.',
      milestones: [
        'Built responsive navigation flows using Angular 16.',
        'Refined interactive UI animations and components.',
        'Maintained underlying AWS EC2 and Windows Server infrastructure.',
      ],
      frontendTech: ['Angular 16', 'TypeScript', 'Bootstrap', 'Sass'],
      backendTech: ['.NET 7', 'C#', 'Entity Framework'],
      cloudTech: ['AWS EC2', 'IIS', 'Windows Server 2022'],
      externalUrl: 'https://flyingdonkey.com.au/',
    ),
    ProjectItem(
      title: 'Marketing Analytics & Telemetry Integration',
      client: 'Flying Donkey IT',
      category: 'Front End',
      description:
          'Implemented advanced tracking capabilities to drive conversion rates and enable data-informed decision making.',
      milestones: [
        'Integrated Google Tag Manager (GTAG) across the portal.',
        'Customized event telemetry for specific user interactions.',
        'Enabled marketing teams to accurately optimize ad spend based on structured data.',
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
          'Providing end-to-end full-stack web and cross-platform software engineering services to business clients across Australia.',
      achievements: [
        'Architect and deliver end-to-end web applications, custom REST APIs (.NET / Symfony), and mobile apps (Flutter).',
        'Implement cloud infrastructure and automated CI/CD pipelines on Microsoft Azure.',
        'Lead UI/UX redesigns and Core Web Vitals optimization, resulting in marked increases in client engagement.',
        'Deliver cross-platform mobile apps for iOS and Android with Flutter and Firebase backends.',
      ],
    ),
    WorkExperienceItem(
      role: 'Web Developer',
      company: 'Fork Force Australia',
      period: '05/2024 – 10/2024',
      summary:
          'Recruited as principal web developer to oversee dynamic web architectures, JAMstack mini-sites, and a complete rebuild of the core company digital presence.',
      achievements: [
        'Revamped 12-year-old custom WordPress infrastructure using clean PHP, pure CSS, and vanilla JavaScript for minimal footprint.',
        'Architected automated deployment workflows on Vercel and WP Engine, integrating Zapier and custom PowerShell automation.',
        'Engineered features across headless CMS solutions including Contentful, Prismic, and FileMaker Pro.',
      ],
    ),
    WorkExperienceItem(
      role: 'Full Stack Developer / DevOps Engineer',
      company: 'Flying Donkey IT',
      period: '04/2022 – 01/2024',
      summary:
          'Designed Azure Cloud infrastructure, deployed CI/CD pipelines, and developed full-stack solutions for enterprise fintech and healthcare clients.',
      achievements: [
        'Coordinated release management for premier banking clients including Australian Money Market and DDH Graham Ltd.',
        'Built automated Azure DevOps deployment pipelines reducing manual deployment effort and minimizing downtime.',
        'Developed robust, multi-factor authentication systems tailored for banking compliance.',
        'Engineered and scaled web applications across .NET 7, C#, Angular, React, Svelte, PHP, and Azure SQL.',
      ],
    ),
    WorkExperienceItem(
      role: 'Tertiary Teacher - ICT (Web & Database)',
      company: 'TAFE Queensland',
      period: '08/2021 – 04/2022',
      summary:
          'Delivered Diploma-level software and web engineering courses, mentoring future developers in foundational and advanced computer science topics.',
      achievements: [
        'Instructed Diploma of Database Design & Development, Diploma of Web Development, and Diploma of IT.',
        'Mentored students in full-stack programming (HTML, CSS, JavaScript, PHP, SQL) and normalized relational database design.',
        'Honed exceptional communication skills breaking down deep architectural concepts for diverse audiences.',
      ],
    ),
    WorkExperienceItem(
      role: 'Flutter Developer (Android / iOS / Web)',
      company: 'Cameron Capital Group',
      period: '01/2021 – 09/2021',
      summary:
          'Spearheaded development of a real-time loyalty rewards mobile application using Flutter, Dart, and Google Firebase.',
      achievements: [
        'Built complete cross-platform application with Flutter and Google Firebase.',
        'Implemented Firestore NoSQL schemas, real-time queries, and geolocation token distribution.',
        'Created custom animations, token trading flows, and in-app chat systems.',
      ],
    ),
    WorkExperienceItem(
      role: 'Hardware Systems Technician',
      company: 'EB Games - Refurbishment Center',
      period: '11/2012 – 02/2020',
      summary:
          '8 years of deep hardware-level diagnostics, component rework, and root-cause troubleshooting across high-volume consumer electronics.',
      achievements: [
        'Repaired and refurbished thousands of complex micro-electronic devices (PlayStation, Xbox, Nintendo, iPad, iPhone).',
        'Cultivated methodical problem-solving and analytical instincts that seamlessly translate into software debugging and optimization.',
        'Developed comprehensive understanding of physical computer architecture and low-level system constraints.',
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
          'Majoring in Software Application Development. Only 4 subjects remaining before graduation with a light 2-subject trimester load, actively seeking full-time opportunities.',
    ),
    EducationItem(
      degree: 'Diploma of Database Design & Development',
      institution: 'TAFE Queensland',
      period: '01/2020 – 12/2020',
      highlight: 'Awarded Graduate of the Year',
      details:
          'Graduated at the top of the cohort. Recognized for academic excellence, leadership, and generous mentorship of classmates.',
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
