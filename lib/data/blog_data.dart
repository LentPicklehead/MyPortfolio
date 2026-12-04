import 'blog_posts_part1.dart';
import 'blog_posts_part2.dart';

class BlogSection {
  final String? heading;
  final List<String> paragraphs;

  const BlogSection({
    this.heading,
    required this.paragraphs,
  });
}

class BlogLink {
  final String label;
  final String url;

  const BlogLink({
    required this.label,
    required this.url,
  });
}

class BlogInfographicItem {
  final String label;
  final String detail;

  const BlogInfographicItem({
    required this.label,
    required this.detail,
  });
}

class BlogPost {
  final String id;
  final String title;
  final String category;
  final List<String> tags;
  final String publishedDate;
  final String readTime;
  final String blurb;
  final String imageAsset;
  final String imageAlt;
  final List<BlogSection> sections;
  final String infographicTitle;
  final List<BlogInfographicItem> infographicItems;
  final List<BlogLink> relatedLinks;
  final List<String> references;

  const BlogPost({
    required this.id,
    required this.title,
    required this.category,
    required this.tags,
    required this.publishedDate,
    required this.readTime,
    required this.blurb,
    required this.imageAsset,
    required this.imageAlt,
    required this.sections,
    required this.infographicTitle,
    required this.infographicItems,
    this.relatedLinks = const [],
    this.references = const [],
  });
}

class BlogData {
  static const List<String> categories = [
    'All',
    'Professional Identity',
    'Skills & Growth',
    'ICT & AI Trends',
    'Project Case Studies',
    'Wellbeing & Career',
  ];

  static const List<String> allTags = [
    'Architecture',
    'Azure & Cloud',
    'AI & LLMs',
    'Security',
    'DevOps & CI/CD',
    'Performance',
    'Flutter & Mobile',
    '.NET & SQL',
    'Web Standards',
    'Communication',
    'Career Growth',
    'Resilience',
    'Debugging',
    'Fintech',
  ];

  static const String aiImageDisclosure =
      'Visual Note: Header illustrations in Dev Diary were generated with AI image tools to give each post a consistent visual theme. Every article, project reflection, and opinion is written by me.';

  static const List<BlogPost> posts = [
    ...blogPostsPart1,
    ...blogPostsPart2,
  ];
}
