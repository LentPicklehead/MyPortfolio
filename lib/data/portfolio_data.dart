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
      "I'm Phil Hope, a Full Stack Developer based in Brisbane. I specialize in designing and engineering high-performance, scalable web and mobile applications. With a foundation of 8 years in hardware systems and extensive experience in .NET, Angular, React, Flutter, and Azure, I build software that solves complex real-world problems.";

  static const String aboutMeFull =
      "My journey into technology began in hardware, where I spent 8 years as a hardware technician troubleshooting, repairing, and optimizing complex electronic architectures. That analytical discipline naturally transitioned into software engineering, where I architect end-to-end full stack solutions.\n\n"
      "Over the years, I've delivered mission-critical web platforms, banking-grade authentication systems, automated Azure CI/CD pipelines, and cross-platform Flutter applications. Beyond the terminal, I'm a proud father and husband who enjoys hiking, camping in the Australian outdoors, gaming, and exploring emerging open-source technologies.";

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
        'Jaspr',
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
        'Microsoft Azure',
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
      title: 'Australian Money Market - Bespoke CRM',
      client: 'Australian Money Market (AMM)',
      category: 'Full Stack',
      description:
          'A mission-critical Customer Relationship Management system handling high-value client transactions and Microsoft Exchange communication pipelines. Migrated from single virtual machine IIS hosting to modern Azure App Service and Azure SQL.',
      milestones: [
        'Managed weekly continuous deployments to dev, staging, and production using Azure DevOps pipelines.',
        'Designed cloud reporting micro-functions pulling live production data with automated SFTP and secure client email delivery.',
        'Architected infrastructure migration to Azure App Service and Azure SQL, significantly improving system uptime and scalability.',
      ],
      frontendTech: ['Angular', 'TypeScript', 'Sass', 'Bootstrap'],
      backendTech: ['.NET 7', 'C#', 'Entity Framework', 'Azure SQL'],
      cloudTech: ['Azure App Service', 'Azure Logic Apps', 'Azure DevOps'],
      externalUrl: 'https://moneymarket.com.au',
    ),
    ProjectItem(
      title: 'DDH Graham Ltd - Client & Admin Portal',
      client: 'DDH Graham Ltd',
      category: 'Enterprise Portals',
      description:
          'Engineered financial authentication systems and complex multi-stage onboarding forms with real-time identity validation using the Illion API for high-profile wealth management clients.',
      milestones: [
        'Designed banking-grade authentication, multi-factor SMS verification, and password recovery workflows.',
        'Integrated Illion API for real-time customer identity verification and fraud prevention.',
        'Coordinated release management and secure API routing via Azure API Management.',
      ],
      frontendTech: ['Angular', 'TypeScript', 'Sass', 'Bootstrap'],
      backendTech: ['.NET 7', 'C#', 'Entity Framework', 'Illion API', 'Azure SQL'],
      cloudTech: ['Azure App Service', 'Azure API Management', 'Azure Logic Apps'],
      externalUrl: 'https://mm.ddhgraham.com.au/',
    ),
    ProjectItem(
      title: 'AMM - Strata Platform',
      client: 'Australian Money Market (AMM)',
      category: 'Full Stack',
      description:
          'Key platform supporting investment and deposit operations for body corporate and strata management organizations. Delivered weekly platform updates and resolved mission-critical data discrepancies.',
      milestones: [
        'Drove continuous feature delivery across dev, staging, and production environments.',
        'Enhanced system reliability and transaction processing performance under heavy financial reporting loads.',
        'Maintained 99.9% uptime with zero disruption to daily bank operations.',
      ],
      frontendTech: ['Angular', 'TypeScript', 'Bootstrap', 'Sass'],
      backendTech: ['.NET 7', 'C#', 'Entity Framework', 'Azure SQL'],
      cloudTech: ['Azure App Service', 'Azure Logic Apps'],
      externalUrl: 'https://strata.moneymarket.com.au/',
    ),
    ProjectItem(
      title: 'Loyalty Rewards Mobile App',
      client: 'Cameron Capital Group',
      category: 'Mobile & Flutter',
      description:
          'Cross-platform mobile application engineered with Flutter and Firebase. Allowed users to collect in-store rewards tokens, redeem perks, and trade/gift assets to peers with real-time location mapping.',
      milestones: [
        'Built full cross-platform UI with Flutter and Dart for iOS, Android, and Web.',
        'Integrated Firebase Authentication, real-time Firestore database schema, and in-app messaging.',
        'Engineered geolocation queries for proximity token redemption with low battery consumption.',
      ],
      frontendTech: ['Flutter', 'Dart', 'Custom Animations'],
      backendTech: ['Firebase Auth', 'Cloud Firestore', 'Cloud Functions'],
      cloudTech: ['Google Cloud Platform', 'Firebase Hosting'],
    ),
    ProjectItem(
      title: 'Brizbrain & Spine - Doctor Portal',
      client: 'Brizbrain & Spine',
      category: 'Enterprise Portals',
      description:
          'Web application optimizing doctor workflows for managing complex patient records, surgical histories, and clinical appointments. Solved severe dual-database latency issues.',
      milestones: [
        'Identified and resolved bottleneck SQL queries querying two distinct SQL server instances simultaneously.',
        'Implemented optimized caching and asynchronous data retrieval with Symfony and Doctrine ORM.',
        'Enhanced clinical scheduling efficiency for surgeons and healthcare practitioners.',
      ],
      frontendTech: ['HTML5', 'Bootstrap', 'JavaScript', 'CSS'],
      backendTech: ['PHP', 'Symfony', 'Doctrine ORM', 'MSSQL'],
      cloudTech: ['Apache', 'Ubuntu Linux'],
      externalUrl: 'https://www.brizbrain.com.au/',
    ),
    ProjectItem(
      title: 'Definitiv - Workforce & Roster Management',
      client: 'The Access Group / Definitiv',
      category: 'Full Stack',
      description:
          'Payroll and workforce scheduling platform. Built interactive employee onboarding flows and high-performance interactive roster grid handling thousands of shift records in real time.',
      milestones: [
        'Leveraged AG Grid with SvelteJS and TypeScript for silky smooth interactive roster manipulation.',
        'Streamlined employee onboarding with automated validation reducing HR data entry time by 40%.',
        'Integrated with .NET 7 microservices backend.',
      ],
      frontendTech: ['SvelteJS', 'AG Grid', 'TypeScript', 'Razor'],
      backendTech: ['.NET 7', 'C#', 'Entity Framework', 'Azure SQL'],
      cloudTech: ['Azure Cloud', 'Azure DevOps'],
      externalUrl: 'https://www.theaccessgroup.com/en-au/products/definitiv/',
    ),
    ProjectItem(
      title: 'Fork Force Australia - Enterprise Web Revamp',
      client: 'Fork Force Australia',
      category: 'Full Stack',
      description:
          'Complete UI/UX and architectural overhaul of a 12-year-old enterprise platform. Built a custom lightweight WordPress theme using pure PHP and vanilla JavaScript for lightning performance.',
      milestones: [
        'Rebuilt legacy theme using zero heavy libraries, maximizing Google Core Web Vitals and SEO rankings.',
        'Architected continuous deployment pipeline utilizing WP Engine and automated Zapier API bridges.',
        'Integrated FileMaker Pro legacy inventory systems with web product catalogs.',
      ],
      frontendTech: ['Pure CSS', 'Vanilla JavaScript', 'HTML5', 'PHP'],
      backendTech: ['PHP', 'WordPress Custom Theme', 'FileMaker Pro', 'MySQL'],
      cloudTech: ['WP Engine', 'NGINX', 'Zapier Automation'],
    ),
    ProjectItem(
      title: 'Fork Force Mini-Sites & JAMstack Portals',
      client: 'Fork Force Australia',
      category: 'Cloud & DevOps',
      description:
          'Series of targeted JAMstack portals built with Next.js, Gatsby, and Headless CMS (Contentful & Prismic) backed by GraphQL and automated Vercel CI/CD pipelines.',
      milestones: [
        'Engineered dynamic landing experiences using Next.js, React, TailwindCSS, and Radix UI.',
        'Configured Headless CMS workflows with Contentful, Prismic, and GraphQL schema federation.',
        'Refactored quote request forms to capture structured analytics data and route leads into CRM.',
      ],
      frontendTech: ['Next.js', 'GatsbyJS', 'React', 'TypeScript', 'TailwindCSS'],
      backendTech: ['Contentful', 'Prismic', 'GraphQL'],
      cloudTech: ['Vercel', 'Netlify', 'Cloudflare'],
    ),
    ProjectItem(
      title: 'Flying Donkey IT - Web Experience & Analytics',
      client: 'Flying Donkey IT',
      category: 'Enterprise Portals',
      description:
          'Modern corporate web portal engineered with Angular 16, .NET 7, and advanced Google Tag Manager tracking capabilities to drive conversion and data-informed decision making.',
      milestones: [
        'Implemented modern responsive navigation flows and refined interactive animations.',
        'Integrated Google Tag Manager (GTAG) and customized event telemetry for marketing ad optimization.',
        'Maintained automated deployment routines on AWS EC2 and Windows Server 2022.',
      ],
      frontendTech: ['Angular 16', 'TypeScript', 'Bootstrap', 'Sass'],
      backendTech: ['.NET 7', 'C#', 'Entity Framework', 'Azure SQL'],
      cloudTech: ['AWS EC2', 'IIS', 'Windows Server 2022'],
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
      highlight: 'GPA: 6.56 / 7.0',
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
