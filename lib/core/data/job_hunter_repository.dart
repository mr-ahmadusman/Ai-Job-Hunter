import '../models/job_match.dart';

/// Abstraction layer for Job Hunter data so a real REST API client
/// can replace [MockJobHunterRepository] without changing UI or providers.
abstract class JobHunterRepository {
  List<JobMatch> fetchInitialJobs();
}

/// Realistic mock repository matching the Job Hunter Figma screens.
class MockJobHunterRepository implements JobHunterRepository {
  const MockJobHunterRepository();

  @override
  List<JobMatch> fetchInitialJobs() {
    return const [
      JobMatch(
        id: 'job_northstar_senior',
        company: 'Northstar Labs',
        role: 'Senior Full-Stack .NET Engineer',
        location: 'Pakistan',
        workMode: 'Remote',
        salary: 'USD 65k–85k',
        type: 'Full-time',
        level: 'Senior',
        postedAgo: '2h ago',
        email: 'careers@northstarlabs.example',
        source: 'Company careers',
        url: 'https://northstarlabs.example/careers/net',
        tags: ['C#', '.NET 8', 'React', 'Azure'],
        description:
            'Build features for a multi-tenant SaaS platform. Own .NET 8 APIs and React workflows, improve performance, and ship with a distributed engineering team.',
        status: JobMatchStatus.readyToDraft,
        matchStrength: MatchStrength.strong,
        coverLetter:
            "Dear Hiring Team,\n\nI'm applying for the .NET role on your team. Over six years, I've delivered ASP.NET Core APIs, React workflows, and cloud services that make complex products easier to use.\n\nI'd welcome a conversation about how my experience with C#, Azure, and distributed teams can support your roadmap.\n\nBest,\nJane Doe",
        emailBody:
            "Hello, I'd like to apply for the role. My CV is attached. I'm happy to share examples of my .NET and Azure work.",
      ),
      JobMatch(
        id: 'job_maple_api',
        company: 'Maple Systems',
        role: '.NET API Engineer',
        location: 'South Asia',
        workMode: 'Remote',
        salary: 'USD 48k–62k',
        type: 'Full-time',
        level: 'Mid-Senior',
        postedAgo: '5h ago',
        email: 'talent@maplesystems.example',
        source: 'Job board',
        url: 'https://maplesystems.example/jobs/dotnet-api',
        tags: ['C#', 'ASP.NET Core', 'SQL', 'Docker'],
        description:
            'Design reliable REST and GraphQL APIs serving fintech reporting pipelines. Collaborate with QA and DevOps teams to optimize SQL queries and CI/CD workflows.',
        status: JobMatchStatus.applyOnSite,
        matchStrength: MatchStrength.partial,
        coverLetter:
            "Dear Maple Systems Team,\n\nI'm excited to apply for the .NET API Engineer position. My background in C#, ASP.NET Core, and SQL reporting aligns directly with your platform's goals.\n\nI'd love to discuss how I can help scale your API services.\n\nBest,\nJane Doe",
        emailBody:
            "Hello Maple Systems team, please find my tailored CV attached for the .NET API Engineer role.",
      ),
      JobMatch(
        id: 'job_orbit_platform',
        company: 'Orbit Commerce',
        role: 'Azure Platform Engineer',
        location: 'Lahore',
        workMode: 'Hybrid',
        salary: 'PKR 450k–600k/mo',
        type: 'Full-time',
        level: 'Senior',
        postedAgo: '1d ago',
        email: 'jobs@orbitcommerce.example',
        source: 'Company careers',
        url: 'https://orbitcommerce.example/careers/azure-platform',
        tags: ['Azure', '.NET 8', 'Kubernetes', 'Terraform'],
        description:
            'Lead cloud infrastructure modernization on Azure for high-traffic commerce services. Drive observability, zero-downtime deployments, and developer tooling.',
        status: JobMatchStatus.checked,
        matchStrength: MatchStrength.strong,
        coverLetter:
            "Dear Orbit Commerce Team,\n\nI'm writing to express my interest in the Azure Platform Engineer role. I bring deep experience building resilient Azure and .NET 8 systems for growing engineering teams.\n\nBest,\nJane Doe",
        emailBody:
            "Hello, I'm applying for the Azure Platform Engineer opening at Orbit Commerce. My tailored CV is attached.",
      ),
      JobMatch(
        id: 'job_northstar_cloud',
        company: 'Northstar Labs',
        role: 'Cloud Backend Developer (.NET)',
        location: 'Worldwide',
        workMode: 'Remote',
        salary: 'USD 55k–72k',
        type: 'Contract',
        level: 'Senior',
        postedAgo: '2d ago',
        email: 'careers@northstarlabs.example',
        source: 'Company careers',
        url: 'https://northstarlabs.example/careers/cloud-backend',
        tags: ['C#', 'Azure Functions', 'SQL', 'Redis'],
        description:
            'Own event-driven microservices and background processing pipelines for real-time analytics dashboards across global regions.',
        status: JobMatchStatus.readyToDraft,
        matchStrength: MatchStrength.strong,
        coverLetter:
            "Dear Hiring Team,\n\nI'd love to contribute as a Cloud Backend Developer. My hands-on experience with C#, Azure Functions, and SQL lets me ship reliably from day one.\n\nBest,\nJane Doe",
        emailBody:
            "Hello, attached is my CV tailored for the Cloud Backend Developer (.NET) contract.",
      ),
      JobMatch(
        id: 'job_crescent_fs',
        company: 'Crescent Tech',
        role: 'Full-Stack Developer (C# / React)',
        location: 'Pakistan',
        workMode: 'Remote',
        salary: 'USD 42k–58k',
        type: 'Full-time',
        level: 'Mid-Level',
        postedAgo: '3d ago',
        email: 'hiring@crescenttech.example',
        source: 'Job board',
        url: 'https://crescenttech.example/careers/fullstack',
        tags: ['C#', 'React', 'TypeScript', '.NET 8'],
        description:
            'Build customer-facing SaaS workflows with clean TypeScript frontends backed by maintainable .NET 8 web APIs.',
        status: JobMatchStatus.applied,
        matchStrength: MatchStrength.strong,
        coverLetter:
            "Dear Crescent Tech Team,\n\nThank you for considering my application for the Full-Stack Developer role. I enjoy pairing clean React interfaces with resilient .NET APIs.\n\nBest,\nJane Doe",
        emailBody:
            "Hi team, I've submitted my application and attached my tailored CV for your review.",
      ),
      JobMatch(
        id: 'job_harbor_arch',
        company: 'Harbor Systems',
        role: '.NET Solutions Architect',
        location: 'South Asia',
        workMode: 'Remote',
        salary: 'USD 78k–96k',
        type: 'Full-time',
        level: 'Lead',
        postedAgo: '4d ago',
        email: 'careers@harborsystems.example',
        source: 'Company careers',
        url: 'https://harborsystems.example/careers/architect',
        tags: ['.NET 8', 'Azure', 'Microservices', 'SQL'],
        description:
            'Guide architectural decisions across enterprise SaaS modules, mentor backend engineers, and champion secure cloud design patterns.',
        status: JobMatchStatus.applied,
        matchStrength: MatchStrength.partial,
        coverLetter:
            "Dear Harbor Systems Team,\n\nI'm excited to apply for the .NET Solutions Architect opportunity. I bring six years of full-stack .NET delivery and Azure architecture experience.\n\nBest,\nJane Doe",
        emailBody:
            "Hello, please find my tailored CV attached for the .NET Solutions Architect role.",
      ),
    ];
  }
}
