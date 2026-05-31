Course.create([
    {
      :name => "CS50's Introduction to Computer Science",
      :writer => "David J. Malan (Harvard University)",
      :course_type => true,
      :description => "Harvard University's introduction to the intellectual enterprises of computer science and the art of programming. This is one of the world's most iconic online courses, taken by millions of learners with or without prior programming experience. Topics include computational thinking, abstraction, algorithms, data structures, encapsulation, resource management, security, software engineering, and web programming. Languages include C, Python, SQL, and JavaScript plus HTML and CSS. Problem sets are inspired by real-world domains of biology, cryptography, finance, forensics, and gaming. The course culminates in a final project of the student's own design.",
      :image => "https://pll.harvard.edu/sites/default/files/styles/header_banner/public/course/CS50x_pll.png",
      :link => "https://cs50.harvard.edu/x/"
    },
    {
      :name => "CS50's Introduction to Artificial Intelligence with Python",
      :writer => "David J. Malan & Brian Yu (Harvard University)",
      :course_type => true,
      :description => "An exploration of the concepts and algorithms at the foundation of modern artificial intelligence, diving into the ideas that give rise to technologies like game-playing engines, handwriting recognition, and machine translation. Through hands-on projects, students gain exposure to the theory behind graph search algorithms, classification, optimization, reinforcement learning, and other AI and machine learning topics as they incorporate them into their own Python programs. By course's end, students emerge with experience in libraries for machine learning as well as knowledge of AI principles that enable them to design intelligent systems of their own.",
      :image => "https://pll.harvard.edu/sites/default/files/styles/header_banner/public/course/CS50AI_pll.png",
      :link => "https://cs50.harvard.edu/ai/"
    },
    {
      :name => "Machine Learning Specialization",
      :writer => "Andrew Ng (DeepLearning.AI / Stanford)",
      :course_type => false,
      :description => "An updated and expanded version of Andrew Ng's pioneering Machine Learning course, rated 4.9 out of 5 and taken by over 4.8 million learners. This 3-course specialization covers the foundational concepts of supervised learning (linear regression, logistic regression, neural networks, decision trees), unsupervised learning (clustering, anomaly detection), and recommender systems. It also introduces best practices for building machine learning systems, including the latest techniques in deep learning and ML development. Hands-on labs use Python with NumPy and scikit-learn. An ideal starting point for anyone looking to break into the field of AI and machine learning.",
      :image => "https://d3njjcbhbojbot.cloudfront.net/api/utilities/v1/imageproxy/https://d15cw65ipctsrr.cloudfront.net/f5/f2a7f0a9e811e8b5d3e772b9f87f14/Logo_ML_Specialization.png",
      :link => "https://www.deeplearning.ai/courses/machine-learning-specialization/"
    },
    {
      :name => "Deep Learning Specialization",
      :writer => "Andrew Ng (DeepLearning.AI)",
      :course_type => false,
      :description => "A foundational program that will help you understand the capabilities, challenges, and consequences of deep learning and prepare you to participate in the development of leading-edge AI technology. Consisting of five courses, you will build and train deep neural networks, implement vectorized neural networks, identify architecture parameters, and apply deep learning to your applications. You will learn CNNs, RNNs, LSTMs, Adam, Dropout, BatchNorm, Xavier/He initialization, and more, and gain real-world experience through projects in healthcare, autonomous driving, sign language reading, music generation, and natural language processing.",
      :image => "https://d3njjcbhbojbot.cloudfront.net/api/utilities/v1/imageproxy/https://d15cw65ipctsrr.cloudfront.net/23/3eb060a05f11e8b1b3eb1ef72c4948/DeepLearning_Specialization_ProgramLogo.png",
      :link => "https://www.deeplearning.ai/courses/deep-learning-specialization/"
    },
    {
      :name => "AI for Everyone",
      :writer => "Andrew Ng (DeepLearning.AI)",
      :course_type => false,
      :description => "AI is not only for engineers. This non-technical course is designed for anyone who wants to understand what AI is, how it works, and how it is transforming society and industry. You will learn AI terminology, understand the workflow of machine learning and data science projects, and develop an AI strategy for your own organization. The course covers what today's AI can and cannot do, how to spot AI opportunities in your sector, and how to navigate the ethical and societal implications of AI. Taught by Andrew Ng, this is one of DeepLearning.AI's most accessible and popular offerings, perfect for business professionals, managers, and curious learners.",
      :image => "https://d3njjcbhbojbot.cloudfront.net/api/utilities/v1/imageproxy/https://d15cw65ipctsrr.cloudfront.net/94/f9b2c0a05e11e8b02b7d46f5fb4a27/AIforEveryone.png",
      :link => "https://www.deeplearning.ai/courses/ai-for-everyone/"
    },
    {
      :name => "Hugging Face LLM Course (NLP → LLM)",
      :writer => "Hugging Face Team",
      :course_type => true,
      :description => "A comprehensive, completely free course that teaches you about large language models and natural language processing using the Hugging Face ecosystem — Transformers, Datasets, Tokenizers, and Accelerate — as well as the Hugging Face Hub. Originally focused on NLP, the course has evolved to emphasize Large Language Models and covers everything from how Transformer models work to fine-tuning on custom datasets, sharing models on the Hub, building LLM-powered demos, and advanced topics like reasoning models. It is community-driven, without ads, and continuously updated to reflect the rapidly changing AI landscape.",
      :image => "https://huggingface.co/front/thumbnails/v2-2.png",
      :link => "https://huggingface.co/learn/llm-course/en/chapter1/1"
    },
    {
      :name => "Hugging Face AI Agents Course",
      :writer => "Hugging Face Team",
      :course_type => true,
      :description => "An interactive, certified course that guides you through building and deploying your own AI agents using Hugging Face's smolagents framework. Over 100,000 students registered for this course, which covers the full lifecycle of agentic AI: how agents reason and plan, tool use, coding agents that generate and execute Python independently, multi-agent orchestration for complex workflows, web browsing capabilities, and deployment with proper security and sandboxing. Each unit includes live sessions, written material, and interactive quizzes. By the end, you will be able to design and ship autonomous AI systems for real-world tasks.",
      :image => "https://huggingface.co/datasets/agents-course/course-images/resolve/main/en/unit0/thumbnail.jpg",
      :link => "https://huggingface.co/learn/agents-course/en/unit0/introduction"
    },
    {
      :name => "Claude AI and Prompting for Everyone",
      :writer => "Edureka (Anthropic-partnered, on Coursera)",
      :course_type => false,
      :description => "An introductory course that teaches you how to interact with Claude, Anthropic's AI assistant, effectively through clear, structured, and responsible prompting. Designed for learners new to Claude or those who want to improve the quality of their AI interactions, the course focuses on understanding how Claude interprets instructions, applies safety principles, and generates responses across a wide range of tasks. It covers core prompt engineering strategies, responsible AI use, and practical exercises graded by AI. This course is part of the Mastering Claude AI: Prompting, APIs, RAG, and MCP Specialization, making it an ideal first step in a deeper learning journey with Claude.",
      :image => "https://d3njjcbhbojbot.cloudfront.net/api/utilities/v1/imageproxy/https://s3.amazonaws.com/coursera_assets/meta_images/generated/XDP/XDP~COURSE!~claude-ai-and-prompting-for-everyone/XDP~COURSE!~claude-ai-and-prompting-for-everyone.jpeg",
      :link => "https://www.coursera.org/learn/claude-ai-and-prompting-for-everyone"
    },
    {
      :name => "Agentic AI and AI Agents for Leaders",
      :writer => "Andrew Ng (DeepLearning.AI)",
      :course_type => false,
      :description => "Taught personally by Andrew Ng, this course covers how to build agentic AI systems that take action through iterative, multi-step workflows — one of the most important emerging skills in applied AI as of 2025. You will learn the core agentic design patterns (reflection, tool use, planning, multi-agent collaboration), understand how to orchestrate teams of AI agents, and explore real-world use cases from coding to research automation. The course bridges the gap between conceptual AI strategy and hands-on implementation, making it valuable for both technical developers and non-technical leaders who need to understand and direct AI-powered teams and products.",
      :image => "https://d3njjcbhbojbot.cloudfront.net/api/utilities/v1/imageproxy/https://d15cw65ipctsrr.cloudfront.net/3a/2e3420e1ab11ef8b12e9e5f4b1f1e7/AgenticAI.png",
      :link => "https://www.deeplearning.ai/courses/agentic-ai-and-ai-agents-for-leaders/"
    },
    {
      :name => "CS50's Web Programming with Python and JavaScript",
      :writer => "Brian Yu (Harvard University / CS50)",
      :course_type => true,
      :description => "A continuation of CS50x that dives deeper into the design and implementation of web applications using Python, JavaScript, and SQL with frameworks including Django, React, and Bootstrap. Topics include database design, scalability, security, and user experience. Through hands-on projects, students build and deploy dynamic websites and web applications, gaining real-world experience across the full stack. By the end of the course, students are equipped to design and deploy web applications independently, having gained experience with technologies used widely in industry today.",
      :image => "https://pll.harvard.edu/sites/default/files/styles/header_banner/public/course/CS50W_pll.png",
      :link => "https://cs50.harvard.edu/web/"
    },
  ]);