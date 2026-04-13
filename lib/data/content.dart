import '../models/models.dart';

// ─── FLASHCARDS ────────────────────────────────────────────────────────────────

const List<Flashcard> flashcards = [
  // Chapter 01 – SOC Concepts
  Flashcard(
    front: 'What is a SOC?',
    back: 'A Security Operations Center (SOC) is a team dedicated to real-time security monitoring across an organization\'s IT infrastructure — applications, networks, devices, and cloud environments.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  Flashcard(
    front: 'What are the 4 SOC Objectives?',
    back: '1. Threat Identification – establish threat intelligence approach\n2. Exposure & Validation – assess network exposure to attacks\n3. Monitoring & Detection – detect active and potential threats\n4. Response – consider impact avoidance and recovery',
    chapter: 'Ch01 – SOC Concepts',
  ),
  Flashcard(
    front: 'What is CTEM?',
    back: 'Continuous Threat Exposure Management — a methodology for scoping, discovering, prioritizing, validating, and mobilizing resources to manage threat exposure in the network.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  Flashcard(
    front: 'SOC Tier 1 Role',
    back: 'Security Analyst — performs initial triage of alerts. The first line of monitoring and incident identification.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  Flashcard(
    front: 'SOC Tier 2 Role',
    back: 'Incident Responder — investigates escalated alerts in more depth and leads the response to confirmed incidents.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  Flashcard(
    front: 'SOC Tier 3 Role',
    back: 'Threat Hunter — proactively hunts for complex and advanced threats that evade automated detection.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  Flashcard(
    front: 'What does the SOC Engineer do?',
    back: 'Maintains the SIEM, SOAR, and other SOC tools. Designs and scales the SOC infrastructure for the organization\'s future growth.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  Flashcard(
    front: 'What does the Threat Intelligence Team do?',
    back: 'Ingests and curates threat feeds such as IOCs (Indicators of Compromise), TTPs (Tactics, Techniques, and Procedures), and data from ISACs and other external sources.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  Flashcard(
    front: 'What is FortiAnalyzer\'s role in a SOC?',
    back: 'FortiAnalyzer acts as a unified data lake — ingesting and storing logs from Fortinet and third-party devices. It provides SIEM, SOAR, XDR, native threat intelligence (FortiGuard Labs), and FortiAI assistance.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  Flashcard(
    front: 'What is the SOC Automation Content Pack?',
    back: 'A FortiGuard-distributed package containing detection rules, playbooks, compliance mappings, report templates, connectors, and log parsers. Requires a separate Security Automation Service license.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  Flashcard(
    front: 'What is a Security Fabric?',
    back: 'Fortinet\'s integrated security architecture that connects multiple Fortinet devices (FortiGate, FortiClient, FortiSandbox, etc.) to share threat intelligence and coordinate responses.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  Flashcard(
    front: 'How does Security Fabric Logging work?',
    back: 'The first FortiGate in the fabric that handles a session logs it — preventing duplicate traffic logs. UTM and traffic logs are correlated by FortiAnalyzer. Exception: if upstream FortiGate performs NAT, an additional log is generated.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  Flashcard(
    front: 'FortiAnalyzer Fabric — Supervisor role',
    back: 'One per FortiAnalyzer Fabric. Acts as the root device. Provides centralized viewing of devices, incidents, and events across all member FortiAnalyzers via API. HA is NOT supported on the supervisor.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  Flashcard(
    front: 'FortiAnalyzer Fabric — Member role',
    back: 'A FortiAnalyzer that sends information to the supervisor. Members retain full analyzer functionality. Members must be in Analyzer mode (not Collector mode).',
    chapter: 'Ch01 – SOC Concepts',
  ),
  Flashcard(
    front: 'FortiAnalyzer Operating Mode: Analyzer',
    back: 'Default mode. Acts as a central log aggregator for logging devices or collector-mode FortiAnalyzers. Supports full feature set: FortiView, Reports, Incidents & Events, etc.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  Flashcard(
    front: 'FortiAnalyzer Operating Mode: Collector',
    back: 'Collects logs from multiple devices and forwards them to a FortiAnalyzer in Analyzer mode. Used for archiving only — no event management, reporting, or analytics. SQL database disabled by default.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  Flashcard(
    front: 'What are ADOMs?',
    back: 'Administrative Domains — group devices for administrators to monitor and manage. Used to divide device administration, restrict access, and manage data policies and disk space per domain. Not enabled by default.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  Flashcard(
    front: 'How do you change FortiAnalyzer operating mode?',
    back: 'In the GUI: Dashboard > System Information widget > Operation Mode toggle (Analyzer/Collector). Changes take effect immediately with no restart required.',
    chapter: 'Ch01 – SOC Concepts',
  ),

  // Chapter 02 – Log Data Flow
  Flashcard(
    front: 'What are the 5 purposes of logs?',
    back: '1. Record network information\n2. Troubleshoot ongoing issues\n3. Determine load and establish baselines\n4. Track service use\n5. Support incident response and forensic analysis',
    chapter: 'Ch02 – Log Data Flow',
  ),
  Flashcard(
    front: 'Log compliance regulations (examples)',
    back: 'HIPAA (healthcare), SOX (financial), GDPR (EU data privacy). Security frameworks: NIST Cybersecurity Framework, ISO 27001/27002.',
    chapter: 'Ch02 – Log Data Flow',
  ),
  Flashcard(
    front: 'Log File Workflow — Phase 1 (Active)',
    back: 'Logs received from registered devices are decompressed and saved in a .log file on disk. No immediate analytic support.',
    chapter: 'Ch02 – Log Data Flow',
  ),
  Flashcard(
    front: 'Log File Workflow — Phase 2 (Analytics)',
    back: 'Logs added to the ClickHouse database and indexed. Considered ONLINE — offers immediate analytic support.',
    chapter: 'Ch02 – Log Data Flow',
  ),
  Flashcard(
    front: 'Log File Workflow — Phase 3 (Archive)',
    back: 'Log file rolled over, compressed with .gz extension. Considered OFFLINE — no immediate analytic support. ADOM data policy dictates retention.',
    chapter: 'Ch02 – Log Data Flow',
  ),
  Flashcard(
    front: 'What are Analytics Logs?',
    back: 'Logs in the indexed (Phase 2) state stored in the SQL/ClickHouse database. They are "online" and support immediate querying and analysis.',
    chapter: 'Ch02 – Log Data Flow',
  ),
  Flashcard(
    front: 'What are Archive Logs?',
    back: 'Logs that have been rolled over and compressed (.gz). They are "offline" — not immediately available for analytics. They count toward archive quota and retention limits.',
    chapter: 'Ch02 – Log Data Flow',
  ),
  Flashcard(
    front: 'What is Log Normalization?',
    back: 'The process of transforming disparate log entries from different devices into a standardized, structured format with consistent field names (e.g., hostname, device_name, host → host_name).',
    chapter: 'Ch02 – Log Data Flow',
  ),
  Flashcard(
    front: 'What are Log Parsers?',
    back: 'Rule sets that translate logs from various sources into a common format. They identify and extract key fields from logs and map them to standard field names. If no matching parser exists, FortiAnalyzer uses the generic syslog parser.',
    chapter: 'Ch02 – Log Data Flow',
  ),
  Flashcard(
    front: 'FortiGate Log Types',
    back: 'Three types:\n1. Traffic logs – sessions traversing the firewall\n2. Security (UTM) logs – web filter, IPS, antivirus events\n3. Event logs – system and firewall operations',
    chapter: 'Ch02 – Log Data Flow',
  ),
  Flashcard(
    front: 'FortiSandbox Log Types',
    back: 'Malware and network alerts.',
    chapter: 'Ch02 – Log Data Flow',
  ),
  Flashcard(
    front: 'FortiMail Log Types',
    back: 'History, event, antivirus, and email filter logs.',
    chapter: 'Ch02 – Log Data Flow',
  ),
  Flashcard(
    front: 'What is the Log View in FortiAnalyzer?',
    back: 'A GUI section (Log View > Logs) where analysts view all log types received by FortiAnalyzer in normalized format. Supports real-time and historical views, filtering, custom views, and log downloading.',
    chapter: 'Ch02 – Log Data Flow',
  ),
  Flashcard(
    front: 'Real-time vs Historical Log View',
    back: 'Historical (default) — specify a time period; supports custom views and chart builder.\nReal-time — live log stream; can be paused for detailed inspection. Custom views and chart builder NOT available in real-time mode.',
    chapter: 'Ch02 – Log Data Flow',
  ),
  Flashcard(
    front: 'What are Custom Views in Log View?',
    back: 'Saved log searches with filters, device selection, and time period. Can be public (all admins) or private (creator only). Accessible under Log View > Custom Views.',
    chapter: 'Ch02 – Log Data Flow',
  ),
  Flashcard(
    front: 'Log Search: Filter Mode vs Text Mode',
    back: 'Filter Mode — define search criteria using the GUI dropdowns (less error-prone).\nText Mode — manually type filter conditions or select from history. Prone to syntax errors.',
    chapter: 'Ch02 – Log Data Flow',
  ),

  // Chapter 03 – Events, Indicators, and Incidents
  Flashcard(
    front: 'What is a SIEM?',
    back: 'Security Information and Event Management — a system that aggregates security data from multiple sources, correlates events, and generates alerts to detect threats in real time.',
    chapter: 'Ch03 – Events & Incidents',
  ),
  Flashcard(
    front: 'What is SOAR?',
    back: 'Security Orchestration, Automation, and Response — automates security workflows and incident response playbooks to reduce manual effort and response time.',
    chapter: 'Ch03 – Events & Incidents',
  ),
  Flashcard(
    front: 'What is XDR?',
    back: 'Extended Detection and Response — collects and correlates telemetry across endpoints, networks, email, and cloud to detect and respond to advanced threats.',
    chapter: 'Ch03 – Events & Incidents',
  ),
  Flashcard(
    front: 'What is an IOC?',
    back: 'Indicator of Compromise — evidence that a system has been breached. Examples: malicious IP addresses, domains, file hashes, unusual login patterns.',
    chapter: 'Ch03 – Events & Incidents',
  ),
  Flashcard(
    front: 'What is MITRE ATT&CK?',
    back: 'A globally-accessible knowledge base of adversary tactics, techniques, and procedures (TTPs) based on real-world observations. Used for threat intelligence and investigation context.',
    chapter: 'Ch03 – Events & Incidents',
  ),

  // Chapter 04 – FortiAI
  Flashcard(
    front: 'What is FortiAI?',
    back: 'An embedded GenAI (Generative AI) assistant integrated into FortiAnalyzer that enhances analyst efficiency and response speed. Helps with investigations, threat hunting, and report generation.',
    chapter: 'Ch04 – FortiAI & Threat Hunting',
  ),
  Flashcard(
    front: 'What is FortiGuard SOCaaS?',
    back: 'FortiGuard SOC as a Service — Fortinet expert-led 24/7 threat detection, investigation, and incident escalation service managed by Fortinet.',
    chapter: 'Ch04 – FortiAI & Threat Hunting',
  ),
  Flashcard(
    front: 'What is FortiView?',
    back: 'A dashboard-style module in FortiAnalyzer providing graphical summaries and visualizations of network activity, threats, and user behavior. Not available in Collector mode.',
    chapter: 'Ch04 – FortiAI & Threat Hunting',
  ),

  // Chapter 05 – Reports
  Flashcard(
    front: 'What are Reports in FortiAnalyzer?',
    back: 'Pre-configured or custom-built documents generated from log data that summarize security events, compliance status, and network activity over a defined time period.',
    chapter: 'Ch05 – Reports',
  ),
  Flashcard(
    front: 'Can Fabric supervisor run reports on members?',
    back: 'Yes. Reports on the FortiAnalyzer Fabric supervisor can fetch and aggregate data from multiple members, allowing HQ SOC analysts to correlate findings across all sites.',
    chapter: 'Ch05 – Reports',
  ),

  // Chapter 06 – Playbooks
  Flashcard(
    front: 'What are Playbooks in FortiAnalyzer?',
    back: 'Automated workflows (SOAR) that define step-by-step response actions triggered by specific events or conditions. They reduce manual effort and ensure consistent incident response.',
    chapter: 'Ch06 – Playbooks',
  ),
  Flashcard(
    front: 'What is a Playbook Trigger?',
    back: 'A condition or event that initiates a playbook. Examples: a new incident being created, a specific event handler firing, or a scheduled time trigger.',
    chapter: 'Ch06 – Playbooks',
  ),
];

// ─── QUIZ QUESTIONS ────────────────────────────────────────────────────────────

const List<QuizQuestion> quizQuestions = [
  // Chapter 01
  QuizQuestion(
    question: 'What is the primary role of FortiAnalyzer in a SOC?',
    options: [
      'Perform security orchestration, automation, and response',
      'Ingest and store all network data as a data lake',
      'Act as a next-generation firewall',
      'Provide endpoint detection and response only',
    ],
    correctIndex: 1,
    explanation: 'FortiAnalyzer acts as a unified data lake — ingesting and storing logs from Fortinet and third-party devices for security operations.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  QuizQuestion(
    question: 'Which SOC team is responsible for ingesting and curating threat feeds such as IOCs?',
    options: [
      'Threat Hunter (Tier 3)',
      'Threat Intelligence Team',
      'SOC Engineer',
      'Incident Responder (Tier 2)',
    ],
    correctIndex: 1,
    explanation: 'The Threat Intelligence Team ingests and curates threat feeds including IOCs, TTPs, and data from ISACs and external vendors.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  QuizQuestion(
    question: 'What is the default FortiAnalyzer operation mode?',
    options: [
      'Collector',
      'Supervisor',
      'Analyzer',
      'Member',
    ],
    correctIndex: 2,
    explanation: 'Analyzer is the default operating mode. You can change it in Dashboard > System Information widget.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  QuizQuestion(
    question: 'Which FortiAnalyzer mode collects and forwards logs but does NOT support event management or reporting?',
    options: [
      'Analyzer mode',
      'Supervisor mode',
      'Member mode',
      'Collector mode',
    ],
    correctIndex: 3,
    explanation: 'Collector mode collects logs and forwards them to a FortiAnalyzer in Analyzer mode. It is used for archiving only — no event management or reporting.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  QuizQuestion(
    question: 'In a FortiAnalyzer Fabric, what are the two operation modes?',
    options: [
      'Analyzer and Collector',
      'Supervisor and Member',
      'Primary and Secondary',
      'Active and Passive',
    ],
    correctIndex: 1,
    explanation: 'The FortiAnalyzer Fabric operates in Supervisor (root) and Member modes. These are separate from the Analyzer/Collector operating modes.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  QuizQuestion(
    question: 'Which statement about ADOMs is TRUE?',
    options: [
      'ADOMs are enabled by default',
      'ADOMs can only be configured by Tier 1 analysts',
      'ADOMs are not enabled by default and can only be configured by the default admin or Super_User profile',
      'ADOMs are used only in Collector mode',
    ],
    correctIndex: 2,
    explanation: 'ADOMs are not enabled by default. Only the default administrator or an administrator with the Super_User profile can configure them.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  QuizQuestion(
    question: 'What does CTEM stand for?',
    options: [
      'Centralized Threat Event Management',
      'Continuous Threat Exposure Management',
      'Cybersecurity Threat and Event Monitoring',
      'Compliance and Threat Evaluation Methodology',
    ],
    correctIndex: 1,
    explanation: 'CTEM — Continuous Threat Exposure Management — is the methodology for scoping, discovering, prioritizing, validating, and mobilizing resources to manage network exposure.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  QuizQuestion(
    question: 'Which SOC role performs initial TRIAGE of security alerts?',
    options: [
      'SOC Manager',
      'SOC Engineer',
      'Tier 2 – Incident Responder',
      'Tier 1 – Security Analyst',
    ],
    correctIndex: 3,
    explanation: 'Tier 1 Security Analysts perform triage — the initial assessment and prioritization of incoming alerts.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  QuizQuestion(
    question: 'What license is required to access the FortiAnalyzer SOC Automation Content Pack?',
    options: [
      'Standard FortiAnalyzer license',
      'FortiGuard Threat Intelligence subscription',
      'FortiAnalyzer Security Automation Service license',
      'FortiManager license',
    ],
    correctIndex: 2,
    explanation: 'A separate FortiAnalyzer SOC Automation Service license is required for the content packs that include detection rules, playbooks, and connectors.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  QuizQuestion(
    question: 'In Security Fabric Logging, which FortiGate creates traffic logs for a session?',
    options: [
      'Every FortiGate that handles the session',
      'Only the FortiGate closest to the destination',
      'The first FortiGate in the fabric that handles the session',
      'The root FortiGate of the Security Fabric',
    ],
    correctIndex: 2,
    explanation: 'The first FortiGate that handles a session in the Security Fabric logs it. Other Fabric members do not generate duplicate traffic logs for the same session (except when NAT is applied).',
    chapter: 'Ch01 – SOC Concepts',
  ),
  QuizQuestion(
    question: 'What is a limitation of the FortiAnalyzer Fabric Supervisor?',
    options: [
      'Cannot view logs from member devices',
      'HA is not available on the supervisor',
      'Cannot generate reports',
      'Must be in Collector mode',
    ],
    correctIndex: 1,
    explanation: 'High Availability (HA) is not available on the FortiAnalyzer Fabric supervisor. Also, scalability and redundancy are limited to each individual deployment.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  QuizQuestion(
    question: 'Which GUI tool is available on the FortiAnalyzer dashboard for CLI access?',
    options: [
      'Terminal Widget',
      'CLI Console widget',
      'Shell Access panel',
      'SSH Manager',
    ],
    correctIndex: 1,
    explanation: 'The CLI Console widget on the FortiAnalyzer dashboard allows you to run CLI commands without a separate SSH/Telnet connection.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  QuizQuestion(
    question: 'Which of the following is NOT included in the FortiAnalyzer Supervisor\'s available modules?',
    options: [
      'Log View',
      'Incident & Events',
      'Automation Playbooks configuration',
      'Report',
    ],
    correctIndex: 2,
    explanation: 'You cannot perform configuration changes or run automation playbooks FROM the Fabric supervisor TO members. The supervisor supports Device Manager, Log View, Incidents & Events, System Settings, Report, FortiView, and Threat Hunting.',
    chapter: 'Ch01 – SOC Concepts',
  ),
  QuizQuestion(
    question: 'The SOC has four key objectives. Which objective involves assessing the degree of network exposure to attacks?',
    options: [
      'Threat Identification',
      'Monitoring and Detection',
      'Exposure and Validation',
      'Response',
    ],
    correctIndex: 2,
    explanation: 'Exposure and Validation involves assessing the network to understand its degree of exposure to attacks — a continuous process essential for effective monitoring.',
    chapter: 'Ch01 – SOC Concepts',
  ),

  // Chapter 02
  QuizQuestion(
    question: 'What are logs in the compressed phase (.gz) called?',
    options: [
      'Analytics logs',
      'Archive logs',
      'Active logs',
      'Indexed logs',
    ],
    correctIndex: 1,
    explanation: 'Logs that have been rolled over and compressed are called Archive logs. They are "offline" and do not offer immediate analytic support.',
    chapter: 'Ch02 – Log Data Flow',
  ),
  QuizQuestion(
    question: 'Which log phase offers immediate analytic support?',
    options: [
      'Active (.log) phase',
      'Archive (.gz) phase',
      'Analytics (indexed in database) phase',
      'Rollover phase',
    ],
    correctIndex: 2,
    explanation: 'Analytics logs are in the indexed phase (added to the ClickHouse database). They are considered "online" and offer immediate analytic support.',
    chapter: 'Ch02 – Log Data Flow',
  ),
  QuizQuestion(
    question: 'What file extension is given to FortiGate traffic log files when first received by FortiAnalyzer?',
    options: [
      '.gz',
      '.db',
      '.log',
      '.bin',
    ],
    correctIndex: 2,
    explanation: 'When logs are received, FortiAnalyzer decompresses and saves them with a .log extension (e.g., tlog.log for traffic logs, elog.log for event logs).',
    chapter: 'Ch02 – Log Data Flow',
  ),
  QuizQuestion(
    question: 'Which log view feature includes the Chart Builder?',
    options: [
      'Real-time log view',
      'Historical log view',
      'Custom view only',
      'Raw log view',
    ],
    correctIndex: 1,
    explanation: 'The Chart Builder feature is only available in the Historical log view, not in real-time log view.',
    chapter: 'Ch02 – Log Data Flow',
  ),
  QuizQuestion(
    question: 'Where do saved log searches (custom views) appear in FortiAnalyzer?',
    options: [
      'Under Logs > All',
      'Under Custom Views',
      'Under FortiView > Dashboards',
      'Under Reports',
    ],
    correctIndex: 1,
    explanation: 'Custom views (saved searches) are accessible under Log View > Custom Views.',
    chapter: 'Ch02 – Log Data Flow',
  ),
  QuizQuestion(
    question: 'What does log normalization do in FortiAnalyzer?',
    options: [
      'Deletes duplicate log entries',
      'Compresses logs to save disk space',
      'Transforms disparate log entries into a standardized format with consistent field names',
      'Encrypts log data for storage',
    ],
    correctIndex: 2,
    explanation: 'Log normalization standardizes log fields from different devices (e.g., hostname, device_name, host all become host_name) for consistent searching and correlation.',
    chapter: 'Ch02 – Log Data Flow',
  ),
  QuizQuestion(
    question: 'Which regulatory frameworks are examples of log storage compliance requirements?',
    options: [
      'HIPAA, SOX, GDPR',
      'PCI-DSS, FERPA, SOX',
      'NIST, ISO, OWASP',
      'HIPAA, GDPR, MITRE',
    ],
    correctIndex: 0,
    explanation: 'HIPAA (healthcare), SOX (financial), and GDPR (EU data privacy) are examples of regulations that mandate how logs must be managed, stored, and analyzed.',
    chapter: 'Ch02 – Log Data Flow',
  ),
  QuizQuestion(
    question: 'What happens when a log file is "rolled over"?',
    options: [
      'It is deleted from the system',
      'It is renamed with a timestamp and compressed with .gz extension',
      'It is moved to the SQL database for analysis',
      'It is forwarded to the Fabric supervisor',
    ],
    correctIndex: 1,
    explanation: 'Rolling over a log file consists of renaming it with a timestamp and compressing it (adding a .gz extension). These archived files are considered offline.',
    chapter: 'Ch02 – Log Data Flow',
  ),
  QuizQuestion(
    question: 'In Log View search, which mode lets you define criteria using GUI dropdowns to prevent syntax errors?',
    options: [
      'Text mode',
      'Raw mode',
      'Filter mode',
      'Advanced mode',
    ],
    correctIndex: 2,
    explanation: 'Filter mode allows you to define search criteria using the GUI dropdowns. Text mode lets you type manually but is prone to syntax errors.',
    chapter: 'Ch02 – Log Data Flow',
  ),
  QuizQuestion(
    question: 'What log types does FortiGate generate?',
    options: [
      'Traffic, event, security',
      'History, event, antivirus',
      'Malware, network alerts, traffic',
      'Traffic, IPS, email filter',
    ],
    correctIndex: 0,
    explanation: 'FortiGate generates three log types: traffic logs, event logs (firewall system operations), and security logs (UTM inspection events).',
    chapter: 'Ch02 – Log Data Flow',
  ),
  QuizQuestion(
    question: 'Which device generates malware and network alert logs?',
    options: [
      'FortiMail',
      'FortiWeb',
      'FortiSandbox',
      'FortiNAC',
    ],
    correctIndex: 2,
    explanation: 'FortiSandbox generates malware and network alert logs.',
    chapter: 'Ch02 – Log Data Flow',
  ),
  QuizQuestion(
    question: 'What does a Log Parser do when there is no matching parser for a received log?',
    options: [
      'Drops the log',
      'Sends an alert to the administrator',
      'Uses the generic syslog parser',
      'Forwards the log to FortiGuard for analysis',
    ],
    correctIndex: 2,
    explanation: 'If no matching parser exists, FortiAnalyzer uses the generic syslog parser to process the log.',
    chapter: 'Ch02 – Log Data Flow',
  ),
  QuizQuestion(
    question: 'Custom views in FortiAnalyzer can be set as:',
    options: [
      'Read-only or Read-write',
      'Public or Private',
      'Shared or Restricted',
      'Global or ADOM-specific',
    ],
    correctIndex: 1,
    explanation: 'Custom views can be public (visible to all administrators) or private (visible only to the creator). Other administrators can view but not edit public views.',
    chapter: 'Ch02 – Log Data Flow',
  ),
  QuizQuestion(
    question: 'What is the purpose of "Log Groups" in FortiAnalyzer?',
    options: [
      'A group of log parsers assigned to a device',
      'A virtual group of devices in a single logical object — no extra SQL databases or disk space',
      'A collection of archived log files',
      'A set of event handlers grouped by severity',
    ],
    correctIndex: 1,
    explanation: 'Log groups are virtual — a group of devices placed in a single logical object. They don\'t have their own SQL databases or disk space.',
    chapter: 'Ch02 – Log Data Flow',
  ),

  // Chapter 03
  QuizQuestion(
    question: 'What is the difference between SIEM and SOAR?',
    options: [
      'SIEM automates responses; SOAR collects and correlates logs',
      'SIEM collects and correlates events to detect threats; SOAR automates security workflows and response',
      'SIEM is for endpoint security; SOAR is for network security',
      'There is no difference — they are the same technology',
    ],
    correctIndex: 1,
    explanation: 'SIEM focuses on collecting and correlating security events to generate alerts. SOAR automates workflows and orchestrates incident response actions.',
    chapter: 'Ch03 – Events & Incidents',
  ),
  QuizQuestion(
    question: 'What does IOC stand for?',
    options: [
      'Indicator of Configuration',
      'Incident Operations Center',
      'Indicator of Compromise',
      'Intrusion Operations Command',
    ],
    correctIndex: 2,
    explanation: 'IOC — Indicator of Compromise — is evidence that a system or network has been breached, such as malicious IP addresses, domains, or file hashes.',
    chapter: 'Ch03 – Events & Incidents',
  ),
  QuizQuestion(
    question: 'Which framework provides a knowledge base of adversary Tactics, Techniques, and Procedures (TTPs)?',
    options: [
      'NIST Cybersecurity Framework',
      'MITRE ATT&CK',
      'ISO 27001',
      'OWASP Top 10',
    ],
    correctIndex: 1,
    explanation: 'MITRE ATT&CK is a globally-accessible knowledge base of adversary TTPs based on real-world observations, used for threat intelligence and investigation context.',
    chapter: 'Ch03 – Events & Incidents',
  ),

  // Chapter 04
  QuizQuestion(
    question: 'What is FortiAI?',
    options: [
      'An external threat intelligence subscription service',
      'An embedded Generative AI assistant in FortiAnalyzer',
      'A network access control solution',
      'A FortiGate AI-powered IPS engine',
    ],
    correctIndex: 1,
    explanation: 'FortiAI is an embedded GenAI (Generative AI) assistant integrated into FortiAnalyzer that enhances analyst efficiency for investigations and response.',
    chapter: 'Ch04 – FortiAI & Threat Hunting',
  ),
  QuizQuestion(
    question: 'Which module is NOT available in FortiAnalyzer Collector mode?',
    options: [
      'System Settings',
      'Device Manager',
      'FortiView',
      'Log View',
    ],
    correctIndex: 2,
    explanation: 'In Collector mode, the GUI does not include FortiView, Reports, or Incidents & Events. It is limited to archiving functions.',
    chapter: 'Ch04 – FortiAI & Threat Hunting',
  ),

  // Chapter 05
  QuizQuestion(
    question: 'Which of the following is TRUE about reports in a FortiAnalyzer Fabric?',
    options: [
      'Reports can only be run on the local FortiAnalyzer',
      'Reports on the supervisor can aggregate data from multiple members',
      'Reports are disabled on Fabric supervisor',
      'Reports require a separate license on each member',
    ],
    correctIndex: 1,
    explanation: 'The FortiAnalyzer Fabric supervisor can fetch and aggregate data from multiple members to generate reports, enabling cross-site correlation.',
    chapter: 'Ch05 – Reports',
  ),

  // Chapter 06
  QuizQuestion(
    question: 'What is a Playbook in FortiAnalyzer?',
    options: [
      'A manual runbook for analysts to follow during incidents',
      'An automated SOAR workflow triggered by events to execute response actions',
      'A report template for compliance audits',
      'A custom log view configuration',
    ],
    correctIndex: 1,
    explanation: 'Playbooks are automated SOAR workflows that define step-by-step response actions triggered by specific events or conditions, reducing manual effort.',
    chapter: 'Ch06 – Playbooks',
  ),
];

// ─── STUDY NOTES ───────────────────────────────────────────────────────────────

const List<StudyNote> studyNotes = [
  StudyNote(
    chapter: 'Ch01 – SOC Concepts',
    title: 'SOC Concepts and Security Fabric',
    topics: [
      NoteTopic(
        heading: 'What is a SOC?',
        content:
            'A Security Operations Center, or SOC, is a centralized team and facility dedicated to real-time security monitoring, threat detection, and incident response across an organization\'s entire IT infrastructure. This includes on-premises networks, cloud environments, applications, endpoints, and connected devices.\n\n'
            'The SOC functions as the nerve center of cybersecurity operations. Analysts work around the clock, often in 8 or 12-hour shifts, continuously watching for threats. Without a SOC, security alerts from dozens of different tools go uncoordinated, and threats can persist undetected for months.\n\n'
            'The SOC has four key objectives. First, Threat Identification: the SOC must establish a threat intelligence approach and gain knowledge to recognize both existing and emerging threats. Second, Exposure and Validation: assess the organization\'s network to understand the degree of exposure to attacks — knowing what assets exist, where vulnerabilities lie, and how attackers might reach them. Third, Monitoring and Detection: continuously monitor the network and its logs to detect both active and potential threats; the SOC must understand where to place detection technology for maximum coverage. Fourth, Response: when an attack occurs, the SOC coordinates containment, impact avoidance, and recovery to restore normal operations as quickly as possible.\n\n'
            'Continuous Threat Exposure Management, called CTEM, is the modern methodology governing SOC work. CTEM involves five stages: Scoping (defining what assets and systems are in scope), Discovery (finding vulnerabilities and exposures across those assets), Prioritization (ranking risks by severity and business impact), Validation (confirming that identified threats are real and exploitable), and Mobilization (assigning remediation tasks to the right teams and tracking resolution). CTEM turns security from a reactive practice into a continuous improvement cycle.',
      ),
      NoteTopic(
        heading: 'SOC Responsibilities',
        content:
            'The SOC is responsible for a broad set of security operations that span prevention, detection, response, and compliance.\n\n'
            'Threat Intelligence is the foundation: the SOC must stay continuously updated on the latest cyberthreats, attack techniques, and threat actor behaviors. This intelligence is used to refine detection rules, prioritize patches, and understand adversary motivations. Sources include commercial threat feeds, open-source intelligence (OSINT), government advisories, and Information Sharing and Analysis Centers (ISACs).\n\n'
            'Compliance management is a major driver for many organizations. Regulations like HIPAA for healthcare, SOX for financial reporting, and GDPR for EU personal data all mandate specific logging, retention, and audit practices. The SOC ensures logs are collected, retained for required periods, and available for auditors. Security frameworks like the NIST Cybersecurity Framework and ISO 27001 provide additional structure for how security programs should be organized.\n\n'
            'Real-time monitoring involves watching a continuous stream of logs and alerts from all devices. The SOC uses a data lake — a centralized repository of all security data — to correlate events and spot anomalies. FortiAnalyzer serves as this data lake in Fortinet environments, aggregating logs from FortiGate firewalls, endpoints, email gateways, sandboxes, and more.\n\n'
            'Threat detection relies on SIEM correlation rules, behavioral analytics, and threat intelligence feeds to identify suspicious patterns. Incident investigation means digging into detected events to understand the full attack chain: what happened, which systems were affected, what data was accessed, and how the attacker got in. Incident response includes immediate containment actions like blocking malicious IPs and domains, isolating compromised hosts, and revoking stolen credentials, followed by recovery and post-incident review.',
      ),
      NoteTopic(
        heading: 'SOC Roles and Tiers',
        content:
            'A mature SOC follows a tiered staffing model where different roles focus on different levels of complexity.\n\n'
            'Tier 1 Security Analysts are the first line of defense. They monitor the SIEM dashboard, triage incoming alerts, and determine which events are false positives and which need escalation. Tier 1 analysts work from playbooks and runbooks. They handle high volumes of alerts and must be fast and methodical. Key skills include familiarity with the SIEM interface, basic network knowledge, and alert triage discipline.\n\n'
            'Tier 2 Incident Responders investigate the events escalated from Tier 1. They perform deeper analysis — reviewing raw logs, examining affected systems, correlating events across multiple devices, and determining the full scope of an incident. Tier 2 analysts lead the response to confirmed incidents, coordinating containment and remediation. They document findings in incident tickets.\n\n'
            'Tier 3 Threat Hunters take a proactive approach. Rather than waiting for alerts, they actively search for signs of compromise that automated detection may have missed. They form hypotheses — for example, "Is there an attacker using living-off-the-land techniques on our Windows servers?" — and hunt through logs to prove or disprove them. Threat hunters need deep expertise in attack techniques, especially MITRE ATT&CK tactics.\n\n'
            'The SOC Engineer maintains the SOC\'s technical infrastructure: the SIEM, SOAR, log collectors, and detection tools. They write and tune detection rules, build integrations, and ensure the SOC can scale as the organization grows. The Threat Intelligence Team curates threat feeds, manages Indicators of Compromise (IOCs), and maps threat activity to MITRE ATT&CK. They work with external organizations like ISACs to share and receive intelligence. SOC Management oversees daily operations, sets policies, tracks KPIs like Mean Time to Detect and Mean Time to Respond, and communicates up to the CISO and executive team.',
      ),
      NoteTopic(
        heading: 'FortiAnalyzer as a SOC Platform',
        content:
            'FortiAnalyzer has evolved well beyond its origins as a simple log collector. In modern deployments, it serves as a comprehensive SecOps platform that consolidates SIEM, SOAR, XDR, and threat intelligence into a single system.\n\n'
            'As a Unified Data Lake, FortiAnalyzer ingests logs from all Fortinet devices as well as third-party sources via syslog and CEF. All this data is indexed, normalized, and made available for search, correlation, and reporting in one place. Analysts do not need to switch between multiple consoles.\n\n'
            'Native Threat Intelligence from FortiGuard Labs is built in. FortiAnalyzer receives real-time updates including known malicious IPs, domains, file hashes, and outbreak detection alerts. When a log matches a known IOC, FortiAnalyzer flags it automatically — providing context that would otherwise require manual lookups.\n\n'
            'Built-in SOC Automation includes pre-configured SIEM detection rules, SOAR playbooks, and connector integrations. The SOC Automation Content Pack, distributed by FortiGuard, includes event handlers, playbooks, compliance mappings, report templates, and parsers. This content pack requires a separate Security Automation Service license. It is updated monthly with new detections and response automations.\n\n'
            'FortiAI is an embedded Generative AI assistant that helps analysts investigate incidents faster, understand complex log patterns, and get natural-language explanations of security events. FortiAnalyzer can be deployed as a physical appliance, a virtual machine on-premises, or in public cloud environments. FortiGuard SOCaaS offers a fully managed option where Fortinet security experts provide 24 by 7 monitoring, threat detection, and incident escalation.',
      ),
      NoteTopic(
        heading: 'Security Fabric Logging',
        content:
            'Fortinet\'s Security Fabric is an integrated security architecture that connects multiple Fortinet devices so they share threat intelligence and coordinate responses. FortiAnalyzer is the central log repository for the Security Fabric.\n\n'
            'The Security Fabric uses a key logging rule to prevent duplicate records: the FIRST FortiGate that handles a session is the one that logs it. If a packet passes through multiple FortiGate devices in the fabric, only the first one writes the traffic log. Other FortiGates in the fabric do not generate duplicate traffic logs for the same session, because FortiAnalyzer identifies the session by the upstream FortiGate\'s MAC address.\n\n'
            'There is an important exception: if an upstream FortiGate performs Network Address Translation (NAT) on the traffic, an additional log entry is generated. This is because NAT changes the source IP address, making the downstream FortiGate see it as a new session that it cannot suppress.\n\n'
            'UTM (Unified Threat Management) logs and traffic logs are correlated automatically by FortiAnalyzer. This means an IPS event from a security scan is linked to the underlying traffic session, giving analysts a complete picture without manual cross-referencing.\n\n'
            'Devices supported as Security Fabric members include: FortiGate, FortiCache, FortiClient, FortiDDoS, FortiMail, FortiManager, FortiNAC, FortiSandbox, FortiSOAR, FortiWeb, generic Syslog sources, and Chassis systems. Each device type sends different log types, all normalized and stored in FortiAnalyzer.',
      ),
      NoteTopic(
        heading: 'FortiAnalyzer Operating Modes',
        content:
            'FortiAnalyzer operates in one of two modes: Analyzer mode or Collector mode. The mode determines what features are available and how logs are handled.\n\n'
            'Analyzer mode is the default. In Analyzer mode, FortiAnalyzer acts as the central log aggregator for one or more logging devices. It provides the full feature set: FortiView dashboards, Reports, Incidents and Events management, Log View, and all other analytics. In Analyzer mode, FortiAnalyzer can also forward logs onward to another FortiAnalyzer in Analyzer mode, or to a syslog server or CEF (Common Event Format) server.\n\n'
            'Collector mode is designed for large, distributed deployments where you need to buffer and forward logs at the edge before sending them to a central Analyzer. In Collector mode, FortiAnalyzer receives logs from devices and forwards them to a FortiAnalyzer in Analyzer mode. Collector mode is for archiving only. The SQL database is disabled by default. There is no event management, no reporting, and no analytics. Log forwarding in Collector mode operates in real-time mode only — it cannot use store-and-upload scheduling.\n\n'
            'To change the operating mode, go to the Dashboard in the GUI and find the System Information widget. Use the Operation Mode toggle to switch between Analyzer and Collector. The change takes effect immediately — no restart is required.\n\n'
            'A common architecture is to deploy Collector-mode FortiAnalyzers at remote branch offices or data centers, forwarding logs to a central Analyzer-mode FortiAnalyzer at headquarters. This reduces WAN bandwidth usage and ensures logs are preserved even if the WAN link goes down temporarily.',
      ),
      NoteTopic(
        heading: 'FortiAnalyzer Fabric',
        content:
            'The FortiAnalyzer Fabric is a feature that allows multiple FortiAnalyzer devices to work together under centralized visibility. This is useful for large enterprises with multiple geographic sites, each with their own FortiAnalyzer.\n\n'
            'There are two roles in a FortiAnalyzer Fabric. The Supervisor is the root device — there is exactly one supervisor per fabric. The supervisor provides a centralized view of all devices, incidents, and events across all member FortiAnalyzers. It communicates with members through API calls, so administrators can see a unified picture from the supervisor console without logging into each member individually.\n\n'
            'Members are FortiAnalyzer devices that send their data to the supervisor. Members retain their own full analyzer functionality — they still process logs, generate reports, and manage events for their local devices. Members must be in Analyzer mode, not Collector mode, to join the fabric.\n\n'
            'The supervisor provides access to these modules for cross-fabric visibility: Device Manager, Log View, Incidents and Events, System Settings, Management Extensions, Reports, FortiView, and Threat Hunting.\n\n'
            'Important limitations: High Availability is not available on the supervisor node. The supervisor cannot push configuration changes down to members. The supervisor cannot run playbooks that execute on member devices. Additionally, scalability and redundancy are limited to each individual FortiAnalyzer deployment — the fabric does not provide automatic load balancing or failover across members.',
      ),
      NoteTopic(
        heading: 'Administrative Domains (ADOMs)',
        content:
            'Administrative Domains, called ADOMs, are a feature that allows a single FortiAnalyzer to be logically partitioned into separate domains. Each ADOM is essentially a separate management zone with its own devices, administrators, policies, and data storage.\n\n'
            'ADOMs serve several purposes. They allow you to divide device administration — for example, separating the devices for different business units, customers (in MSSP deployments), or geographic regions. They control administrator access: an administrator assigned to one ADOM cannot see devices or data in another ADOM. They also allow you to manage data policies and disk space independently per domain.\n\n'
            'Key facts about ADOMs: They are NOT enabled by default on FortiAnalyzer. Only the default administrator account or an account with the Super_User profile can enable and configure ADOMs. Settings — including data policies, disk quotas, and device assignments — are configured per ADOM, not per individual device.\n\n'
            'Fabric-type ADOMs are a special type that enables rapid data processing and log correlation across multiple Security Fabric devices within that domain. When you add a device to a Fabric ADOM, a SIEM database is automatically created for it, and log normalization begins immediately.\n\n'
            'In MSSP (Managed Security Service Provider) scenarios, each customer typically gets their own ADOM, ensuring complete data segregation. Different administrators can be assigned to different ADOMs with different privilege levels, from read-only analysts to full administrators.',
      ),
      NoteTopic(
        heading: 'GUI Navigation and Dashboard',
        content:
            'The FortiAnalyzer GUI is organized into a left navigation menu with major functional areas. The Dashboard provides at-a-glance system health information through customizable widgets. The System Information widget shows the current operation mode, firmware version, uptime, hostname, and serial number. The CLI Console widget allows you to run CLI commands directly from the GUI without opening a separate SSH session.\n\n'
            'Key navigation areas include: Device Manager for managing connected devices and ADOMs; Log View for searching and browsing logs; FortiView for visual dashboards and top-N analysis; Incidents and Events for SIEM alert management; Reports for generating and scheduling reports; Playbooks for SOAR automation; and System Settings for administrative configuration.\n\n'
            'The top of the GUI shows the ADOM selector (if ADOMs are enabled), allowing you to switch between domains. Notifications and system alerts appear in the top bar. The search bar provides global log search from any screen.\n\n'
            'FortiAnalyzer can be accessed via HTTPS on port 443 by default. CLI access is available via SSH on port 22, or via the CLI Console widget in the GUI. The default administrator account is "admin" with no password on first login — you are prompted to set a password immediately.',
      ),
    ],
  ),

  StudyNote(
    chapter: 'Ch02 – Log Data Flow',
    title: 'Log Data Flow and Navigation',
    topics: [
      NoteTopic(
        heading: 'Why Logs Matter',
        content:
            'Logs are the primary raw material of security operations. Every action taken on a network device — a connection attempt, a policy match, a file transfer, a login — generates a log entry. These entries are the evidence that analysts use to understand what happened, when it happened, who did it, and how.\n\n'
            'Logs serve five key purposes in security operations. First, they record specific network information — the who, what, when, where, and how of network activity. Second, they help troubleshoot ongoing issues by providing a detailed timeline of events leading up to a problem. Third, they establish baselines by documenting normal traffic patterns and system load, so deviations can be recognized as anomalies. Fourth, they track service usage, which is important for license compliance, capacity planning, and audit trails. Fifth, they support incident response and forensic analysis — when a breach occurs, logs are the primary evidence for understanding the attack and proving what happened.\n\n'
            'Log retention is often mandated by law. Healthcare organizations covered by HIPAA in the United States must retain audit logs for at least six years. Financial institutions subject to SOX (Sarbanes-Oxley) must retain records for seven years. Organizations handling EU personal data under GDPR must maintain logs that demonstrate data processing compliance. Security frameworks like the NIST Cybersecurity Framework and ISO 27001 provide guidance on what to log and how to protect log integrity.\n\n'
            'FortiAnalyzer helps organizations meet these requirements by providing centralized, tamper-evident log storage with configurable retention policies per ADOM.',
      ),
      NoteTopic(
        heading: 'Log File Lifecycle: Three Phases',
        content:
            'Every log file received by FortiAnalyzer goes through three distinct phases in its lifecycle: Active, Analytics (Online), and Archive (Offline).\n\n'
            'In the Active phase, logs are received from devices and decompressed. They are written to a dot-log file on disk. During this phase, the logs are not yet indexed in the analytics database, so they cannot be searched or analyzed through FortiView or the SIEM. The active phase is brief — logs move quickly into the next phase.\n\n'
            'In the Analytics phase, logs are inserted into the ClickHouse analytics database and indexed. ClickHouse is a high-performance columnar database optimized for analytical queries on large datasets. Once logs are in this database, they are considered "online" — analysts can search them, run reports on them, and they feed into event correlation rules. FortiView dashboards and the Incidents and Events module all draw from this online database.\n\n'
            'In the Archive phase, log files are "rolled over." This means the active dot-log file is closed, renamed with a timestamp, and compressed into a dot-gz file. Archived logs are considered "offline" — they are no longer in the analytics database and cannot be searched directly through FortiView or events. To search archived logs, they must first be re-imported or reindexed.\n\n'
            'The ADOM Data Policy controls how long logs remain in each phase and the overall retention period. Administrators can configure separate retention periods for online (analytics) storage and total archive storage. When logs exceed the configured retention period or disk quota, older logs are automatically deleted according to the policy.',
      ),
      NoteTopic(
        heading: 'Log Normalization',
        content:
            'Log normalization is the process of converting logs from many different formats and devices into a single, standardized structure. This is essential for correlation — you cannot compare a field called "hostname" in one log with a field called "device_name" in another unless they are mapped to the same name.\n\n'
            'FortiAnalyzer normalizes logs from hundreds of different device types. Consider a simple example: a firewall log might record the source computer as "src_ip," while an endpoint agent records the same field as "client_address," and a web server records it as "remote_host." After normalization, all three are mapped to a standard field name like "src_ip" in the FortiAnalyzer schema.\n\n'
            'Normalization also standardizes field values. For example, different devices may express a blocked action as "block," "deny," "drop," or "reject." After normalization, all of these are mapped to a single consistent value like "blocked," making searching and filtering far more reliable.\n\n'
            'The normalization process works as follows: When a device is added to a Fabric-type ADOM, a dedicated SIEM database is created for it. As logs arrive, predefined parsers extract the relevant fields from the raw log message. Those fields are then mapped to the standard names in the FortiAnalyzer schema. Finally, the normalized log is inserted and indexed in the SIEM database, making it available for search and correlation.\n\n'
            'Enrichment happens alongside normalization. FortiAnalyzer can augment log data with additional context, such as resolving user identities from a directory service (Active Directory) or checking source IPs against FortiGuard threat intelligence to flag known malicious actors.',
      ),
      NoteTopic(
        heading: 'Log Parsers',
        content:
            'Log parsers are the engines that power log normalization. Each parser contains a set of rules and predefined logic that tells FortiAnalyzer how to interpret a specific log format. Parsers identify where each field starts and ends in a log message, extract the field values, and map them to standard names.\n\n'
            'FortiAnalyzer includes a library of built-in parsers for common devices and platforms. These include parsers for FortiGate (all versions), Apache web server, Nginx, Windows Event Log, Ubuntu syslog, VMware ESXi, and the EMS (Endpoint Management Server) Connector. These built-in parsers cover the most common enterprise log sources.\n\n'
            'An important rule: if a log arrives from a device and there is no matching parser, FortiAnalyzer uses the generic syslog parser as a fallback. This ensures the log is still stored, but it may not be fully normalized — field names will be generic and some analytics features may not work correctly. For best results, devices should have dedicated parsers.\n\n'
            'Additional parsers are available with the Security Automation Service license. These include parsers for a wide variety of third-party security products like Palo Alto Networks firewalls, Check Point, Cisco ASA, AWS CloudTrail, and many more. Organizations can also create custom parsers for proprietary or legacy log formats.\n\n'
            'Parser management is found in the FortiAnalyzer CLI and in the System Settings section of the GUI. You can view available parsers, test them against sample log data, and monitor which parser is being applied to each device\'s logs.',
      ),
      NoteTopic(
        heading: 'Log Types by Device',
        content:
            'Different Fortinet and third-party devices send different categories of logs to FortiAnalyzer. Understanding what each device logs is important for knowing where to look during an investigation.\n\n'
            'FortiGate generates three major log types. Traffic logs record every network session, including forward traffic (traffic passing through the firewall), local traffic (traffic destined for the FortiGate itself, like management connections), sniffer traffic (from the built-in packet capture), and multicast traffic. Event logs record operational events on the FortiGate itself — system changes, administrator logins, HA failovers, VPN connections, endpoint registrations. Security logs (also called UTM logs) come from the Unified Threat Management scanning engines: IPS (Intrusion Prevention System), antivirus, web filter, application control, email filter, and Data Loss Prevention.\n\n'
            'FortiClient generates traffic logs, event logs, and vulnerability scan logs. Vulnerability scan results show the security posture of endpoints — missing patches, risky software, and misconfigurations.\n\n'
            'FortiMail generates history logs (email delivery records), event logs (system operations), antivirus logs (detected malicious attachments), and email filter logs (spam and content filtering results).\n\n'
            'FortiSandbox generates two key log types: malware logs (files detected as malicious after dynamic analysis) and network alert logs (suspicious network behavior observed during sandboxing). These logs are critical for detecting advanced persistent threats that bypass gateway security.\n\n'
            'FortiWeb generates event logs, IPS logs, and traffic logs specific to web application traffic. Generic Syslog sources use a compatibility format that works with older FortiGate firmware and with non-Fortinet devices.',
      ),
      NoteTopic(
        heading: 'Log View Interface',
        content:
            'Log View is the primary interface in FortiAnalyzer for searching and browsing raw log data. It is located in the left navigation menu under Log View, then Logs.\n\n'
            'The Log View interface has three main tabs. The Fortinet Logs tab shows normalized logs from all managed Fortinet devices in the current ADOM. The Threat Hunting tab provides a specialized search interface optimized for investigating IOCs and threat patterns across the entire log dataset. The Log Browse tab shows the raw archived log files — the compressed dot-gz files — for browsing or re-importing.\n\n'
            'Log View supports two time modes. Historical mode (the default) lets you specify a time range — last one hour, last 24 hours, a custom date range — and search within that window. Historical mode supports custom views, the chart builder, and all filters. Real-time mode shows a live stream of incoming logs as they are received. In real-time mode, you can pause the stream, but you cannot use the chart builder, custom views, or time filters.\n\n'
            'There are two search modes. Filter mode uses GUI dropdowns to build search criteria — it is less prone to syntax errors and is recommended for most analysts. Text mode lets you type filter syntax directly, which is more powerful and supports complex Boolean expressions, but requires you to know the exact field names and syntax. A useful tip: in either mode, you can right-click on any field value in a displayed log and add it as a filter with one click.\n\n'
            'Boolean search operators: use AND to require all conditions to match (narrows results), use OR to accept any matching condition (broadens results). Use equals (=) to include matching logs and not-equals (!=) to exclude them. You can chain multiple filters together to precisely isolate the logs you need.',
      ),
      NoteTopic(
        heading: 'FortiView Dashboards',
        content:
            'FortiView is the visual analytics section of FortiAnalyzer, providing dashboard-style views that summarize log data in charts, graphs, and top-N rankings. It gives analysts a quick visual overview of security posture and network activity without needing to write manual queries.\n\n'
            'FortiView dashboards are organized by topic. There are dashboards for threat overview, top sources, top destinations, top applications, top users, VPN usage, WiFi activity, and more. Each dashboard pulls from the indexed log data in real time, updating as new events are processed.\n\n'
            'The FortiView interface allows drill-down investigation. Clicking on an entry in a top-N list (such as "Top Threat Sources") opens a more detailed view with the specific logs behind that data point. This drill-down capability is critical for moving from a high-level alert to the raw log evidence quickly.\n\n'
            'FortiView is available in Analyzer mode only. In Collector mode, the FortiView module is not accessible. In a FortiAnalyzer Fabric, FortiView on the supervisor aggregates data from all member FortiAnalyzers, giving a global view of threat activity across all sites.\n\n'
            'Administrators can create custom FortiView dashboards by selecting which widgets to display and how to arrange them. Dashboard configurations can be saved and shared with other administrators in the same ADOM.',
      ),
      NoteTopic(
        heading: 'Log Groups and Custom Views',
        content:
            'Log Groups are a FortiAnalyzer feature that allows you to combine multiple devices into a single logical grouping for search and analysis purposes. A log group is virtual — the devices inside it retain their individual identities and databases, but you can search or run reports against all of them together as if they were one device. Log groups do not have their own separate SQL databases or disk space allocation.\n\n'
            'Log groups are useful when you want to analyze logs from functionally related devices together — for example, all FortiGates at branch offices, or all web servers in a DMZ. They simplify investigation by eliminating the need to run the same search separately on each device.\n\n'
            'Custom Views are saved log searches that you define and store for reuse. A custom view captures your selected device, time period, log type, and filter criteria. When you open the custom view later, it re-runs the search with those saved parameters. This saves time for frequently repeated investigations — for example, a daily check for failed login attempts, or a recurring search for traffic from known bad IP ranges.\n\n'
            'Custom views have two visibility settings: Public and Private. Public views are visible and usable by all administrators in the same ADOM. Any administrator can run a public view, but only the creator can edit it. Other administrators who want to modify it must first copy it to their own private view. Private views are visible only to the administrator who created them — other admins cannot see or run them.\n\n'
            'The Chart Builder in Log View allows you to create custom visual charts based on the current filtered log results. Charts can display time series, bar charts, and pie charts of log fields. Charts are only available in historical mode, not real-time mode.',
      ),
      NoteTopic(
        heading: 'Log Forwarding and Aggregation',
        content:
            'FortiAnalyzer can not only receive logs, but also forward them onward to other destinations. This is called log forwarding, and it is used in complex deployments where logs need to reach multiple systems.\n\n'
            'In Analyzer mode, FortiAnalyzer can forward logs to: another FortiAnalyzer in Analyzer mode (for aggregation or redundancy), a syslog server (for integration with third-party SIEMs or archiving systems), or a CEF (Common Event Format) server (commonly used with enterprise SIEMs like IBM QRadar or Splunk).\n\n'
            'Log forwarding can be configured to operate in two modes. In Store and Upload mode, logs are stored locally on FortiAnalyzer first, then uploaded to the remote destination in batches. This is more resilient to network interruptions — if the connection to the remote server is lost, logs accumulate locally and are sent when connectivity is restored. In Real-Time mode, logs are forwarded immediately as they are received. Real-time mode has lower latency but requires a stable connection to the destination.\n\n'
            'In Collector mode, only Real-Time forwarding is available. Collector mode does not support the Store and Upload method.\n\n'
            'Log forwarding filters can be configured so that only specific log types, severity levels, or devices are forwarded to each destination. This allows you to send high-severity security alerts to one destination and routine traffic logs to another, managing bandwidth and storage costs at remote SIEM platforms.',
      ),
    ],
  ),

  StudyNote(
    chapter: 'Ch03 – Events & Incidents',
    title: 'Events, Indicators, and Incidents',
    topics: [
      NoteTopic(
        heading: 'SIEM, SOAR, and XDR Concepts',
        content:
            'Security Information and Event Management, known as SIEM, is the technology that forms the core of modern SOC operations. A SIEM aggregates security data from multiple sources — firewalls, servers, endpoints, cloud services — and applies correlation rules to identify patterns that indicate threats. The SIEM turns thousands of raw log entries into prioritized, actionable alerts. FortiAnalyzer has built-in SIEM capabilities, eliminating the need for a separate SIEM product in Fortinet-centric environments.\n\n'
            'Security Orchestration, Automation, and Response, known as SOAR, automates the steps that analysts would otherwise perform manually after a SIEM alert fires. A SOAR platform connects to security tools and business systems through APIs and runs pre-defined workflows called playbooks. When a SOAR playbook runs, it might automatically block a malicious IP on the firewall, create a ticket in the IT service management system, send a Slack notification to the incident response team, and quarantine the affected endpoint — all within seconds of the initial alert, without any analyst having to manually trigger each action. FortiAnalyzer includes built-in SOAR functionality through its Playbooks feature.\n\n'
            'Extended Detection and Response, known as XDR, is an evolution of endpoint detection that correlates telemetry across multiple security layers: endpoints, networks, email gateways, cloud workloads, and identity systems. By correlating data across all these layers, XDR can identify complex multi-stage attacks that would appear as separate, unrelated events to a tool that only watches one layer. FortiAnalyzer\'s integration with FortiGate, FortiClient EMS, FortiSandbox, FortiMail, and other Fortinet products provides XDR-like cross-layer visibility.\n\n'
            'The relationship between these three is: SIEM detects the threat by correlating logs; SOAR responds to the threat by automating actions; XDR broadens the detection surface by correlating across all security layers. Together, they enable a mature SOC to detect faster, respond automatically, and reduce manual workload.',
      ),
      NoteTopic(
        heading: 'Event Handlers and Alert Rules',
        content:
            'Event handlers are the detection rules that power FortiAnalyzer\'s SIEM. An event handler monitors incoming log data against defined conditions and generates an event (alert) when a match is found. Event handlers are the mechanism by which raw log data becomes actionable security alerts.\n\n'
            'Each event handler defines: the log source (which device types and log types to monitor), the filter criteria (what conditions must match — for example, a specific event type, severity level, or combination of fields), the event severity (how critical the generated alert should be — information, low, medium, high, or critical), and optionally, a MITRE ATT&CK mapping (which tactic and technique does this event correspond to).\n\n'
            'FortiAnalyzer includes a library of built-in event handlers. These cover common threat scenarios: failed login attempts, malware detected by antivirus, IPS signatures triggered, admin privilege escalation, suspicious outbound connections, and many more. The SOC Automation Content Pack (available with the Security Automation Service license) provides hundreds of additional pre-built event handlers maintained and updated monthly by FortiGuard Labs.\n\n'
            'Administrators can also create custom event handlers for organization-specific threats or compliance requirements. Custom handlers can combine multiple conditions with AND and OR logic, specify thresholds (for example, fire only if a condition occurs more than five times in ten minutes), and correlate events from multiple log sources.\n\n'
            'When an event handler fires, it creates an entry in the Incidents and Events module. From there, analysts can investigate the event, add notes, escalate to an incident, or dismiss it as a false positive. The event retains a link to the underlying raw logs, so analysts can drill down to examine the exact log entries that triggered the alert.',
      ),
      NoteTopic(
        heading: 'SIEM Correlation Rules',
        content:
            'Correlation rules are advanced event handlers that combine multiple conditions across multiple log sources and time windows to identify complex attack patterns. A single log entry might be benign, but a sequence of events — a port scan followed by a failed login followed by a successful login from the same source IP — is a clear indicator of a brute-force attack. Correlation rules can detect these multi-step patterns.\n\n'
            'FortiAnalyzer supports time-based correlation — detecting patterns where event A happens within a configurable time window of event B. This is essential for detecting slow attacks that spread their activity over time to avoid threshold-based detection.\n\n'
            'The SIEM database in FortiAnalyzer is built on ClickHouse, a high-performance analytical database. ClickHouse is specifically designed for fast aggregation queries on large datasets — exactly what SIEM correlation requires. When a new log arrives, FortiAnalyzer checks it against all active correlation rules in near-real-time.\n\n'
            'Correlation rules can be mapped to the MITRE ATT&CK framework. When a rule fires, the generated event is tagged with the relevant MITRE ATT&CK tactic (such as "Initial Access" or "Lateral Movement") and technique (such as "Valid Accounts" or "Pass the Hash"). This mapping helps analysts immediately understand the context of an alert and prioritize response appropriately.\n\n'
            'Reducing false positives is a critical tuning activity. Out-of-the-box rules often fire on normal administrative activity. SOC engineers tune rules by adding exclusions for known-good behavior — for example, excluding the IT administrator\'s IP from brute-force detection rules, or whitelisting scheduled backup jobs from data exfiltration rules.',
      ),
      NoteTopic(
        heading: 'Indicators of Compromise (IOCs)',
        content:
            'Indicators of Compromise, or IOCs, are specific pieces of evidence that indicate a system or network has been, or may be, compromised. IOCs bridge the gap between raw log data and actionable intelligence — they give security analysts specific, concrete artifacts to search for.\n\n'
            'Common IOC types include: IP addresses known to be associated with command-and-control servers, botnets, or attack infrastructure; domain names registered by threat actors for malware delivery or C2 communication; file hashes (MD5, SHA1, SHA256) of known malware samples; email addresses used in phishing campaigns; URLs of malicious web pages or exploit kits; and registry keys or file paths associated with known malware persistence mechanisms.\n\n'
            'FortiAnalyzer integrates with FortiGuard Labs, Fortinet\'s global threat intelligence research team, to receive real-time IOC feeds. When FortiGuard Labs identifies a new malicious IP, domain, or file hash, that information is pushed to FortiAnalyzer. The SIEM correlation engine checks all incoming logs against these IOC feeds automatically. If a log shows a connection to a known malicious IP, FortiAnalyzer immediately generates an alert.\n\n'
            'The FortiGuard Outbreak Detection service notifies FortiAnalyzer when a major new threat campaign (like a new ransomware outbreak or a zero-day exploitation wave) is detected globally. This allows organizations to immediately begin hunting for signs of that specific threat in their own logs.\n\n'
            'Analysts can also manually add custom IOCs to FortiAnalyzer — for example, IOCs shared by a partner organization, an ISAC, or discovered during a previous incident investigation. These custom IOCs are checked against future logs just like the FortiGuard-provided ones.',
      ),
      NoteTopic(
        heading: 'MITRE ATT&CK Framework',
        content:
            'The MITRE ATT&CK framework is a comprehensive, publicly available knowledge base that documents the tactics, techniques, and procedures (TTPs) used by real-world threat actors. ATT&CK stands for Adversarial Tactics, Techniques, and Common Knowledge. It is maintained by MITRE, a US non-profit research organization, and is continuously updated based on real-world observations of attacks.\n\n'
            'The framework is organized into Tactics — the high-level goals an attacker pursues during an attack — and Techniques — the specific methods used to achieve those goals. There are 14 main tactics in ATT&CK for Enterprise: Reconnaissance, Resource Development, Initial Access, Execution, Persistence, Privilege Escalation, Defense Evasion, Credential Access, Discovery, Lateral Movement, Collection, Command and Control, Exfiltration, and Impact.\n\n'
            'Each technique has a unique ID (for example, T1078 for "Valid Accounts"), a description, examples of malware and threat actor groups known to use it, detection guidance, and mitigation recommendations. Sub-techniques provide even more specific detail — for example, T1078.003 describes "Local Accounts" as a specific sub-technique of "Valid Accounts."\n\n'
            'In FortiAnalyzer, MITRE ATT&CK integration appears in several places. Event handlers can be mapped to specific ATT&CK techniques, so when an alert fires, analysts immediately know what stage of the attack chain it represents. The Threat Hunting module uses ATT&CK as an organizational framework, allowing hunters to search for evidence of specific techniques. Reports can include ATT&CK heatmaps showing which tactics and techniques have been observed in the environment.\n\n'
            'The ATT&CK framework is not a checklist but a communication tool. It gives the entire security industry a shared vocabulary for describing attacks, making it easier to share intelligence, compare findings, and coordinate response across organizations.',
      ),
      NoteTopic(
        heading: 'Incidents and Incident Management',
        content:
            'In FortiAnalyzer, an Incident is a formal security case that aggregates related events, evidence, and response actions around a confirmed or suspected security breach. Incidents are the primary unit of work for Tier 2 Incident Responders.\n\n'
            'The lifecycle of an incident in FortiAnalyzer follows this path: Events are generated by event handlers when correlation rules fire. A Tier 1 analyst reviews the event and, if it warrants deeper investigation, escalates it to an Incident. The incident is assigned a severity level (low, medium, high, or critical) and a status (open, in progress, resolved, closed). An analyst is assigned as the incident owner.\n\n'
            'The Incident detail view shows all related events, the underlying raw logs, any enrichment data (like WHOIS information for suspicious IPs, or FortiGuard threat intelligence for known IOCs), MITRE ATT&CK mappings, analyst notes and timeline entries, and response actions taken. This provides a complete, auditable record of the investigation.\n\n'
            'Analysts can add related events to an open incident as they discover more evidence. For example, if a brute-force event escalates to an incident, and a subsequent log shows a successful login from the same attacker IP, that new event can be added to the existing incident rather than creating a new one.\n\n'
            'Incident status workflows can be automated using Playbooks. For example, a playbook can automatically assign a new critical incident to the on-call analyst, send a page alert, and create a corresponding ticket in the organization\'s ITSM system — all without manual intervention.\n\n'
            'Mean Time to Detect (MTTD) and Mean Time to Respond (MTTR) are the key performance metrics for incident management. FortiAnalyzer tracks timestamps for each stage of the incident lifecycle, giving SOC managers the data they need to measure and improve these metrics.',
      ),
    ],
  ),

  StudyNote(
    chapter: 'Ch04 – FortiAI & Threat Hunting',
    title: 'FortiAI, Threat Hunting, and Troubleshooting',
    topics: [
      NoteTopic(
        heading: 'FortiAI Overview',
        content:
            'FortiAI is Fortinet\'s embedded Generative AI assistant, integrated directly into FortiAnalyzer. Unlike external AI services that require sending data to a third-party cloud, FortiAI is built into the FortiAnalyzer platform, keeping all data within your organization\'s security perimeter.\n\n'
            'FortiAI is powered by a large language model that has been trained on cybersecurity knowledge, including FortiAnalyzer documentation, common attack patterns, and security operations best practices. It functions as an intelligent assistant that analysts can query in natural language to get help with investigations, log analysis, and response recommendations.\n\n'
            'Key capabilities of FortiAI include: natural language investigation assistance, where analysts can ask questions like "What happened with this suspicious IP address in the past 24 hours?" and receive a synthesized summary from log data; log interpretation, where FortiAI explains complex log entries in plain English rather than raw field values; threat hunting support, where analysts can describe a threat scenario and FortiAI suggests relevant log queries and IOCs to investigate; and playbook suggestions, where FortiAI can recommend response actions based on the type of threat detected.\n\n'
            'FortiAI dramatically reduces the time-to-insight for analysts, especially for Tier 1 analysts who may lack deep experience. Instead of spending 30 minutes manually correlating logs, an analyst can ask FortiAI to summarize the key events and get a prioritized explanation in seconds. This helps SOCs scale their capabilities without proportionally increasing headcount.\n\n'
            'The Security Automation subscription activates the full SIEM and SOAR feature set in FortiAnalyzer. With this subscription, prebuilt SOC Automation Content Packs are distributed by FortiGuard Labs. These packs include event handlers, playbooks, connectors, log parsers, report templates, and compliance mappings — all updated monthly to address current threats.',
      ),
      NoteTopic(
        heading: 'Threat Hunting Principles',
        content:
            'Threat hunting is the proactive, human-led process of searching for threats that have evaded automated detection. While SIEM rules catch known attack patterns, threat hunters look for novel, sophisticated, or low-and-slow attacks that do not trigger any existing rules.\n\n'
            'The threat hunting process follows a hypothesis-driven model. A hunter starts with a hypothesis based on threat intelligence — for example, "A threat actor group known to target our industry uses PowerShell to establish persistence on Windows servers." The hunter then queries FortiAnalyzer for evidence of that specific behavior: PowerShell execution events, process creation logs, network connections from unexpected hosts, or other related artifacts.\n\n'
            'Threat hunting is fundamentally different from incident response. Incident response is reactive — you start from a known alert. Threat hunting is proactive — you start from a hypothesis and look for evidence that may or may not exist. A successful hunt either finds evidence of a threat (which then becomes an incident) or confirms the environment is clear of that specific threat pattern (which validates security controls).\n\n'
            'Tier 3 threat hunters use multiple FortiAnalyzer features in combination: the Threat Hunting log tab for broad searches across all log types; FortiView dashboards to identify statistical anomalies; the MITRE ATT&CK mappings in event handlers to understand what techniques are currently being observed; and FortiAI to accelerate query formulation and result interpretation.\n\n'
            'Key threat hunting techniques include: looking for impossible travel (the same user account logging in from two geographically distant locations within a short time period); hunting for beaconing patterns (network connections at regular intervals, often indicating command-and-control communication); identifying lateral movement (internal east-west traffic from workstations to servers on unusual ports); and searching for data staging and exfiltration (large outbound data transfers, especially to cloud storage or unusual destinations).',
      ),
      NoteTopic(
        heading: 'FortiAnalyzer Threat Hunting Interface',
        content:
            'FortiAnalyzer provides a dedicated Threat Hunting interface under Log View. The Threat Hunting tab is optimized for cross-log-source investigation, allowing hunters to search across all device logs simultaneously rather than searching one device at a time.\n\n'
            'The Threat Hunting interface supports advanced filtering and field selection. Hunters can search for specific IOCs — IP addresses, domains, file hashes, user accounts — across all logs in a single query. The results show matches from every log source, making it easy to see the full scope of activity associated with a suspicious artifact.\n\n'
            'FortiAnalyzer integrates IOC lookup directly into the investigation workflow. When reviewing a log entry, analysts can right-click on an IP address or domain and check it against FortiGuard Labs threat intelligence in real time. This immediately shows whether the address is on any known malicious lists, and if so, what threat actor or malware family it is associated with.\n\n'
            'The Incidents and Events module provides a central workspace for managing the findings from both automated detection (event handlers) and manual threat hunting. When a hunter finds evidence of a threat during manual investigation, they can create an incident directly from the log view, linking the relevant log entries to the new incident.\n\n'
            'FortiGuard SOCaaS is the managed service option for organizations that want expert threat hunting without building an in-house Tier 3 capability. Under SOCaaS, Fortinet security experts monitor the FortiAnalyzer environment 24 hours a day, 7 days a week, performing threat hunting and escalating confirmed threats to the customer\'s team for remediation.',
      ),
      NoteTopic(
        heading: 'Troubleshooting FortiAnalyzer',
        content:
            'Troubleshooting FortiAnalyzer requires familiarity with both the GUI diagnostic tools and the CLI command set.\n\n'
            'Common issues include: devices not sending logs (check network connectivity, log settings on the device, and whether the device is registered in FortiAnalyzer); logs arriving but not appearing in FortiView (check whether the device is in a Fabric ADOM for SIEM indexing); events not generating from known log activity (check whether the relevant event handler is enabled and correctly configured); and disk space issues (check the ADOM data policy and total storage usage).\n\n'
            'Key CLI diagnostic commands: "diagnose system print process" shows running processes; "diagnose test application logd" tests the log daemon; "diagnose sql status" shows the analytics database status; "diagnose fortilogd logdisk" shows disk usage per ADOM; and "get system status" shows system overview including serial number, firmware version, and uptime.\n\n'
            'The FortiAnalyzer Dashboard includes a System Resources widget showing CPU, memory, and disk utilization in real time. High CPU or memory usage may indicate that log ingestion rate is exceeding system capacity — a signal that the deployment needs to be scaled up or that excessive logging is configured on source devices.\n\n'
            'Log reception can be verified in the Device Manager. Each managed device shows its connection status and the timestamp of the last log received. If the last log timestamp is stale, it indicates a communication problem between the device and FortiAnalyzer.\n\n'
            'For connectivity troubleshooting, verify that FortiAnalyzer is reachable on UDP port 514 (for syslog) or TCP port 514 or 443 (for reliable logging). The source device must have FortiAnalyzer configured as a log server, and the device must be authorized in FortiAnalyzer (either pre-authorized or the administrator must accept the device registration).',
      ),
    ],
  ),

  StudyNote(
    chapter: 'Ch05 – Reports',
    title: 'Reports and Compliance',
    topics: [
      NoteTopic(
        heading: 'Reports Overview',
        content:
            'Reports in FortiAnalyzer transform raw log data into structured, human-readable documents that summarize security events, compliance status, network activity, and threat trends. Reports are essential for communicating security posture to management, satisfying audit requirements, and tracking the effectiveness of security controls over time.\n\n'
            'FortiAnalyzer includes a large library of pre-built report templates that cover common use cases. These include executive summary reports, compliance reports for HIPAA, SOX, PCI-DSS, and GDPR, threat analysis reports, network traffic reports, VPN usage reports, and user activity reports. These templates are designed to be useful out of the box with minimal configuration.\n\n'
            'Beyond built-in templates, administrators can create fully custom report definitions. A custom report is built by selecting one or more datasets (SQL queries that pull specific data from the analytics database), arranging them into report sections with charts and tables, adding text sections with custom narrative, and configuring the output format and layout.\n\n'
            'Reports can include a variety of chart types: time series line charts (showing trends over time), bar charts (comparing values across categories), pie charts (showing proportional distribution), and tables (showing raw summarized data). The FortiAnalyzer report engine generates these visuals automatically from the underlying query results.\n\n'
            'In a FortiAnalyzer Fabric deployment, the supervisor can generate reports that aggregate data from multiple member FortiAnalyzers. This allows a headquarters SOC to produce a single report covering all global sites, rather than generating and manually combining separate reports from each location.',
      ),
      NoteTopic(
        heading: 'Report Templates and Datasets',
        content:
            'A report template in FortiAnalyzer defines the structure and content of a report: which sections to include, which datasets (data queries) to run, how to visualize the results, and what text to include as narrative context.\n\n'
            'Templates are built from datasets. A dataset is an SQL query that extracts specific data from the FortiAnalyzer analytics database. FortiAnalyzer includes hundreds of built-in datasets. For example, there are datasets for "top source IPs by traffic volume," "antivirus detections by file type," "failed VPN authentication attempts by user," and many more. Administrators can create custom datasets using standard SQL syntax against the FortiAnalyzer schema.\n\n'
            'Each dataset result can be displayed as a chart or table in the report. Multiple datasets can appear in a single report, each as a separate section. The report builder allows drag-and-drop arrangement of sections, adjustment of chart types, and configuration of display options like the number of top-N results to show.\n\n'
            'Macros are another report element — they insert dynamic values like report generation time, ADOM name, time range covered, and FortiAnalyzer hostname. Macros ensure report headers and footers automatically reflect the current context without manual editing each time.\n\n'
            'The FortiGuard SOC Automation Content Pack includes additional report templates specifically designed for compliance and threat analysis. These templates incorporate up-to-date compliance mapping to regulations like PCI-DSS, HIPAA, and NIST, reducing the time required to prepare audit-ready documentation.',
      ),
      NoteTopic(
        heading: 'Report Scheduling and Output',
        content:
            'Reports can be generated on demand (run immediately) or on a schedule (run automatically at a defined time and frequency). Scheduling is essential for operational reports that need to be reviewed regularly — for example, a daily summary of security events delivered to the SOC manager each morning, or a monthly compliance report generated on the first of each month.\n\n'
            'Schedule options include: one-time (run once at a specific future date and time), daily (run every day at a specified time), weekly (run on specified days of the week), monthly (run on a specific date each month), and quarterly. Reports can also be configured to run when triggered by a specific event.\n\n'
            'Report output formats include PDF, HTML, XML, and CSV. PDF is the most common format for distributing reports to management and auditors — it is a fixed-layout document that preserves formatting. HTML can be useful for reports that are embedded in web portals. CSV exports the raw data from datasets, which is useful when downstream analysis in tools like Excel is needed.\n\n'
            'After generation, reports can be automatically emailed to a list of recipients. The email distribution list is configured per report definition. This ensures that the right stakeholders receive security reports without needing to log into FortiAnalyzer.\n\n'
            'Reports are stored in FortiAnalyzer and can be viewed through the GUI under Reports > Generated Reports. Historical report archives allow you to compare current metrics against previous periods, making it easy to identify trends and improvements in security posture over time.',
      ),
      NoteTopic(
        heading: 'Compliance Reporting',
        content:
            'Compliance reporting is one of the most important use cases for FortiAnalyzer in enterprise environments. Regulatory frameworks and security standards require organizations to demonstrate that specific security controls are in place, that logs are being collected, and that security incidents are being identified and addressed.\n\n'
            'FortiAnalyzer includes pre-built compliance report templates for major frameworks. The PCI-DSS (Payment Card Industry Data Security Standard) report templates cover requirements related to access control logging, network monitoring, and intrusion detection — critical for organizations that process payment card data. HIPAA templates focus on audit trails for access to electronic protected health information. GDPR templates document data processing activities and security incident detection.\n\n'
            'NIST Cybersecurity Framework (CSF) compliance reporting maps FortiAnalyzer capabilities to the five CSF functions: Identify, Protect, Detect, Respond, and Recover. ISO 27001 compliance reports map to the Annex A controls covering logging, monitoring, and incident management.\n\n'
            'A critical aspect of compliance reporting is demonstrating log completeness and integrity. FortiAnalyzer records when each device last sent logs, so gaps in log collection are visible in the Device Manager. Some compliance frameworks require evidence that logs have not been tampered with — FortiAnalyzer supports log file checksums and secure forwarding to external log archives for this purpose.\n\n'
            'Compliance reports should be reviewed not just by security teams but by legal, audit, and compliance teams. FortiAnalyzer\'s PDF output is formatted for non-technical audiences, using plain-language summaries alongside technical details.',
      ),
    ],
  ),

  StudyNote(
    chapter: 'Ch06 – Playbooks',
    title: 'Playbooks and SOAR Automation',
    topics: [
      NoteTopic(
        heading: 'What is a Playbook?',
        content:
            'A Playbook in FortiAnalyzer is an automated SOAR (Security Orchestration, Automation, and Response) workflow that defines a sequence of actions to execute in response to a security event. Playbooks bring consistency, speed, and scalability to incident response — ensuring that every alert of a given type is handled in exactly the same way, every time, without relying on an analyst to manually perform each step.\n\n'
            'The concept of a playbook comes from the traditional security operations practice of writing manual runbooks — step-by-step procedures for analysts to follow during specific types of incidents. A SOAR playbook automates that runbook, replacing manual steps with machine-executed API calls and logic.\n\n'
            'Consider a ransomware detection scenario without automation: a SIEM alert fires, an analyst receives a notification, the analyst logs into multiple tools to investigate, manually blocks the malicious IP on the firewall, manually creates an incident ticket, manually emails the IT team to isolate the affected host, and manually notifies management. This process might take 30 minutes to an hour. With a playbook, all these steps execute automatically in under a minute after the initial alert.\n\n'
            'Playbooks in FortiAnalyzer are built visually using a drag-and-drop workflow editor. The workflow is a directed graph: each node represents a step (trigger, action, condition, or loop), and edges represent the flow of execution between steps. The visual representation makes playbook logic easy to understand and audit, even for people who are not programmers.\n\n'
            'FortiGuard Labs distributes pre-built playbooks through the SOC Automation Content Pack, which requires the Security Automation Service license. These pre-built playbooks cover common scenarios like phishing response, malware containment, brute-force blocking, and vulnerability notification. New playbooks are added monthly to address emerging threats.',
      ),
      NoteTopic(
        heading: 'Playbook Components: Triggers',
        content:
            'Every playbook starts with a Trigger — the condition that causes the playbook to begin executing. The trigger is the first node in every playbook workflow. Without a trigger, a playbook never runs.\n\n'
            'FortiAnalyzer supports multiple trigger types. Event triggers fire when a specific event is generated by an event handler. For example, a playbook can be triggered whenever an event handler detects a brute-force login attack above a certain severity level. This is the most common trigger type for automated incident response.\n\n'
            'Incident triggers fire when an incident is created or updated. This is useful for playbooks that enrich newly created incidents — for example, automatically looking up all IP addresses in the incident against threat intelligence and appending the results to the incident notes.\n\n'
            'Schedule triggers fire at a defined time or on a recurring schedule, independent of any specific event. This is useful for playbooks that perform routine tasks — for example, generating a daily summary report and emailing it to the SOC manager every morning at 7 AM, or running a weekly cleanup of resolved incidents.\n\n'
            'Manual triggers allow an analyst to start a playbook on demand from the GUI. This is useful for playbooks that support analyst-initiated workflows — for example, an analyst might manually trigger an IOC enrichment playbook while investigating a suspicious IP address found in logs.\n\n'
            'Alert triggers (from external systems via webhooks) allow external systems to start FortiAnalyzer playbooks. For example, a third-party threat intelligence platform could send a webhook to FortiAnalyzer when a new critical IOC is discovered, triggering a playbook that immediately hunts for that IOC across all FortiAnalyzer logs.',
      ),
      NoteTopic(
        heading: 'Playbook Components: Tasks and Actions',
        content:
            'After the trigger, playbooks execute a sequence of Tasks. Each task is a discrete action performed by the playbook. Tasks can interact with FortiAnalyzer itself, with other Fortinet products, or with third-party systems through connectors.\n\n'
            'Fortinet-native actions include: blocking an IP address or URL on FortiGate, quarantining an endpoint through FortiClient EMS, creating or updating an incident in FortiAnalyzer, adding a tag or annotation to a log entry, running a FortiAnalyzer report, executing a CLI command on a FortiGate, and updating a FortiGuard dynamic address object to add a host to a quarantine group.\n\n'
            'Notification actions include: sending an email to specified recipients, posting a message to a Slack or Microsoft Teams channel, sending an SMS alert, and creating or updating a ticket in a service management system like ServiceNow, Jira, or PagerDuty.\n\n'
            'Logic tasks control the flow of playbook execution: conditional branches (if-then-else) allow the playbook to take different actions based on the characteristics of the triggering event; loops allow the playbook to iterate over a list of items (for example, performing the same enrichment check on each IP address in a list); and delay tasks pause execution for a specified time before proceeding (useful for waiting for a remediation action to take effect before verifying success).\n\n'
            'Data transformation tasks manipulate data within the playbook: extract a field value from a log entry, transform a string, perform a lookup in a table, or combine data from multiple sources. These are essential for preparing the right data to pass to downstream tasks.\n\n'
            'Enrichment tasks query external intelligence sources: look up an IP address in VirusTotal, check a domain against FortiGuard, query an Active Directory group membership, or retrieve asset information from a CMDB (Configuration Management Database).',
      ),
      NoteTopic(
        heading: 'Connectors',
        content:
            'Connectors are the integration components that allow FortiAnalyzer playbooks to communicate with external systems. A connector is essentially a pre-built API integration with a specific platform, configured with the authentication credentials and endpoint URLs needed to send requests to that platform.\n\n'
            'FortiAnalyzer includes built-in connectors for Fortinet products: FortiGate (for firewall policy and address object management), FortiClient EMS (for endpoint quarantine), FortiSandbox (for submitting files for dynamic analysis), and FortiManager (for configuration changes).\n\n'
            'Third-party connectors are available for common enterprise platforms: ServiceNow (IT service management), Jira (project and issue tracking), Slack and Microsoft Teams (communications), PagerDuty (on-call alerting), VirusTotal (threat intelligence), and many more. The SOC Automation Content Pack includes an expanding library of third-party connectors.\n\n'
            'Custom connectors can be created for any system that exposes a REST API. The custom connector definition specifies the base URL, authentication method (API key, OAuth, basic auth), and the specific API endpoints to use. Once defined, a custom connector can be used in any playbook just like a built-in connector.\n\n'
            'Connectors are configured with credentials at the system level (under Playbooks > Connectors) and then referenced by name in playbook tasks. This separation of credentials from playbook logic means that if credentials change, you update the connector configuration once rather than editing every playbook that uses it.',
      ),
      NoteTopic(
        heading: 'Building and Managing Playbooks',
        content:
            'Playbooks are created and managed under the Playbooks menu in the FortiAnalyzer GUI. The playbook editor provides a visual canvas where you drag and drop nodes from a palette to build the workflow.\n\n'
            'Creating a new playbook starts by selecting the trigger type and configuring the trigger conditions. For an event trigger, you select which event categories and severity levels will fire the playbook. You can add filters to further limit when the playbook runs — for example, only triggering for events associated with a specific subnet or device group.\n\n'
            'After the trigger, you add task nodes and connect them with arrows to define the execution flow. Each task node has a configuration panel where you specify the action, input parameters, and output variable name. Output variables capture the results of tasks (like the response from an API call) so they can be used by subsequent tasks.\n\n'
            'Testing is critical before deploying a playbook to production. FortiAnalyzer provides a test execution mode where you can run the playbook against a real or simulated event and observe each task\'s execution and output. This helps identify logic errors, incorrect API parameters, or missing connector credentials before the playbook handles real incidents.\n\n'
            'Playbook monitoring is available under the Playbook Audit Log, which records every playbook execution: when it started, which event triggered it, what actions were taken, whether each task succeeded or failed, and how long the entire workflow took. This audit log is essential for compliance (proving automated response actions were taken) and for troubleshooting failed playbooks.\n\n'
            'Playbooks can be enabled or disabled individually. During maintenance windows or when an integration is temporarily unavailable, specific playbooks can be disabled without affecting others. Playbooks can also be cloned — copying an existing playbook as a starting point for a new, similar workflow is much faster than building from scratch.',
      ),
    ],
  ),

  StudyNote(
    chapter: 'Supplementary – FortiOS Logging',
    title: 'FortiOS Logging Configuration',
    topics: [
      NoteTopic(
        heading: 'FortiOS Log Architecture',
        content:
            'FortiOS is the operating system that runs on FortiGate firewalls. Understanding how FortiOS generates and sends logs is fundamental because FortiGate is typically the primary log source in a Fortinet environment — it sees all traffic entering and leaving the network and applies all UTM security scanning.\n\n'
            'FortiOS can send logs to multiple destinations simultaneously. The primary destinations are: FortiAnalyzer (the recommended destination for full SIEM and analytics capabilities), FortiManager (for centralized management environments), a local disk (stored on the FortiGate\'s own storage — limited retention), memory (fastest, but logs are lost on reboot), and syslog servers (for integration with non-Fortinet SIEMs).\n\n'
            'The two main protocols for sending logs from FortiGate to FortiAnalyzer are Reliable Logging and UDP Syslog. Reliable Logging uses an encrypted, TCP-based connection that provides guaranteed delivery — if the connection is interrupted, FortiGate buffers logs and resends them when the connection is restored. This is strongly preferred for production deployments where log completeness is important for compliance or forensics.\n\n'
            'UDP Syslog is a connectionless protocol that sends log messages without acknowledgment. It is faster and requires less overhead, but there is no guarantee that every log is received — network congestion or packet loss can cause log entries to be silently dropped. UDP syslog is sometimes used in high-performance environments where the performance overhead of reliable logging is a concern, or for integration with legacy syslog servers.\n\n'
            'When FortiGate connects to FortiAnalyzer, the device must be authorized in FortiAnalyzer. The administrator either pre-registers the device (configures the FortiGate serial number and IP in FortiAnalyzer before the device connects) or approves an incoming authorization request when the FortiGate first tries to connect. The connection between FortiGate and FortiAnalyzer uses OFTP (Optimized Fabric Transfer Protocol) over SSL, ensuring log data is encrypted in transit.',
      ),
      NoteTopic(
        heading: 'Log Severity Levels',
        content:
            'FortiOS uses an eight-level severity hierarchy for classifying log messages, from most critical to most verbose. Understanding these levels is important because they determine which messages are stored and forwarded — logging every severity level generates enormous data volumes, while logging only the highest severities may miss important context.\n\n'
            'The eight severity levels in order from highest to lowest are: Emergency (system is unusable — the most critical possible condition), Alert (immediate action required — something requires human attention right now), Critical (critical conditions that could affect system stability), Error (error conditions that require attention but the system is still functioning), Warning (warning conditions that may indicate a future problem), Notification (normal but significant events that are worth recording), Information (general informational messages about normal system operation), and Debug (detailed debugging information, primarily used by Fortinet support and developers during troubleshooting).\n\n'
            'When configuring the log severity level on FortiGate, you select a minimum level. FortiOS logs all messages at the selected level AND all levels above it (higher severity). For example, configuring the level to "Warning" means FortiOS logs Warning, Error, Critical, Alert, and Emergency messages, but not Notification, Information, or Debug.\n\n'
            'For production environments, most organizations configure logging at the Notification or Information level to capture routine activity alongside significant events. Debug level should never be enabled in production for extended periods — it generates massive log volumes and can impact FortiGate performance.\n\n'
            'Log severity is distinct from the severity assigned to security incidents in FortiAnalyzer. A FortiGate might send an "Information" level event log about an administrative login, but if that login happens at 3 AM from an unusual country, FortiAnalyzer\'s event handler might classify the resulting SIEM alert as "High" severity.',
      ),
      NoteTopic(
        heading: 'Traffic Logs',
        content:
            'Traffic logs record every network session that passes through or is processed by the FortiGate. These logs are the most voluminous but also the most valuable for understanding network activity and investigating security incidents.\n\n'
            'FortiOS generates four types of traffic logs. Forward traffic logs record sessions that pass through the FortiGate (from one interface to another) — this is the primary category and captures all client-to-internet, client-to-server, and site-to-site traffic. Each forward traffic log entry includes: the source IP and port, destination IP and port, protocol, application identified by application control, policy ID that permitted or denied the session, bytes sent and received, session duration, and the action (allow, deny, close).\n\n'
            'Local traffic logs record sessions destined for the FortiGate itself — management connections like HTTPS access to the GUI, SSH sessions, RADIUS and LDAP authentication queries, SNMP polls, and DNS queries handled by the FortiGate\'s local DNS service. Monitoring local traffic is important for detecting unauthorized management access attempts.\n\n'
            'Sniffer traffic logs record traffic captured by the FortiGate\'s built-in packet capture (sniffer) interface. These logs are used during troubleshooting to capture and analyze specific traffic without deploying external packet capture hardware. Multicast traffic logs record multicast sessions, which are important in environments using protocols like PIM, IGMP, or multicast video streaming.\n\n'
            'Traffic logging can be configured per firewall policy. This is critical for performance management: logging every session on a high-throughput policy can overwhelm FortiAnalyzer with millions of log entries per day. Best practice is to enable logging selectively: always log all traffic on internet-facing policies, selectively log critical internal traffic, and consider whether to log trusted internal-to-internal traffic based on your threat model and storage capacity.',
      ),
      NoteTopic(
        heading: 'Security (UTM) Logs',
        content:
            'Security logs — also called UTM logs for Unified Threat Management — are generated when FortiGate\'s security scanning engines inspect traffic and take action. Unlike traffic logs that record every session, UTM logs are event-driven: they only appear when a scanning engine detects something noteworthy.\n\n'
            'IPS (Intrusion Prevention System) logs are generated when the IPS engine detects a pattern matching a known attack signature. Each IPS log includes the signature name and ID, the CVE (Common Vulnerabilities and Exposures) number if applicable, the severity, the action taken (allow, drop, reset, block), and the source and destination of the attack attempt. IPS logs are critical for identifying active exploitation attempts.\n\n'
            'Antivirus logs are generated when the antivirus engine detects malware in HTTP downloads, email attachments, FTP file transfers, or other scanned content. The log includes the malware name, the file name, the URL or transfer path, and the action taken (block, quarantine, allow with warning).\n\n'
            'Web filter logs record when a user attempts to access a URL that is blocked or monitored by the web filtering policy. They include the URL, the FortiGuard web category (for example, "Games" or "Malicious Websites"), and whether the action was block, warn, or monitor.\n\n'
            'Application control logs are generated when the deep packet inspection engine identifies specific applications in traffic. These logs identify what applications users are running — social media, video streaming, file sharing, remote desktop tools, and potentially unwanted applications. Each log entry maps the traffic to a specific application ID from the FortiGuard application database.\n\n'
            'Email filter logs come from FortiMail or from FortiGate\'s built-in email scanning. They record spam verdicts, phishing detections, and malicious attachment blocks. Data Loss Prevention (DLP) logs record when the DLP engine detects sensitive data patterns (credit card numbers, social security numbers, keywords) being transmitted in a way that violates policy.',
      ),
      NoteTopic(
        heading: 'Event Logs',
        content:
            'Event logs record operational events on the FortiGate device itself — configuration changes, administrator actions, system state transitions, and protocol-level events. Unlike traffic and UTM logs that record what happened on the network, event logs record what happened to the FortiGate.\n\n'
            'System event logs capture device-level events: FortiGate reboots, high availability state changes, disk usage warnings, firmware upgrades, certificate expirations, and system resource alerts. These logs are essential for understanding when and why a FortiGate behaved unexpectedly.\n\n'
            'Administrator event logs record every administrative action: logins and logouts (including the authentication method and source IP), configuration changes (with before-and-after values where possible), and CLI commands executed. Administrator event logs are critical for security audit trails — they prove who made configuration changes and when.\n\n'
            'VPN event logs record IPsec and SSL-VPN tunnel establishment, teardown, authentication failures, and certificate validation events. These logs are important for both troubleshooting VPN connectivity issues and detecting unauthorized VPN access attempts.\n\n'
            'User authentication event logs record RADIUS, LDAP, and local authentication attempts — successful logins, failed logins, account lockouts, and group membership changes. These logs feed directly into SIEM rules for detecting brute-force attacks and unauthorized access.\n\n'
            'Endpoint event logs record events from FortiClient-managed endpoints: endpoint registration and deregistration, compliance posture changes, vulnerability scan results, and endpoint quarantine actions. High Availability (HA) event logs record failovers between HA cluster members, synchronization events, and cluster formation activities. Router event logs capture dynamic routing protocol events (BGP session changes, OSPF adjacency events) relevant to network operations.',
      ),
    ],
  ),
];
