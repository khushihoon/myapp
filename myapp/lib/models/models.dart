class Job {
  final String title;
  final String company;
  final String location;
  final String salary;
  final List<String> skills;
  final String type;
  final String icon;

  const Job({
    required this.title,
    required this.company,
    required this.location,
    required this.salary,
    required this.skills,
    required this.type,
    required this.icon,
  });
}

class Course {
  final String title;
  final String platform;
  final String price;
  final bool isFree;
  final String url;
  final String icon;

  const Course({
    required this.title,
    required this.platform,
    required this.price,
    required this.isFree,
    required this.url,
    required this.icon,
  });
}

class AiTool {
  final String name;
  final String description;
  final String url;
  final String category;

  const AiTool({
    required this.name,
    required this.description,
    required this.url,
    required this.category,
  });
}

class RoadmapStep {
  final int number;
  final String title;
  final String subtitle;
  final List<String> topics;
  bool isDone;

  RoadmapStep({
    required this.number,
    required this.title,
    required this.subtitle,
    required this.topics,
    this.isDone = false,
  });
}

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime time;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.time,
  });
}

// ────────────────────────────
//  Static Data
// ────────────────────────────

final List<Job> kJobs = [
  const Job(
    title: 'AI Engineer',
    company: 'OpenAI',
    location: 'Remote / USA',
    salary: '₹18–28 LPA',
    skills: ['Python', 'LLMs', 'PyTorch', 'API'],
    type: 'Full-time',
    icon: '🤖',
  ),
  const Job(
    title: 'Data Scientist',
    company: 'Google',
    location: 'Bengaluru, India',
    salary: '₹20–35 LPA',
    skills: ['Python', 'ML', 'SQL', 'TensorFlow'],
    type: 'Full-time',
    icon: '📊',
  ),
  const Job(
    title: 'ML Engineer',
    company: 'Microsoft',
    location: 'Hyderabad, India',
    salary: '₹15–22 LPA',
    skills: ['MLOps', 'Azure', 'Python', 'Docker'],
    type: 'Full-time',
    icon: '⚙️',
  ),
  const Job(
    title: 'NLP Engineer',
    company: 'Amazon',
    location: 'Pune, India',
    salary: '₹14–20 LPA',
    skills: ['BERT', 'Transformers', 'spaCy', 'Python'],
    type: 'Full-time',
    icon: '💬',
  ),
  const Job(
    title: 'Computer Vision Engineer',
    company: 'Flipkart',
    location: 'Bengaluru, India',
    salary: '₹12–18 LPA',
    skills: ['OpenCV', 'YOLO', 'CNN', 'PyTorch'],
    type: 'Full-time',
    icon: '👁️',
  ),
  const Job(
    title: 'Prompt Engineer',
    company: 'Anthropic',
    location: 'Remote',
    salary: '₹16–24 LPA',
    skills: ['LLMs', 'Prompting', 'Python', 'Eval'],
    type: 'Contract',
    icon: '✍️',
  ),
];

final List<Course> kCourses = [
  const Course(
    title: 'Machine Learning Specialization',
    platform: 'Coursera — Andrew Ng',
    price: 'Free to audit',
    isFree: true,
    url: 'https://www.coursera.org/specializations/machine-learning-introduction',
    icon: '🧠',
  ),
  const Course(
    title: 'Deep Learning with PyTorch',
    platform: 'Fast.ai',
    price: '100% Free',
    isFree: true,
    url: 'https://course.fast.ai',
    icon: '🔥',
  ),
  const Course(
    title: 'LLM Engineering & Prompt Design',
    platform: 'DeepLearning.AI',
    price: 'Free',
    isFree: true,
    url: 'https://www.deeplearning.ai/short-courses/',
    icon: '💡',
  ),
  const Course(
    title: 'Data Science Bootcamp',
    platform: 'Udemy — Jose Portilla',
    price: '₹499',
    isFree: false,
    url: 'https://www.udemy.com/course/python-for-data-science-and-machine-learning-bootcamp/',
    icon: '📈',
  ),
  const Course(
    title: 'Google ML Crash Course',
    platform: 'Google — Free',
    price: 'Free',
    isFree: true,
    url: 'https://developers.google.com/machine-learning/crash-course',
    icon: '🎯',
  ),
];

final List<AiTool> kAiTools = [
  const AiTool(
    name: 'ChatGPT',
    description: 'Conversational AI by OpenAI',
    url: 'https://chat.openai.com',
    category: 'LLM',
  ),
  const AiTool(
    name: 'Claude',
    description: 'AI assistant by Anthropic',
    url: 'https://claude.ai',
    category: 'LLM',
  ),
  const AiTool(
    name: 'Hugging Face',
    description: 'Open-source AI models hub',
    url: 'https://huggingface.co',
    category: 'Models',
  ),
  const AiTool(
    name: 'LangChain',
    description: 'Build LLM-powered apps fast',
    url: 'https://python.langchain.com',
    category: 'Framework',
  ),
  const AiTool(
    name: 'GitHub Copilot',
    description: 'AI pair programmer',
    url: 'https://github.com/features/copilot',
    category: 'Dev',
  ),
  const AiTool(
    name: 'Midjourney',
    description: 'AI image generation',
    url: 'https://midjourney.com',
    category: 'Image',
  ),
  const AiTool(
    name: 'Perplexity',
    description: 'AI-powered search engine',
    url: 'https://perplexity.ai',
    category: 'Search',
  ),
  const AiTool(
    name: 'Pinecone',
    description: 'Vector database for AI',
    url: 'https://pinecone.io',
    category: 'DB',
  ),
];

List<RoadmapStep> buildRoadmap() => [
      RoadmapStep(
        number: 1,
        title: 'Learn Python Basics',
        subtitle: 'The foundation of all AI work',
        topics: ['Variables & loops', 'Functions & OOP', 'Libraries: NumPy, Pandas'],
      ),
      RoadmapStep(
        number: 2,
        title: 'Mathematics for ML',
        subtitle: 'Essential math concepts',
        topics: ['Linear Algebra', 'Calculus', 'Probability & Statistics'],
      ),
      RoadmapStep(
        number: 3,
        title: 'Machine Learning',
        subtitle: 'Core ML algorithms',
        topics: ['Supervised Learning', 'Unsupervised Learning', 'scikit-learn'],
      ),
      RoadmapStep(
        number: 4,
        title: 'Deep Learning',
        subtitle: 'Neural network architectures',
        topics: ['Neural Networks', 'CNNs & RNNs', 'PyTorch / TensorFlow'],
      ),
      RoadmapStep(
        number: 5,
        title: 'Natural Language Processing',
        subtitle: 'Work with text and language',
        topics: ['Text Processing', 'Transformers', 'BERT, GPT fine-tuning'],
      ),
      RoadmapStep(
        number: 6,
        title: 'Build AI Projects',
        subtitle: 'Real portfolio projects',
        topics: ['Image Classifier', 'Chatbot', 'Recommendation System'],
      ),
      RoadmapStep(
        number: 7,
        title: 'Learn MLOps',
        subtitle: 'Deploy your models',
        topics: ['Docker & FastAPI', 'Cloud (AWS/GCP)', 'CI/CD for ML'],
      ),
      RoadmapStep(
        number: 8,
        title: 'Create Portfolio',
        subtitle: 'Show your work to employers',
        topics: ['GitHub profile', 'LinkedIn optimization', 'Resume writing'],
      ),
      RoadmapStep(
        number: 9,
        title: 'Apply for Jobs',
        subtitle: 'Land your first AI role',
        topics: ['Target companies', 'Interview prep', 'Negotiate salary'],
      ),
    ];
