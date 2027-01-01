-- CreateEnum
CREATE TYPE "UserStatus" AS ENUM ('ACTIVE', 'INACTIVE', 'SUSPENDED', 'PENDING_VERIFICATION', 'DELETED');

-- CreateEnum
CREATE TYPE "SessionStatus" AS ENUM ('ACTIVE', 'EXPIRED', 'REVOKED', 'LOGGED_OUT');

-- CreateEnum
CREATE TYPE "ProjectStatus" AS ENUM ('ACTIVE', 'ARCHIVED', 'CLOSED', 'DRAFT');

-- CreateEnum
CREATE TYPE "InvestigationStatus" AS ENUM ('OPEN', 'IN_PROGRESS', 'PENDING_REVIEW', 'RESOLVED', 'CLOSED', 'ARCHIVED');

-- CreateEnum
CREATE TYPE "AuditAction" AS ENUM ('CREATE', 'READ', 'UPDATE', 'DELETE', 'LOGIN', 'LOGOUT', 'EXPORT', 'IMPORT', 'ASSIGN', 'ESCALATE', 'ARCHIVE', 'RESTORE');

-- CreateEnum
CREATE TYPE "AssetType" AS ENUM ('SERVER', 'WORKSTATION', 'ROUTER', 'SWITCH', 'FIREWALL', 'MOBILE', 'IOT', 'CLOUD', 'UNKNOWN', 'OTHER');

-- CreateEnum
CREATE TYPE "FindingSeverity" AS ENUM ('INFO', 'LOW', 'MEDIUM', 'HIGH', 'CRITICAL');

-- CreateEnum
CREATE TYPE "FindingStatus" AS ENUM ('OPEN', 'CONFIRMED', 'SUPPRESSED', 'FALSE_POSITIVE', 'RESOLVED', 'CLOSED');

-- CreateEnum
CREATE TYPE "AlertSeverity" AS ENUM ('INFO', 'LOW', 'MEDIUM', 'HIGH', 'CRITICAL');

-- CreateEnum
CREATE TYPE "AlertStatus" AS ENUM ('NEW', 'OPEN', 'ACKNOWLEDGED', 'IN_PROGRESS', 'RESOLVED', 'CLOSED', 'SUPPRESSED');

-- CreateEnum
CREATE TYPE "TimelineEventType" AS ENUM ('OBSERVED', 'IDENTITY_MATCH', 'IDENTITY_CREATED', 'RELATIONSHIP_CREATED', 'RELATIONSHIP_UPDATED', 'EVIDENCE_ADDED', 'HISTORY_CREATED', 'ALERT_GENERATED', 'FINDING_CREATED', 'MITRE_MAPPED', 'ATTACK_PATTERN', 'ATTACK_CHAIN', 'BLAST_RADIUS', 'LATERAL_MOVEMENT', 'PIVOT', 'CHOKE_POINT', 'MANUAL_ACTION');

-- CreateEnum
CREATE TYPE "EvidenceType" AS ENUM ('PACKET', 'LOG', 'FILE', 'REGISTRY', 'PROCESS', 'IOC', 'ARTIFACT', 'METRIC', 'USER_INPUT', 'OTHER');

-- CreateEnum
CREATE TYPE "ReportStatus" AS ENUM ('DRAFT', 'READY', 'PUBLISHED', 'ARCHIVED');

-- CreateEnum
CREATE TYPE "ConversationStatus" AS ENUM ('ACTIVE', 'ARCHIVED', 'COMPLETED', 'DELETED');

-- CreateEnum
CREATE TYPE "ExecutionStatus" AS ENUM ('ACTIVE', 'COMPLETED', 'FAILED', 'PENDING');

-- CreateEnum
CREATE TYPE "ProviderStatus" AS ENUM ('ACTIVE', 'INACTIVE', 'DEGRADED');

-- CreateEnum
CREATE TYPE "StreamingStatus" AS ENUM ('ACTIVE', 'COMPLETED', 'FAILED', 'PENDING');

-- CreateEnum
CREATE TYPE "ReasoningStatus" AS ENUM ('ACTIVE', 'COMPLETED', 'FAILED', 'PENDING');

-- CreateEnum
CREATE TYPE "PromptStatus" AS ENUM ('ACTIVE', 'ARCHIVED', 'DRAFT');

-- CreateEnum
CREATE TYPE "MemoryStatus" AS ENUM ('ACTIVE', 'INACTIVE', 'ARCHIVED');

-- CreateEnum
CREATE TYPE "ContextStatus" AS ENUM ('ACTIVE', 'INACTIVE', 'ARCHIVED');

-- CreateEnum
CREATE TYPE "ProviderType" AS ENUM ('CLOUD', 'LOCAL', 'HYBRID');

-- CreateEnum
CREATE TYPE "MitreTacticType" AS ENUM ('RECONNAISSANCE', 'RESOURCE_DEVELOPMENT', 'INITIAL_ACCESS', 'EXECUTION', 'PERSISTENCE', 'PRIVILEGE_ESCALATION', 'DEFENSE_EVASION', 'CREDENTIAL_ACCESS', 'DISCOVERY', 'LATERAL_MOVEMENT', 'COLLECTION', 'COMMAND_AND_CONTROL', 'EXFILTRATION', 'IMPACT');

-- CreateEnum
CREATE TYPE "CVESeverity" AS ENUM ('NONE', 'LOW', 'MEDIUM', 'HIGH', 'CRITICAL');

-- CreateEnum
CREATE TYPE "IOCType" AS ENUM ('IP', 'DOMAIN', 'URL', 'HASH_MD5', 'HASH_SHA1', 'HASH_SHA256', 'EMAIL', 'FILE_PATH', 'MUTEX', 'REGISTRY_KEY');

-- CreateEnum
CREATE TYPE "IOCStatus" AS ENUM ('ACTIVE', 'INACTIVE', 'FALSE_POSITIVE', 'SUSPICIOUS', 'REVOKED');

-- CreateEnum
CREATE TYPE "ThreatLevel" AS ENUM ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL');

-- CreateEnum
CREATE TYPE "ThreatStatus" AS ENUM ('ACTIVE', 'INACTIVE', 'MONITORED', 'UNKNOWN');

-- CreateEnum
CREATE TYPE "CampaignStatus" AS ENUM ('ACTIVE', 'INACTIVE', 'COMPLETED', 'PAUSED');

-- CreateEnum
CREATE TYPE "RelationshipType" AS ENUM ('EXPLOITS', 'USES', 'ATTRIBUTED_TO', 'ASSOCIATED_WITH', 'TARGETS');

-- CreateEnum
CREATE TYPE "PlaybookStatus" AS ENUM ('DRAFT', 'ACTIVE', 'DEPRECATED', 'ARCHIVED');

-- CreateEnum
CREATE TYPE "RuleStatus" AS ENUM ('DRAFT', 'ACTIVE', 'DISABLED', 'ARCHIVED');

-- CreateEnum
CREATE TYPE "AutomationStatus" AS ENUM ('DRAFT', 'ACTIVE', 'DISABLED', 'ARCHIVED');

-- CreateEnum
CREATE TYPE "AutomationExecutionStatus" AS ENUM ('PENDING', 'ACTIVE', 'COMPLETED', 'FAILED');

-- CreateEnum
CREATE TYPE "WorkflowExecutionStatus" AS ENUM ('QUEUED', 'RUNNING', 'COMPLETED', 'FAILED', 'ABORTED');

-- CreateEnum
CREATE TYPE "CaseStatus" AS ENUM ('OPEN', 'IN_PROGRESS', 'ON_HOLD', 'RESOLVED', 'CLOSED');

-- CreateEnum
CREATE TYPE "CaseExecutionStatus" AS ENUM ('PENDING', 'ACTIVE', 'COMPLETED', 'FAILED');

-- CreateEnum
CREATE TYPE "RuleSeverity" AS ENUM ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL');

-- CreateEnum
CREATE TYPE "CasePriority" AS ENUM ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL');

-- CreateEnum
CREATE TYPE "AutomationTriggerType" AS ENUM ('FINDING_CREATED', 'ALERT_CREATED', 'RULE_MATCHED', 'PLAYBOOK_SELECTED', 'TIMELINE_EVENT', 'MANUAL');

-- CreateEnum
CREATE TYPE "StepType" AS ENUM ('MANUAL', 'AUTOMATED', 'VERIFICATION', 'CONTAINMENT', 'ERADICATION', 'RECOVERY', 'CREATED', 'ASSIGNED', 'INVESTIGATED', 'CONTAINED', 'ERADICATED', 'RECOVERED', 'CLOSED', 'CREATE_ALERT', 'CREATE_TIMELINE_EVENT', 'START_PLAYBOOK', 'UPDATE_FINDING', 'UPDATE_ALERT', 'TAG_INVESTIGATION');

-- CreateEnum
CREATE TYPE "NotificationStatus" AS ENUM ('READ', 'UNREAD', 'ARCHIVED');

-- CreateEnum
CREATE TYPE "NotificationType" AS ENUM ('SYSTEM', 'ALERT', 'TASK', 'MENTION', 'COMMENT');

-- CreateEnum
CREATE TYPE "AttachmentType" AS ENUM ('FILE', 'IMAGE', 'PDF', 'LOG', 'PCAP', 'OTHER');

-- CreateEnum
CREATE TYPE "AttachmentStatus" AS ENUM ('ACTIVE', 'DELETED', 'PENDING');

-- CreateEnum
CREATE TYPE "CommentVisibility" AS ENUM ('PUBLIC', 'PRIVATE', 'TEAM');

-- CreateEnum
CREATE TYPE "PreferenceType" AS ENUM ('THEME', 'NOTIFICATIONS', 'DASHBOARD', 'GENERAL');

-- CreateEnum
CREATE TYPE "ActivityType" AS ENUM ('CREATE', 'UPDATE', 'DELETE', 'LOGIN', 'LOGOUT', 'EXECUTE', 'OTHER');

-- CreateEnum
CREATE TYPE "ApiKeyStatus" AS ENUM ('ACTIVE', 'REVOKED', 'EXPIRED');

-- CreateEnum
CREATE TYPE "SettingScope" AS ENUM ('GLOBAL', 'PROJECT', 'USER');

-- CreateEnum
CREATE TYPE "FavoriteType" AS ENUM ('PROJECT', 'INVESTIGATION', 'PLAYBOOK', 'RULE', 'AUTOMATION', 'CASE_FLOW');

-- CreateTable
CREATE TABLE "system_health" (
    "id" UUID NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'OK',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "system_health_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "permissions" (
    "id" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "displayName" TEXT NOT NULL,
    "description" TEXT,
    "resource" TEXT NOT NULL,
    "action" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "permissions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "roles" (
    "id" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "displayName" TEXT NOT NULL,
    "description" TEXT,
    "isSystem" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "roles_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "role_permissions" (
    "id" UUID NOT NULL,
    "roleId" UUID NOT NULL,
    "permissionId" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "role_permissions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "users" (
    "id" UUID NOT NULL,
    "email" TEXT NOT NULL,
    "username" TEXT NOT NULL,
    "displayName" TEXT NOT NULL,
    "passwordHash" TEXT NOT NULL,
    "status" "UserStatus" NOT NULL DEFAULT 'PENDING_VERIFICATION',
    "avatarUrl" TEXT,
    "timezone" TEXT NOT NULL DEFAULT 'UTC',
    "lastLoginAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "users_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "user_roles" (
    "id" UUID NOT NULL,
    "userId" UUID NOT NULL,
    "roleId" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "user_roles_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "sessions" (
    "id" UUID NOT NULL,
    "userId" UUID NOT NULL,
    "tokenHash" TEXT NOT NULL,
    "status" "SessionStatus" NOT NULL DEFAULT 'ACTIVE',
    "ipAddress" TEXT,
    "userAgent" TEXT,
    "expiresAt" TIMESTAMP(3) NOT NULL,
    "revokedAt" TIMESTAMP(3),
    "lastActiveAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "sessions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "projects" (
    "id" UUID NOT NULL,
    "ownerId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "status" "ProjectStatus" NOT NULL DEFAULT 'ACTIVE',
    "tags" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "metadata" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "projects_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "investigations" (
    "id" UUID NOT NULL,
    "projectId" UUID NOT NULL,
    "ownerId" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT,
    "status" "InvestigationStatus" NOT NULL DEFAULT 'OPEN',
    "priority" INTEGER NOT NULL DEFAULT 2,
    "tags" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "metadata" JSONB,
    "startedAt" TIMESTAMP(3),
    "resolvedAt" TIMESTAMP(3),
    "closedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "investigations_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "audit_logs" (
    "id" UUID NOT NULL,
    "userId" UUID NOT NULL,
    "projectId" UUID,
    "action" "AuditAction" NOT NULL,
    "resourceType" TEXT NOT NULL,
    "resourceId" TEXT,
    "description" TEXT,
    "ipAddress" TEXT,
    "userAgent" TEXT,
    "metadata" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "audit_logs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "assets" (
    "id" UUID NOT NULL,
    "projectId" UUID NOT NULL,
    "investigationId" UUID NOT NULL,
    "macAddress" TEXT,
    "hostname" TEXT,
    "deviceName" TEXT,
    "vendor" TEXT,
    "operatingSystem" TEXT,
    "currentIp" TEXT,
    "currentStatus" TEXT,
    "type" "AssetType" NOT NULL DEFAULT 'UNKNOWN',
    "riskScore" DOUBLE PRECISION NOT NULL DEFAULT 0.0,
    "confidence" DOUBLE PRECISION NOT NULL DEFAULT 100.0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "assets_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "evidence" (
    "id" UUID NOT NULL,
    "projectId" UUID NOT NULL,
    "investigationId" UUID NOT NULL,
    "assetId" UUID,
    "findingId" UUID,
    "fieldName" TEXT NOT NULL,
    "fieldValue" TEXT NOT NULL,
    "sourceType" TEXT NOT NULL,
    "type" "EvidenceType" NOT NULL DEFAULT 'OTHER',
    "rawValue" TEXT,
    "observedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "confidence" INTEGER NOT NULL DEFAULT 100,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "evidence_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "timeline_events" (
    "id" UUID NOT NULL,
    "projectId" UUID NOT NULL,
    "investigationId" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT,
    "type" "TimelineEventType" NOT NULL DEFAULT 'OBSERVED',
    "eventTimestamp" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "timeline_events_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "findings" (
    "id" UUID NOT NULL,
    "projectId" UUID NOT NULL,
    "investigationId" UUID NOT NULL,
    "assetId" UUID,
    "title" TEXT NOT NULL,
    "description" TEXT,
    "category" TEXT NOT NULL DEFAULT 'OTHER',
    "severity" "FindingSeverity" NOT NULL DEFAULT 'MEDIUM',
    "status" "FindingStatus" NOT NULL DEFAULT 'OPEN',
    "riskScore" DOUBLE PRECISION NOT NULL DEFAULT 0.0,
    "confidence" DOUBLE PRECISION NOT NULL DEFAULT 100.0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "findings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "alerts" (
    "id" UUID NOT NULL,
    "projectId" UUID NOT NULL,
    "investigationId" UUID NOT NULL,
    "findingId" UUID,
    "title" TEXT NOT NULL,
    "description" TEXT,
    "severity" "AlertSeverity" NOT NULL DEFAULT 'MEDIUM',
    "status" "AlertStatus" NOT NULL DEFAULT 'NEW',
    "source" TEXT NOT NULL DEFAULT 'FINDING',
    "riskScore" DOUBLE PRECISION NOT NULL DEFAULT 0.0,
    "confidence" DOUBLE PRECISION NOT NULL DEFAULT 100.0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "alerts_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "attack_graph_nodes" (
    "id" UUID NOT NULL,
    "projectId" UUID NOT NULL,
    "investigationId" UUID NOT NULL,
    "label" TEXT NOT NULL,
    "type" TEXT NOT NULL DEFAULT 'host',
    "x" DOUBLE PRECISION,
    "y" DOUBLE PRECISION,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "attack_graph_nodes_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "attack_graph_edges" (
    "id" UUID NOT NULL,
    "projectId" UUID NOT NULL,
    "investigationId" UUID NOT NULL,
    "sourceNodeId" UUID NOT NULL,
    "targetNodeId" UUID NOT NULL,
    "label" TEXT,
    "weight" DOUBLE PRECISION NOT NULL DEFAULT 1.0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "attack_graph_edges_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "notes" (
    "id" UUID NOT NULL,
    "projectId" UUID NOT NULL,
    "investigationId" UUID NOT NULL,
    "title" TEXT,
    "content" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "notes_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "reports" (
    "id" UUID NOT NULL,
    "projectId" UUID NOT NULL,
    "investigationId" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "type" TEXT NOT NULL DEFAULT 'SUMMARY',
    "status" "ReportStatus" NOT NULL DEFAULT 'DRAFT',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "reports_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "conversations" (
    "id" UUID NOT NULL,
    "projectId" UUID NOT NULL,
    "investigationId" UUID,
    "userId" UUID,
    "title" TEXT NOT NULL,
    "status" "ConversationStatus" NOT NULL DEFAULT 'ACTIVE',
    "summary" TEXT,
    "tags" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "contextSize" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "conversations_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "conversation_messages" (
    "id" UUID NOT NULL,
    "conversationId" UUID NOT NULL,
    "parentMessageId" UUID,
    "role" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "conversation_messages_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "session_memories" (
    "id" UUID NOT NULL,
    "conversationId" UUID NOT NULL,
    "investigationId" UUID,
    "projectId" UUID NOT NULL,
    "userId" UUID,
    "status" "MemoryStatus" NOT NULL DEFAULT 'ACTIVE',
    "contextSize" INTEGER NOT NULL DEFAULT 0,
    "sessionName" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "session_memories_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "memory_entries" (
    "id" UUID NOT NULL,
    "memoryId" UUID NOT NULL,
    "memoryType" TEXT NOT NULL,
    "state" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "importanceScore" DOUBLE PRECISION NOT NULL,
    "confidence" DOUBLE PRECISION NOT NULL,
    "sourceId" TEXT,
    "tags" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "memory_entries_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "context_windows" (
    "id" UUID NOT NULL,
    "investigationId" UUID,
    "conversationId" UUID,
    "projectId" UUID NOT NULL,
    "userId" UUID,
    "status" "ContextStatus" NOT NULL DEFAULT 'ACTIVE',
    "contextSize" INTEGER NOT NULL DEFAULT 0,
    "windowName" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "context_windows_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "context_entries" (
    "id" UUID NOT NULL,
    "contextId" UUID NOT NULL,
    "source" TEXT NOT NULL,
    "priority" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "referenceId" TEXT NOT NULL,
    "importanceScore" DOUBLE PRECISION NOT NULL,
    "confidence" DOUBLE PRECISION NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "context_entries_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "prompt_assemblies" (
    "id" UUID NOT NULL,
    "reasoningId" UUID,
    "contextId" UUID,
    "investigationId" UUID NOT NULL,
    "projectId" UUID NOT NULL,
    "userId" UUID,
    "systemPrompt" TEXT NOT NULL,
    "userPrompt" TEXT NOT NULL,
    "maxTokens" INTEGER NOT NULL DEFAULT 8192,
    "reservedTokens" INTEGER NOT NULL DEFAULT 1024,
    "processingTimeMs" INTEGER NOT NULL DEFAULT 0,
    "status" "PromptStatus" NOT NULL DEFAULT 'ACTIVE',
    "promptName" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "prompt_assemblies_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "prompt_sections" (
    "id" UUID NOT NULL,
    "promptId" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "priority" INTEGER NOT NULL DEFAULT 50,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "prompt_sections_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "reasoning_sessions" (
    "id" UUID NOT NULL,
    "projectId" UUID NOT NULL,
    "investigationId" UUID NOT NULL,
    "userId" UUID,
    "decision" TEXT,
    "overallConfidence" DOUBLE PRECISION NOT NULL DEFAULT 0.0,
    "overallRisk" DOUBLE PRECISION NOT NULL DEFAULT 0.0,
    "status" "ReasoningStatus" NOT NULL DEFAULT 'ACTIVE',
    "sessionName" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "reasoning_sessions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "reasoning_steps" (
    "id" UUID NOT NULL,
    "reasoningId" UUID NOT NULL,
    "stepNumber" INTEGER NOT NULL,
    "stage" TEXT NOT NULL,
    "inputSummary" TEXT NOT NULL,
    "outputSummary" TEXT NOT NULL,
    "confidence" DOUBLE PRECISION NOT NULL,
    "evidenceIds" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "findingIds" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "alertIds" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "relationshipIds" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "timelineEventIds" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "reasoning_steps_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "providers" (
    "id" UUID NOT NULL,
    "providerName" TEXT NOT NULL,
    "displayName" TEXT NOT NULL,
    "apiVersion" TEXT NOT NULL,
    "endpoint" TEXT NOT NULL,
    "defaultModel" TEXT NOT NULL,
    "enabled" BOOLEAN NOT NULL DEFAULT true,
    "priority" INTEGER NOT NULL DEFAULT 50,
    "healthScore" DOUBLE PRECISION NOT NULL DEFAULT 100.0,
    "providerType" "ProviderType" NOT NULL DEFAULT 'CLOUD',
    "status" "ProviderStatus" NOT NULL DEFAULT 'ACTIVE',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "providers_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "provider_models" (
    "id" UUID NOT NULL,
    "providerId" UUID NOT NULL,
    "modelName" TEXT NOT NULL,
    "alias" TEXT,
    "streaming" BOOLEAN NOT NULL DEFAULT false,
    "toolCalling" BOOLEAN NOT NULL DEFAULT false,
    "jsonMode" BOOLEAN NOT NULL DEFAULT false,
    "vision" BOOLEAN NOT NULL DEFAULT false,
    "embeddings" BOOLEAN NOT NULL DEFAULT false,
    "maxContextTokens" INTEGER NOT NULL DEFAULT 8192,
    "maxOutputTokens" INTEGER NOT NULL DEFAULT 4096,
    "enabled" BOOLEAN NOT NULL DEFAULT true,
    "priority" INTEGER NOT NULL DEFAULT 50,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "provider_models_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "executions" (
    "id" UUID NOT NULL,
    "providerId" UUID NOT NULL,
    "providerModelId" UUID,
    "systemPrompt" TEXT NOT NULL,
    "userPrompt" TEXT NOT NULL,
    "temperature" DOUBLE PRECISION NOT NULL DEFAULT 0.0,
    "maxTokens" INTEGER NOT NULL DEFAULT 1024,
    "stream" BOOLEAN NOT NULL DEFAULT false,
    "strategy" TEXT NOT NULL DEFAULT 'priority',
    "projectId" UUID,
    "investigationId" UUID,
    "userId" UUID,
    "status" "ExecutionStatus" NOT NULL DEFAULT 'ACTIVE',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "executions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "execution_usages" (
    "id" UUID NOT NULL,
    "executionId" UUID NOT NULL,
    "promptTokens" INTEGER NOT NULL,
    "completionTokens" INTEGER NOT NULL,
    "totalTokens" INTEGER NOT NULL,
    "estimatedCost" DOUBLE PRECISION NOT NULL,
    "latencyMs" INTEGER NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "execution_usages_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "streaming_sessions" (
    "id" UUID NOT NULL,
    "executionId" UUID,
    "streamName" TEXT,
    "status" "StreamingStatus" NOT NULL DEFAULT 'ACTIVE',
    "projectId" UUID,
    "investigationId" UUID,
    "userId" UUID,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "streaming_sessions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "streaming_chunks" (
    "id" UUID NOT NULL,
    "streamingId" UUID NOT NULL,
    "sequenceNumber" INTEGER NOT NULL,
    "content" TEXT NOT NULL,
    "finishReason" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "streaming_chunks_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "mitre_tactics" (
    "id" UUID NOT NULL,
    "tacticKey" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "tacticType" "MitreTacticType" NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "mitre_tactics_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "mitre_techniques" (
    "id" UUID NOT NULL,
    "tacticId" UUID,
    "mitreId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "detection" TEXT,
    "platforms" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "references" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "severity" "CVESeverity" NOT NULL DEFAULT 'MEDIUM',
    "dataSource" TEXT,
    "revoked" BOOLEAN NOT NULL DEFAULT false,
    "deprecated" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "mitre_techniques_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "mitre_mitigations" (
    "id" UUID NOT NULL,
    "mitreId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "mitre_mitigations_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "cves" (
    "id" UUID NOT NULL,
    "cveId" TEXT NOT NULL,
    "description" TEXT,
    "severity" "CVESeverity" NOT NULL,
    "cvssScore" DOUBLE PRECISION NOT NULL,
    "publishedDate" TIMESTAMP(3),
    "modifiedDate" TIMESTAMP(3),
    "references" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "affectedPlatforms" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "exploited" BOOLEAN NOT NULL DEFAULT false,
    "patched" BOOLEAN NOT NULL DEFAULT false,
    "vendor" TEXT,
    "product" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "cves_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "cvss_details" (
    "id" UUID NOT NULL,
    "cveId" UUID NOT NULL,
    "baseScore" DOUBLE PRECISION NOT NULL,
    "severity" "CVESeverity" NOT NULL,
    "vectorString" TEXT,
    "exploitabilityScore" DOUBLE PRECISION,
    "impactScore" DOUBLE PRECISION,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "cvss_details_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "affected_products" (
    "id" UUID NOT NULL,
    "cveId" UUID NOT NULL,
    "vendor" TEXT NOT NULL,
    "product" TEXT NOT NULL,
    "productVersion" TEXT,
    "patched" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "affected_products_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "iocs" (
    "id" UUID NOT NULL,
    "iocId" TEXT NOT NULL,
    "value" TEXT NOT NULL,
    "iocType" "IOCType" NOT NULL,
    "severity" "CVESeverity" NOT NULL,
    "status" "IOCStatus" NOT NULL DEFAULT 'ACTIVE',
    "confidence" TEXT NOT NULL,
    "description" TEXT,
    "source" TEXT,
    "tags" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "malicious" BOOLEAN NOT NULL DEFAULT true,
    "revoked" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "iocs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ioc_relationships" (
    "id" UUID NOT NULL,
    "iocId" UUID NOT NULL,
    "cveId" UUID,
    "mitreId" UUID,
    "threatId" UUID,
    "campaignId" UUID,
    "targetType" TEXT NOT NULL,
    "relationType" "RelationshipType" NOT NULL,
    "confidence" DOUBLE PRECISION NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "ioc_relationships_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ioc_enrichments" (
    "id" UUID NOT NULL,
    "iocId" UUID NOT NULL,
    "reputationScore" INTEGER NOT NULL,
    "malicious" BOOLEAN NOT NULL,
    "categories" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "firstSeen" TIMESTAMP(3),
    "lastSeen" TIMESTAMP(3),
    "provider" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "ioc_enrichments_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "threat_actors" (
    "id" UUID NOT NULL,
    "threatId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "aliases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "description" TEXT,
    "country" TEXT,
    "motivation" TEXT,
    "confidence" TEXT NOT NULL,
    "severity" "ThreatLevel" NOT NULL,
    "status" "ThreatStatus" NOT NULL DEFAULT 'ACTIVE',
    "active" BOOLEAN NOT NULL DEFAULT true,
    "malware" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "industry" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "threat_actors_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "threat_campaigns" (
    "id" UUID NOT NULL,
    "campaignId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "startDate" TIMESTAMP(3),
    "endDate" TIMESTAMP(3),
    "confidence" TEXT NOT NULL,
    "status" "CampaignStatus" NOT NULL DEFAULT 'ACTIVE',
    "active" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "threat_campaigns_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "threat_relationships" (
    "id" UUID NOT NULL,
    "threatId" UUID,
    "campaignId" UUID,
    "cveId" UUID,
    "mitreId" UUID,
    "iocId" UUID,
    "targetCampaignId" UUID,
    "targetType" TEXT NOT NULL,
    "relationType" "RelationshipType" NOT NULL,
    "confidence" DOUBLE PRECISION NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "threat_relationships_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "playbooks" (
    "id" UUID NOT NULL,
    "projectId" UUID NOT NULL,
    "investigationId" UUID,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "severity" "RuleSeverity" NOT NULL,
    "status" "PlaybookStatus" NOT NULL DEFAULT 'DRAFT',
    "confidence" DOUBLE PRECISION NOT NULL DEFAULT 100.0,
    "enabled" BOOLEAN NOT NULL DEFAULT true,
    "priority" INTEGER NOT NULL DEFAULT 1,
    "category" TEXT,
    "author" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "playbooks_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "playbook_steps" (
    "id" UUID NOT NULL,
    "playbookId" UUID NOT NULL,
    "stepNumber" INTEGER NOT NULL,
    "stepKey" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT,
    "stepType" "StepType" NOT NULL,
    "executor" TEXT,
    "expectedOutcome" TEXT,
    "relatedTechniques" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "relatedCVEs" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "relatedIOCs" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "playbook_steps_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "rules" (
    "id" UUID NOT NULL,
    "projectId" UUID NOT NULL,
    "investigationId" UUID,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "severity" "RuleSeverity" NOT NULL,
    "status" "RuleStatus" NOT NULL DEFAULT 'DRAFT',
    "priority" INTEGER NOT NULL DEFAULT 100,
    "enabled" BOOLEAN NOT NULL DEFAULT true,
    "category" TEXT,
    "author" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "rules_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "rule_conditions" (
    "id" UUID NOT NULL,
    "ruleId" UUID NOT NULL,
    "field" TEXT NOT NULL,
    "operator" TEXT NOT NULL,
    "value" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "rule_conditions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "rule_actions" (
    "id" UUID NOT NULL,
    "ruleId" UUID NOT NULL,
    "actionType" TEXT NOT NULL,
    "parameters" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "rule_actions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "automations" (
    "id" UUID NOT NULL,
    "projectId" UUID NOT NULL,
    "investigationId" UUID,
    "playbookId" UUID,
    "ruleId" UUID,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "status" "AutomationStatus" NOT NULL DEFAULT 'DRAFT',
    "trigger" "AutomationTriggerType" NOT NULL,
    "priority" INTEGER NOT NULL DEFAULT 100,
    "enabled" BOOLEAN NOT NULL DEFAULT true,
    "category" TEXT,
    "author" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "automations_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "automation_steps" (
    "id" UUID NOT NULL,
    "automationId" UUID NOT NULL,
    "stepNumber" INTEGER NOT NULL,
    "stepKey" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "action" "StepType" NOT NULL,
    "parameters" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "automation_steps_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "automation_executions" (
    "id" UUID NOT NULL,
    "automationId" UUID NOT NULL,
    "status" "AutomationExecutionStatus" NOT NULL DEFAULT 'PENDING',
    "startedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "completedAt" TIMESTAMP(3),
    "stepResults" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "automation_executions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "case_flows" (
    "id" UUID NOT NULL,
    "projectId" UUID NOT NULL,
    "investigationId" UUID NOT NULL,
    "playbookId" UUID,
    "automationId" UUID,
    "title" TEXT NOT NULL,
    "description" TEXT,
    "status" "CaseStatus" NOT NULL DEFAULT 'OPEN',
    "priority" "CasePriority" NOT NULL DEFAULT 'MEDIUM',
    "findingIds" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "alertIds" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "evidenceIds" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "playbookIds" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "assignedTo" TEXT,
    "owner" TEXT,
    "confidence" DOUBLE PRECISION NOT NULL DEFAULT 100.0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "case_flows_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "case_flow_steps" (
    "id" UUID NOT NULL,
    "caseFlowId" UUID NOT NULL,
    "stepNumber" INTEGER NOT NULL,
    "stepKey" TEXT NOT NULL,
    "stepType" "StepType" NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT,
    "assignedTo" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "case_flow_steps_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "case_flow_executions" (
    "id" UUID NOT NULL,
    "caseFlowId" UUID NOT NULL,
    "status" "CaseExecutionStatus" NOT NULL DEFAULT 'PENDING',
    "startedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "completedAt" TIMESTAMP(3),
    "stepResults" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "case_flow_executions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "workflow_executions" (
    "id" UUID NOT NULL,
    "playbookId" UUID NOT NULL,
    "status" "WorkflowExecutionStatus" NOT NULL DEFAULT 'QUEUED',
    "progress" INTEGER NOT NULL DEFAULT 0,
    "logs" JSONB DEFAULT '[]',
    "startedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "finishedAt" TIMESTAMP(3),
    "triggeredBy" TEXT,
    "totalSteps" INTEGER NOT NULL DEFAULT 0,
    "completedSteps" INTEGER NOT NULL DEFAULT 0,
    "failedSteps" INTEGER NOT NULL DEFAULT 0,
    "currentStep" TEXT,
    "stepResults" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "workflow_executions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tags" (
    "id" UUID NOT NULL,
    "projectId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "color" TEXT,
    "description" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "tags_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_assignments" (
    "id" UUID NOT NULL,
    "tagId" UUID NOT NULL,
    "investigationId" UUID,
    "targetId" UUID NOT NULL,
    "targetType" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "tag_assignments_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "comments" (
    "id" UUID NOT NULL,
    "userId" UUID NOT NULL,
    "projectId" UUID NOT NULL,
    "investigationId" UUID,
    "targetId" UUID,
    "targetType" TEXT,
    "content" TEXT NOT NULL,
    "visibility" "CommentVisibility" NOT NULL DEFAULT 'PUBLIC',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "comments_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "attachments" (
    "id" UUID NOT NULL,
    "projectId" UUID NOT NULL,
    "investigationId" UUID,
    "targetId" UUID,
    "targetType" TEXT,
    "fileName" TEXT NOT NULL,
    "fileSize" INTEGER NOT NULL,
    "mimeType" TEXT NOT NULL,
    "storageKey" TEXT NOT NULL,
    "type" "AttachmentType" NOT NULL,
    "status" "AttachmentStatus" NOT NULL DEFAULT 'ACTIVE',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "attachments_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "favorites" (
    "id" UUID NOT NULL,
    "userId" UUID NOT NULL,
    "targetId" UUID NOT NULL,
    "type" "FavoriteType" NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "favorites_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "notifications" (
    "id" UUID NOT NULL,
    "userId" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "message" TEXT NOT NULL,
    "type" "NotificationType" NOT NULL,
    "status" "NotificationStatus" NOT NULL DEFAULT 'UNREAD',
    "readAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "notifications_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "user_preferences" (
    "id" UUID NOT NULL,
    "userId" UUID NOT NULL,
    "key" TEXT NOT NULL,
    "value" TEXT NOT NULL,
    "type" "PreferenceType" NOT NULL DEFAULT 'GENERAL',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "user_preferences_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "activity_logs" (
    "id" UUID NOT NULL,
    "userId" UUID NOT NULL,
    "projectId" UUID,
    "investigationId" UUID,
    "action" TEXT NOT NULL,
    "type" "ActivityType" NOT NULL,
    "details" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "activity_logs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "system_settings" (
    "id" UUID NOT NULL,
    "key" TEXT NOT NULL,
    "value" TEXT NOT NULL,
    "scope" "SettingScope" NOT NULL DEFAULT 'GLOBAL',
    "description" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "system_settings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "api_keys" (
    "id" UUID NOT NULL,
    "userId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "keyHash" TEXT NOT NULL,
    "status" "ApiKeyStatus" NOT NULL DEFAULT 'ACTIVE',
    "expiresAt" TIMESTAMP(3),
    "lastUsedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),
    "createdBy" TEXT NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB,

    CONSTRAINT "api_keys_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "_ActorTechniques" (
    "A" UUID NOT NULL,
    "B" UUID NOT NULL
);

-- CreateTable
CREATE TABLE "_CampaignTechniques" (
    "A" UUID NOT NULL,
    "B" UUID NOT NULL
);

-- CreateTable
CREATE TABLE "_TechniqueMitigations" (
    "A" UUID NOT NULL,
    "B" UUID NOT NULL
);

-- CreateTable
CREATE TABLE "_CVETechniques" (
    "A" UUID NOT NULL,
    "B" UUID NOT NULL
);

-- CreateTable
CREATE TABLE "_CVEIOCs" (
    "A" UUID NOT NULL,
    "B" UUID NOT NULL
);

-- CreateTable
CREATE TABLE "_IOCTechniques" (
    "A" UUID NOT NULL,
    "B" UUID NOT NULL
);

-- CreateTable
CREATE TABLE "_IOCActors" (
    "A" UUID NOT NULL,
    "B" UUID NOT NULL
);

-- CreateTable
CREATE TABLE "_IOCCampaigns" (
    "A" UUID NOT NULL,
    "B" UUID NOT NULL
);

-- CreateTable
CREATE TABLE "_ActorCampaigns" (
    "A" UUID NOT NULL,
    "B" UUID NOT NULL
);

-- CreateIndex
CREATE UNIQUE INDEX "permissions_name_key" ON "permissions"("name");

-- CreateIndex
CREATE INDEX "permissions_resource_idx" ON "permissions"("resource");

-- CreateIndex
CREATE INDEX "permissions_action_idx" ON "permissions"("action");

-- CreateIndex
CREATE INDEX "permissions_createdAt_idx" ON "permissions"("createdAt");

-- CreateIndex
CREATE UNIQUE INDEX "roles_name_key" ON "roles"("name");

-- CreateIndex
CREATE INDEX "roles_createdAt_idx" ON "roles"("createdAt");

-- CreateIndex
CREATE INDEX "role_permissions_permissionId_idx" ON "role_permissions"("permissionId");

-- CreateIndex
CREATE UNIQUE INDEX "role_permissions_roleId_permissionId_key" ON "role_permissions"("roleId", "permissionId");

-- CreateIndex
CREATE UNIQUE INDEX "users_email_key" ON "users"("email");

-- CreateIndex
CREATE UNIQUE INDEX "users_username_key" ON "users"("username");

-- CreateIndex
CREATE INDEX "users_email_idx" ON "users"("email");

-- CreateIndex
CREATE INDEX "users_username_idx" ON "users"("username");

-- CreateIndex
CREATE INDEX "users_status_idx" ON "users"("status");

-- CreateIndex
CREATE INDEX "users_createdAt_idx" ON "users"("createdAt");

-- CreateIndex
CREATE INDEX "user_roles_roleId_idx" ON "user_roles"("roleId");

-- CreateIndex
CREATE UNIQUE INDEX "user_roles_userId_roleId_key" ON "user_roles"("userId", "roleId");

-- CreateIndex
CREATE UNIQUE INDEX "sessions_tokenHash_key" ON "sessions"("tokenHash");

-- CreateIndex
CREATE INDEX "sessions_userId_idx" ON "sessions"("userId");

-- CreateIndex
CREATE INDEX "sessions_status_idx" ON "sessions"("status");

-- CreateIndex
CREATE INDEX "sessions_expiresAt_idx" ON "sessions"("expiresAt");

-- CreateIndex
CREATE INDEX "sessions_createdAt_idx" ON "sessions"("createdAt");

-- CreateIndex
CREATE INDEX "projects_ownerId_idx" ON "projects"("ownerId");

-- CreateIndex
CREATE INDEX "projects_status_idx" ON "projects"("status");

-- CreateIndex
CREATE INDEX "projects_createdAt_idx" ON "projects"("createdAt");

-- CreateIndex
CREATE INDEX "investigations_projectId_idx" ON "investigations"("projectId");

-- CreateIndex
CREATE INDEX "investigations_ownerId_idx" ON "investigations"("ownerId");

-- CreateIndex
CREATE INDEX "investigations_status_idx" ON "investigations"("status");

-- CreateIndex
CREATE INDEX "investigations_createdAt_idx" ON "investigations"("createdAt");

-- CreateIndex
CREATE INDEX "investigations_projectId_status_idx" ON "investigations"("projectId", "status");

-- CreateIndex
CREATE INDEX "audit_logs_userId_idx" ON "audit_logs"("userId");

-- CreateIndex
CREATE INDEX "audit_logs_projectId_idx" ON "audit_logs"("projectId");

-- CreateIndex
CREATE INDEX "audit_logs_action_idx" ON "audit_logs"("action");

-- CreateIndex
CREATE INDEX "audit_logs_resourceType_idx" ON "audit_logs"("resourceType");

-- CreateIndex
CREATE INDEX "audit_logs_createdAt_idx" ON "audit_logs"("createdAt");

-- CreateIndex
CREATE INDEX "audit_logs_userId_createdAt_idx" ON "audit_logs"("userId", "createdAt");

-- CreateIndex
CREATE INDEX "assets_investigationId_idx" ON "assets"("investigationId");

-- CreateIndex
CREATE INDEX "assets_projectId_idx" ON "assets"("projectId");

-- CreateIndex
CREATE INDEX "assets_createdAt_idx" ON "assets"("createdAt");

-- CreateIndex
CREATE INDEX "assets_updatedAt_idx" ON "assets"("updatedAt");

-- CreateIndex
CREATE INDEX "evidence_investigationId_idx" ON "evidence"("investigationId");

-- CreateIndex
CREATE INDEX "evidence_projectId_idx" ON "evidence"("projectId");

-- CreateIndex
CREATE INDEX "evidence_assetId_idx" ON "evidence"("assetId");

-- CreateIndex
CREATE INDEX "evidence_findingId_idx" ON "evidence"("findingId");

-- CreateIndex
CREATE INDEX "evidence_createdAt_idx" ON "evidence"("createdAt");

-- CreateIndex
CREATE INDEX "evidence_updatedAt_idx" ON "evidence"("updatedAt");

-- CreateIndex
CREATE INDEX "timeline_events_investigationId_idx" ON "timeline_events"("investigationId");

-- CreateIndex
CREATE INDEX "timeline_events_projectId_idx" ON "timeline_events"("projectId");

-- CreateIndex
CREATE INDEX "timeline_events_createdAt_idx" ON "timeline_events"("createdAt");

-- CreateIndex
CREATE INDEX "timeline_events_updatedAt_idx" ON "timeline_events"("updatedAt");

-- CreateIndex
CREATE INDEX "findings_investigationId_idx" ON "findings"("investigationId");

-- CreateIndex
CREATE INDEX "findings_projectId_idx" ON "findings"("projectId");

-- CreateIndex
CREATE INDEX "findings_assetId_idx" ON "findings"("assetId");

-- CreateIndex
CREATE INDEX "findings_severity_idx" ON "findings"("severity");

-- CreateIndex
CREATE INDEX "findings_status_idx" ON "findings"("status");

-- CreateIndex
CREATE INDEX "findings_createdAt_idx" ON "findings"("createdAt");

-- CreateIndex
CREATE INDEX "findings_updatedAt_idx" ON "findings"("updatedAt");

-- CreateIndex
CREATE INDEX "alerts_investigationId_idx" ON "alerts"("investigationId");

-- CreateIndex
CREATE INDEX "alerts_projectId_idx" ON "alerts"("projectId");

-- CreateIndex
CREATE INDEX "alerts_findingId_idx" ON "alerts"("findingId");

-- CreateIndex
CREATE INDEX "alerts_severity_idx" ON "alerts"("severity");

-- CreateIndex
CREATE INDEX "alerts_status_idx" ON "alerts"("status");

-- CreateIndex
CREATE INDEX "alerts_createdAt_idx" ON "alerts"("createdAt");

-- CreateIndex
CREATE INDEX "alerts_updatedAt_idx" ON "alerts"("updatedAt");

-- CreateIndex
CREATE INDEX "attack_graph_nodes_investigationId_idx" ON "attack_graph_nodes"("investigationId");

-- CreateIndex
CREATE INDEX "attack_graph_nodes_projectId_idx" ON "attack_graph_nodes"("projectId");

-- CreateIndex
CREATE INDEX "attack_graph_nodes_createdAt_idx" ON "attack_graph_nodes"("createdAt");

-- CreateIndex
CREATE INDEX "attack_graph_nodes_updatedAt_idx" ON "attack_graph_nodes"("updatedAt");

-- CreateIndex
CREATE INDEX "attack_graph_edges_investigationId_idx" ON "attack_graph_edges"("investigationId");

-- CreateIndex
CREATE INDEX "attack_graph_edges_projectId_idx" ON "attack_graph_edges"("projectId");

-- CreateIndex
CREATE INDEX "attack_graph_edges_sourceNodeId_idx" ON "attack_graph_edges"("sourceNodeId");

-- CreateIndex
CREATE INDEX "attack_graph_edges_targetNodeId_idx" ON "attack_graph_edges"("targetNodeId");

-- CreateIndex
CREATE INDEX "attack_graph_edges_createdAt_idx" ON "attack_graph_edges"("createdAt");

-- CreateIndex
CREATE INDEX "attack_graph_edges_updatedAt_idx" ON "attack_graph_edges"("updatedAt");

-- CreateIndex
CREATE INDEX "notes_investigationId_idx" ON "notes"("investigationId");

-- CreateIndex
CREATE INDEX "notes_projectId_idx" ON "notes"("projectId");

-- CreateIndex
CREATE INDEX "notes_createdAt_idx" ON "notes"("createdAt");

-- CreateIndex
CREATE INDEX "notes_updatedAt_idx" ON "notes"("updatedAt");

-- CreateIndex
CREATE INDEX "reports_investigationId_idx" ON "reports"("investigationId");

-- CreateIndex
CREATE INDEX "reports_projectId_idx" ON "reports"("projectId");

-- CreateIndex
CREATE INDEX "reports_status_idx" ON "reports"("status");

-- CreateIndex
CREATE INDEX "reports_createdAt_idx" ON "reports"("createdAt");

-- CreateIndex
CREATE INDEX "reports_updatedAt_idx" ON "reports"("updatedAt");

-- CreateIndex
CREATE INDEX "conversations_userId_idx" ON "conversations"("userId");

-- CreateIndex
CREATE INDEX "conversations_projectId_idx" ON "conversations"("projectId");

-- CreateIndex
CREATE INDEX "conversations_investigationId_idx" ON "conversations"("investigationId");

-- CreateIndex
CREATE INDEX "conversations_status_idx" ON "conversations"("status");

-- CreateIndex
CREATE INDEX "conversations_createdAt_idx" ON "conversations"("createdAt");

-- CreateIndex
CREATE INDEX "conversations_updatedAt_idx" ON "conversations"("updatedAt");

-- CreateIndex
CREATE INDEX "conversation_messages_conversationId_idx" ON "conversation_messages"("conversationId");

-- CreateIndex
CREATE INDEX "conversation_messages_createdAt_idx" ON "conversation_messages"("createdAt");

-- CreateIndex
CREATE INDEX "conversation_messages_updatedAt_idx" ON "conversation_messages"("updatedAt");

-- CreateIndex
CREATE INDEX "session_memories_userId_idx" ON "session_memories"("userId");

-- CreateIndex
CREATE INDEX "session_memories_projectId_idx" ON "session_memories"("projectId");

-- CreateIndex
CREATE INDEX "session_memories_investigationId_idx" ON "session_memories"("investigationId");

-- CreateIndex
CREATE INDEX "session_memories_conversationId_idx" ON "session_memories"("conversationId");

-- CreateIndex
CREATE INDEX "session_memories_status_idx" ON "session_memories"("status");

-- CreateIndex
CREATE INDEX "session_memories_createdAt_idx" ON "session_memories"("createdAt");

-- CreateIndex
CREATE INDEX "session_memories_updatedAt_idx" ON "session_memories"("updatedAt");

-- CreateIndex
CREATE INDEX "memory_entries_createdAt_idx" ON "memory_entries"("createdAt");

-- CreateIndex
CREATE INDEX "memory_entries_updatedAt_idx" ON "memory_entries"("updatedAt");

-- CreateIndex
CREATE INDEX "context_windows_userId_idx" ON "context_windows"("userId");

-- CreateIndex
CREATE INDEX "context_windows_projectId_idx" ON "context_windows"("projectId");

-- CreateIndex
CREATE INDEX "context_windows_investigationId_idx" ON "context_windows"("investigationId");

-- CreateIndex
CREATE INDEX "context_windows_conversationId_idx" ON "context_windows"("conversationId");

-- CreateIndex
CREATE INDEX "context_windows_status_idx" ON "context_windows"("status");

-- CreateIndex
CREATE INDEX "context_windows_createdAt_idx" ON "context_windows"("createdAt");

-- CreateIndex
CREATE INDEX "context_windows_updatedAt_idx" ON "context_windows"("updatedAt");

-- CreateIndex
CREATE INDEX "context_entries_createdAt_idx" ON "context_entries"("createdAt");

-- CreateIndex
CREATE INDEX "context_entries_updatedAt_idx" ON "context_entries"("updatedAt");

-- CreateIndex
CREATE INDEX "prompt_assemblies_userId_idx" ON "prompt_assemblies"("userId");

-- CreateIndex
CREATE INDEX "prompt_assemblies_projectId_idx" ON "prompt_assemblies"("projectId");

-- CreateIndex
CREATE INDEX "prompt_assemblies_investigationId_idx" ON "prompt_assemblies"("investigationId");

-- CreateIndex
CREATE INDEX "prompt_assemblies_status_idx" ON "prompt_assemblies"("status");

-- CreateIndex
CREATE INDEX "prompt_assemblies_createdAt_idx" ON "prompt_assemblies"("createdAt");

-- CreateIndex
CREATE INDEX "prompt_assemblies_updatedAt_idx" ON "prompt_assemblies"("updatedAt");

-- CreateIndex
CREATE INDEX "prompt_sections_createdAt_idx" ON "prompt_sections"("createdAt");

-- CreateIndex
CREATE INDEX "prompt_sections_updatedAt_idx" ON "prompt_sections"("updatedAt");

-- CreateIndex
CREATE INDEX "reasoning_sessions_userId_idx" ON "reasoning_sessions"("userId");

-- CreateIndex
CREATE INDEX "reasoning_sessions_projectId_idx" ON "reasoning_sessions"("projectId");

-- CreateIndex
CREATE INDEX "reasoning_sessions_investigationId_idx" ON "reasoning_sessions"("investigationId");

-- CreateIndex
CREATE INDEX "reasoning_sessions_status_idx" ON "reasoning_sessions"("status");

-- CreateIndex
CREATE INDEX "reasoning_sessions_createdAt_idx" ON "reasoning_sessions"("createdAt");

-- CreateIndex
CREATE INDEX "reasoning_sessions_updatedAt_idx" ON "reasoning_sessions"("updatedAt");

-- CreateIndex
CREATE INDEX "reasoning_steps_createdAt_idx" ON "reasoning_steps"("createdAt");

-- CreateIndex
CREATE INDEX "reasoning_steps_updatedAt_idx" ON "reasoning_steps"("updatedAt");

-- CreateIndex
CREATE UNIQUE INDEX "providers_providerName_key" ON "providers"("providerName");

-- CreateIndex
CREATE INDEX "providers_status_idx" ON "providers"("status");

-- CreateIndex
CREATE INDEX "providers_createdAt_idx" ON "providers"("createdAt");

-- CreateIndex
CREATE INDEX "providers_updatedAt_idx" ON "providers"("updatedAt");

-- CreateIndex
CREATE INDEX "provider_models_createdAt_idx" ON "provider_models"("createdAt");

-- CreateIndex
CREATE INDEX "provider_models_updatedAt_idx" ON "provider_models"("updatedAt");

-- CreateIndex
CREATE UNIQUE INDEX "provider_models_providerId_modelName_key" ON "provider_models"("providerId", "modelName");

-- CreateIndex
CREATE INDEX "executions_userId_idx" ON "executions"("userId");

-- CreateIndex
CREATE INDEX "executions_projectId_idx" ON "executions"("projectId");

-- CreateIndex
CREATE INDEX "executions_investigationId_idx" ON "executions"("investigationId");

-- CreateIndex
CREATE INDEX "executions_providerId_idx" ON "executions"("providerId");

-- CreateIndex
CREATE INDEX "executions_status_idx" ON "executions"("status");

-- CreateIndex
CREATE INDEX "executions_createdAt_idx" ON "executions"("createdAt");

-- CreateIndex
CREATE INDEX "executions_updatedAt_idx" ON "executions"("updatedAt");

-- CreateIndex
CREATE UNIQUE INDEX "execution_usages_executionId_key" ON "execution_usages"("executionId");

-- CreateIndex
CREATE INDEX "execution_usages_createdAt_idx" ON "execution_usages"("createdAt");

-- CreateIndex
CREATE INDEX "execution_usages_updatedAt_idx" ON "execution_usages"("updatedAt");

-- CreateIndex
CREATE UNIQUE INDEX "streaming_sessions_executionId_key" ON "streaming_sessions"("executionId");

-- CreateIndex
CREATE INDEX "streaming_sessions_userId_idx" ON "streaming_sessions"("userId");

-- CreateIndex
CREATE INDEX "streaming_sessions_projectId_idx" ON "streaming_sessions"("projectId");

-- CreateIndex
CREATE INDEX "streaming_sessions_investigationId_idx" ON "streaming_sessions"("investigationId");

-- CreateIndex
CREATE INDEX "streaming_sessions_status_idx" ON "streaming_sessions"("status");

-- CreateIndex
CREATE INDEX "streaming_sessions_createdAt_idx" ON "streaming_sessions"("createdAt");

-- CreateIndex
CREATE INDEX "streaming_sessions_updatedAt_idx" ON "streaming_sessions"("updatedAt");

-- CreateIndex
CREATE INDEX "streaming_chunks_createdAt_idx" ON "streaming_chunks"("createdAt");

-- CreateIndex
CREATE INDEX "streaming_chunks_updatedAt_idx" ON "streaming_chunks"("updatedAt");

-- CreateIndex
CREATE UNIQUE INDEX "mitre_tactics_tacticKey_key" ON "mitre_tactics"("tacticKey");

-- CreateIndex
CREATE INDEX "mitre_tactics_createdAt_idx" ON "mitre_tactics"("createdAt");

-- CreateIndex
CREATE INDEX "mitre_tactics_updatedAt_idx" ON "mitre_tactics"("updatedAt");

-- CreateIndex
CREATE UNIQUE INDEX "mitre_techniques_mitreId_key" ON "mitre_techniques"("mitreId");

-- CreateIndex
CREATE INDEX "mitre_techniques_severity_idx" ON "mitre_techniques"("severity");

-- CreateIndex
CREATE INDEX "mitre_techniques_createdAt_idx" ON "mitre_techniques"("createdAt");

-- CreateIndex
CREATE INDEX "mitre_techniques_updatedAt_idx" ON "mitre_techniques"("updatedAt");

-- CreateIndex
CREATE UNIQUE INDEX "mitre_mitigations_mitreId_key" ON "mitre_mitigations"("mitreId");

-- CreateIndex
CREATE INDEX "mitre_mitigations_createdAt_idx" ON "mitre_mitigations"("createdAt");

-- CreateIndex
CREATE INDEX "mitre_mitigations_updatedAt_idx" ON "mitre_mitigations"("updatedAt");

-- CreateIndex
CREATE UNIQUE INDEX "cves_cveId_key" ON "cves"("cveId");

-- CreateIndex
CREATE INDEX "cves_severity_idx" ON "cves"("severity");

-- CreateIndex
CREATE INDEX "cves_createdAt_idx" ON "cves"("createdAt");

-- CreateIndex
CREATE INDEX "cves_updatedAt_idx" ON "cves"("updatedAt");

-- CreateIndex
CREATE UNIQUE INDEX "cvss_details_cveId_key" ON "cvss_details"("cveId");

-- CreateIndex
CREATE INDEX "cvss_details_severity_idx" ON "cvss_details"("severity");

-- CreateIndex
CREATE INDEX "cvss_details_createdAt_idx" ON "cvss_details"("createdAt");

-- CreateIndex
CREATE INDEX "cvss_details_updatedAt_idx" ON "cvss_details"("updatedAt");

-- CreateIndex
CREATE INDEX "affected_products_cveId_idx" ON "affected_products"("cveId");

-- CreateIndex
CREATE INDEX "affected_products_createdAt_idx" ON "affected_products"("createdAt");

-- CreateIndex
CREATE INDEX "affected_products_updatedAt_idx" ON "affected_products"("updatedAt");

-- CreateIndex
CREATE UNIQUE INDEX "iocs_iocId_key" ON "iocs"("iocId");

-- CreateIndex
CREATE INDEX "iocs_iocId_idx" ON "iocs"("iocId");

-- CreateIndex
CREATE INDEX "iocs_severity_idx" ON "iocs"("severity");

-- CreateIndex
CREATE INDEX "iocs_status_idx" ON "iocs"("status");

-- CreateIndex
CREATE INDEX "iocs_createdAt_idx" ON "iocs"("createdAt");

-- CreateIndex
CREATE INDEX "iocs_updatedAt_idx" ON "iocs"("updatedAt");

-- CreateIndex
CREATE INDEX "ioc_relationships_iocId_idx" ON "ioc_relationships"("iocId");

-- CreateIndex
CREATE INDEX "ioc_relationships_cveId_idx" ON "ioc_relationships"("cveId");

-- CreateIndex
CREATE INDEX "ioc_relationships_mitreId_idx" ON "ioc_relationships"("mitreId");

-- CreateIndex
CREATE INDEX "ioc_relationships_threatId_idx" ON "ioc_relationships"("threatId");

-- CreateIndex
CREATE INDEX "ioc_relationships_campaignId_idx" ON "ioc_relationships"("campaignId");

-- CreateIndex
CREATE INDEX "ioc_relationships_createdAt_idx" ON "ioc_relationships"("createdAt");

-- CreateIndex
CREATE INDEX "ioc_relationships_updatedAt_idx" ON "ioc_relationships"("updatedAt");

-- CreateIndex
CREATE UNIQUE INDEX "ioc_enrichments_iocId_key" ON "ioc_enrichments"("iocId");

-- CreateIndex
CREATE INDEX "ioc_enrichments_createdAt_idx" ON "ioc_enrichments"("createdAt");

-- CreateIndex
CREATE INDEX "ioc_enrichments_updatedAt_idx" ON "ioc_enrichments"("updatedAt");

-- CreateIndex
CREATE UNIQUE INDEX "threat_actors_threatId_key" ON "threat_actors"("threatId");

-- CreateIndex
CREATE INDEX "threat_actors_threatId_idx" ON "threat_actors"("threatId");

-- CreateIndex
CREATE INDEX "threat_actors_severity_idx" ON "threat_actors"("severity");

-- CreateIndex
CREATE INDEX "threat_actors_status_idx" ON "threat_actors"("status");

-- CreateIndex
CREATE INDEX "threat_actors_createdAt_idx" ON "threat_actors"("createdAt");

-- CreateIndex
CREATE INDEX "threat_actors_updatedAt_idx" ON "threat_actors"("updatedAt");

-- CreateIndex
CREATE UNIQUE INDEX "threat_campaigns_campaignId_key" ON "threat_campaigns"("campaignId");

-- CreateIndex
CREATE INDEX "threat_campaigns_campaignId_idx" ON "threat_campaigns"("campaignId");

-- CreateIndex
CREATE INDEX "threat_campaigns_status_idx" ON "threat_campaigns"("status");

-- CreateIndex
CREATE INDEX "threat_campaigns_createdAt_idx" ON "threat_campaigns"("createdAt");

-- CreateIndex
CREATE INDEX "threat_campaigns_updatedAt_idx" ON "threat_campaigns"("updatedAt");

-- CreateIndex
CREATE INDEX "threat_relationships_threatId_idx" ON "threat_relationships"("threatId");

-- CreateIndex
CREATE INDEX "threat_relationships_campaignId_idx" ON "threat_relationships"("campaignId");

-- CreateIndex
CREATE INDEX "threat_relationships_cveId_idx" ON "threat_relationships"("cveId");

-- CreateIndex
CREATE INDEX "threat_relationships_mitreId_idx" ON "threat_relationships"("mitreId");

-- CreateIndex
CREATE INDEX "threat_relationships_iocId_idx" ON "threat_relationships"("iocId");

-- CreateIndex
CREATE INDEX "threat_relationships_createdAt_idx" ON "threat_relationships"("createdAt");

-- CreateIndex
CREATE INDEX "threat_relationships_updatedAt_idx" ON "threat_relationships"("updatedAt");

-- CreateIndex
CREATE INDEX "playbooks_projectId_idx" ON "playbooks"("projectId");

-- CreateIndex
CREATE INDEX "playbooks_investigationId_idx" ON "playbooks"("investigationId");

-- CreateIndex
CREATE INDEX "playbooks_status_idx" ON "playbooks"("status");

-- CreateIndex
CREATE INDEX "playbooks_priority_idx" ON "playbooks"("priority");

-- CreateIndex
CREATE INDEX "playbooks_createdAt_idx" ON "playbooks"("createdAt");

-- CreateIndex
CREATE INDEX "playbooks_updatedAt_idx" ON "playbooks"("updatedAt");

-- CreateIndex
CREATE INDEX "playbook_steps_playbookId_idx" ON "playbook_steps"("playbookId");

-- CreateIndex
CREATE INDEX "playbook_steps_createdAt_idx" ON "playbook_steps"("createdAt");

-- CreateIndex
CREATE INDEX "playbook_steps_updatedAt_idx" ON "playbook_steps"("updatedAt");

-- CreateIndex
CREATE INDEX "rules_projectId_idx" ON "rules"("projectId");

-- CreateIndex
CREATE INDEX "rules_investigationId_idx" ON "rules"("investigationId");

-- CreateIndex
CREATE INDEX "rules_status_idx" ON "rules"("status");

-- CreateIndex
CREATE INDEX "rules_priority_idx" ON "rules"("priority");

-- CreateIndex
CREATE INDEX "rules_createdAt_idx" ON "rules"("createdAt");

-- CreateIndex
CREATE INDEX "rules_updatedAt_idx" ON "rules"("updatedAt");

-- CreateIndex
CREATE INDEX "rule_conditions_ruleId_idx" ON "rule_conditions"("ruleId");

-- CreateIndex
CREATE INDEX "rule_conditions_createdAt_idx" ON "rule_conditions"("createdAt");

-- CreateIndex
CREATE INDEX "rule_conditions_updatedAt_idx" ON "rule_conditions"("updatedAt");

-- CreateIndex
CREATE INDEX "rule_actions_ruleId_idx" ON "rule_actions"("ruleId");

-- CreateIndex
CREATE INDEX "rule_actions_createdAt_idx" ON "rule_actions"("createdAt");

-- CreateIndex
CREATE INDEX "rule_actions_updatedAt_idx" ON "rule_actions"("updatedAt");

-- CreateIndex
CREATE INDEX "automations_projectId_idx" ON "automations"("projectId");

-- CreateIndex
CREATE INDEX "automations_investigationId_idx" ON "automations"("investigationId");

-- CreateIndex
CREATE INDEX "automations_playbookId_idx" ON "automations"("playbookId");

-- CreateIndex
CREATE INDEX "automations_ruleId_idx" ON "automations"("ruleId");

-- CreateIndex
CREATE INDEX "automations_status_idx" ON "automations"("status");

-- CreateIndex
CREATE INDEX "automations_priority_idx" ON "automations"("priority");

-- CreateIndex
CREATE INDEX "automations_createdAt_idx" ON "automations"("createdAt");

-- CreateIndex
CREATE INDEX "automations_updatedAt_idx" ON "automations"("updatedAt");

-- CreateIndex
CREATE INDEX "automation_steps_automationId_idx" ON "automation_steps"("automationId");

-- CreateIndex
CREATE INDEX "automation_steps_createdAt_idx" ON "automation_steps"("createdAt");

-- CreateIndex
CREATE INDEX "automation_steps_updatedAt_idx" ON "automation_steps"("updatedAt");

-- CreateIndex
CREATE INDEX "automation_executions_automationId_idx" ON "automation_executions"("automationId");

-- CreateIndex
CREATE INDEX "automation_executions_status_idx" ON "automation_executions"("status");

-- CreateIndex
CREATE INDEX "automation_executions_createdAt_idx" ON "automation_executions"("createdAt");

-- CreateIndex
CREATE INDEX "automation_executions_updatedAt_idx" ON "automation_executions"("updatedAt");

-- CreateIndex
CREATE INDEX "case_flows_projectId_idx" ON "case_flows"("projectId");

-- CreateIndex
CREATE INDEX "case_flows_investigationId_idx" ON "case_flows"("investigationId");

-- CreateIndex
CREATE INDEX "case_flows_playbookId_idx" ON "case_flows"("playbookId");

-- CreateIndex
CREATE INDEX "case_flows_automationId_idx" ON "case_flows"("automationId");

-- CreateIndex
CREATE INDEX "case_flows_status_idx" ON "case_flows"("status");

-- CreateIndex
CREATE INDEX "case_flows_priority_idx" ON "case_flows"("priority");

-- CreateIndex
CREATE INDEX "case_flows_createdAt_idx" ON "case_flows"("createdAt");

-- CreateIndex
CREATE INDEX "case_flows_updatedAt_idx" ON "case_flows"("updatedAt");

-- CreateIndex
CREATE INDEX "case_flow_steps_caseFlowId_idx" ON "case_flow_steps"("caseFlowId");

-- CreateIndex
CREATE INDEX "case_flow_steps_createdAt_idx" ON "case_flow_steps"("createdAt");

-- CreateIndex
CREATE INDEX "case_flow_steps_updatedAt_idx" ON "case_flow_steps"("updatedAt");

-- CreateIndex
CREATE INDEX "case_flow_executions_caseFlowId_idx" ON "case_flow_executions"("caseFlowId");

-- CreateIndex
CREATE INDEX "case_flow_executions_status_idx" ON "case_flow_executions"("status");

-- CreateIndex
CREATE INDEX "case_flow_executions_createdAt_idx" ON "case_flow_executions"("createdAt");

-- CreateIndex
CREATE INDEX "case_flow_executions_updatedAt_idx" ON "case_flow_executions"("updatedAt");

-- CreateIndex
CREATE INDEX "workflow_executions_playbookId_idx" ON "workflow_executions"("playbookId");

-- CreateIndex
CREATE INDEX "workflow_executions_status_idx" ON "workflow_executions"("status");

-- CreateIndex
CREATE INDEX "workflow_executions_createdAt_idx" ON "workflow_executions"("createdAt");

-- CreateIndex
CREATE INDEX "workflow_executions_updatedAt_idx" ON "workflow_executions"("updatedAt");

-- CreateIndex
CREATE INDEX "tags_projectId_idx" ON "tags"("projectId");

-- CreateIndex
CREATE INDEX "tags_createdAt_idx" ON "tags"("createdAt");

-- CreateIndex
CREATE INDEX "tags_updatedAt_idx" ON "tags"("updatedAt");

-- CreateIndex
CREATE UNIQUE INDEX "tags_projectId_name_key" ON "tags"("projectId", "name");

-- CreateIndex
CREATE INDEX "tag_assignments_investigationId_idx" ON "tag_assignments"("investigationId");

-- CreateIndex
CREATE INDEX "tag_assignments_createdAt_idx" ON "tag_assignments"("createdAt");

-- CreateIndex
CREATE INDEX "tag_assignments_updatedAt_idx" ON "tag_assignments"("updatedAt");

-- CreateIndex
CREATE UNIQUE INDEX "tag_assignments_tagId_targetId_targetType_key" ON "tag_assignments"("tagId", "targetId", "targetType");

-- CreateIndex
CREATE INDEX "comments_userId_idx" ON "comments"("userId");

-- CreateIndex
CREATE INDEX "comments_projectId_idx" ON "comments"("projectId");

-- CreateIndex
CREATE INDEX "comments_investigationId_idx" ON "comments"("investigationId");

-- CreateIndex
CREATE INDEX "comments_createdAt_idx" ON "comments"("createdAt");

-- CreateIndex
CREATE INDEX "comments_updatedAt_idx" ON "comments"("updatedAt");

-- CreateIndex
CREATE INDEX "attachments_projectId_idx" ON "attachments"("projectId");

-- CreateIndex
CREATE INDEX "attachments_investigationId_idx" ON "attachments"("investigationId");

-- CreateIndex
CREATE INDEX "attachments_status_idx" ON "attachments"("status");

-- CreateIndex
CREATE INDEX "attachments_type_idx" ON "attachments"("type");

-- CreateIndex
CREATE INDEX "attachments_createdAt_idx" ON "attachments"("createdAt");

-- CreateIndex
CREATE INDEX "attachments_updatedAt_idx" ON "attachments"("updatedAt");

-- CreateIndex
CREATE INDEX "favorites_type_idx" ON "favorites"("type");

-- CreateIndex
CREATE INDEX "favorites_createdAt_idx" ON "favorites"("createdAt");

-- CreateIndex
CREATE INDEX "favorites_updatedAt_idx" ON "favorites"("updatedAt");

-- CreateIndex
CREATE UNIQUE INDEX "favorites_userId_targetId_type_key" ON "favorites"("userId", "targetId", "type");

-- CreateIndex
CREATE INDEX "notifications_userId_idx" ON "notifications"("userId");

-- CreateIndex
CREATE INDEX "notifications_status_idx" ON "notifications"("status");

-- CreateIndex
CREATE INDEX "notifications_type_idx" ON "notifications"("type");

-- CreateIndex
CREATE INDEX "notifications_createdAt_idx" ON "notifications"("createdAt");

-- CreateIndex
CREATE INDEX "notifications_updatedAt_idx" ON "notifications"("updatedAt");

-- CreateIndex
CREATE INDEX "user_preferences_type_idx" ON "user_preferences"("type");

-- CreateIndex
CREATE INDEX "user_preferences_createdAt_idx" ON "user_preferences"("createdAt");

-- CreateIndex
CREATE INDEX "user_preferences_updatedAt_idx" ON "user_preferences"("updatedAt");

-- CreateIndex
CREATE UNIQUE INDEX "user_preferences_userId_key_key" ON "user_preferences"("userId", "key");

-- CreateIndex
CREATE INDEX "activity_logs_userId_idx" ON "activity_logs"("userId");

-- CreateIndex
CREATE INDEX "activity_logs_projectId_idx" ON "activity_logs"("projectId");

-- CreateIndex
CREATE INDEX "activity_logs_investigationId_idx" ON "activity_logs"("investigationId");

-- CreateIndex
CREATE INDEX "activity_logs_type_idx" ON "activity_logs"("type");

-- CreateIndex
CREATE INDEX "activity_logs_createdAt_idx" ON "activity_logs"("createdAt");

-- CreateIndex
CREATE INDEX "activity_logs_updatedAt_idx" ON "activity_logs"("updatedAt");

-- CreateIndex
CREATE UNIQUE INDEX "system_settings_key_key" ON "system_settings"("key");

-- CreateIndex
CREATE INDEX "system_settings_createdAt_idx" ON "system_settings"("createdAt");

-- CreateIndex
CREATE INDEX "system_settings_updatedAt_idx" ON "system_settings"("updatedAt");

-- CreateIndex
CREATE UNIQUE INDEX "api_keys_keyHash_key" ON "api_keys"("keyHash");

-- CreateIndex
CREATE INDEX "api_keys_userId_idx" ON "api_keys"("userId");

-- CreateIndex
CREATE INDEX "api_keys_status_idx" ON "api_keys"("status");

-- CreateIndex
CREATE INDEX "api_keys_createdAt_idx" ON "api_keys"("createdAt");

-- CreateIndex
CREATE INDEX "api_keys_updatedAt_idx" ON "api_keys"("updatedAt");

-- CreateIndex
CREATE UNIQUE INDEX "_ActorTechniques_AB_unique" ON "_ActorTechniques"("A", "B");

-- CreateIndex
CREATE INDEX "_ActorTechniques_B_index" ON "_ActorTechniques"("B");

-- CreateIndex
CREATE UNIQUE INDEX "_CampaignTechniques_AB_unique" ON "_CampaignTechniques"("A", "B");

-- CreateIndex
CREATE INDEX "_CampaignTechniques_B_index" ON "_CampaignTechniques"("B");

-- CreateIndex
CREATE UNIQUE INDEX "_TechniqueMitigations_AB_unique" ON "_TechniqueMitigations"("A", "B");

-- CreateIndex
CREATE INDEX "_TechniqueMitigations_B_index" ON "_TechniqueMitigations"("B");

-- CreateIndex
CREATE UNIQUE INDEX "_CVETechniques_AB_unique" ON "_CVETechniques"("A", "B");

-- CreateIndex
CREATE INDEX "_CVETechniques_B_index" ON "_CVETechniques"("B");

-- CreateIndex
CREATE UNIQUE INDEX "_CVEIOCs_AB_unique" ON "_CVEIOCs"("A", "B");

-- CreateIndex
CREATE INDEX "_CVEIOCs_B_index" ON "_CVEIOCs"("B");

-- CreateIndex
CREATE UNIQUE INDEX "_IOCTechniques_AB_unique" ON "_IOCTechniques"("A", "B");

-- CreateIndex
CREATE INDEX "_IOCTechniques_B_index" ON "_IOCTechniques"("B");

-- CreateIndex
CREATE UNIQUE INDEX "_IOCActors_AB_unique" ON "_IOCActors"("A", "B");

-- CreateIndex
CREATE INDEX "_IOCActors_B_index" ON "_IOCActors"("B");

-- CreateIndex
CREATE UNIQUE INDEX "_IOCCampaigns_AB_unique" ON "_IOCCampaigns"("A", "B");

-- CreateIndex
CREATE INDEX "_IOCCampaigns_B_index" ON "_IOCCampaigns"("B");

-- CreateIndex
CREATE UNIQUE INDEX "_ActorCampaigns_AB_unique" ON "_ActorCampaigns"("A", "B");

-- CreateIndex
CREATE INDEX "_ActorCampaigns_B_index" ON "_ActorCampaigns"("B");

-- AddForeignKey
ALTER TABLE "role_permissions" ADD CONSTRAINT "role_permissions_roleId_fkey" FOREIGN KEY ("roleId") REFERENCES "roles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "role_permissions" ADD CONSTRAINT "role_permissions_permissionId_fkey" FOREIGN KEY ("permissionId") REFERENCES "permissions"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_roles" ADD CONSTRAINT "user_roles_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_roles" ADD CONSTRAINT "user_roles_roleId_fkey" FOREIGN KEY ("roleId") REFERENCES "roles"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "sessions" ADD CONSTRAINT "sessions_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "projects" ADD CONSTRAINT "projects_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "users"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "investigations" ADD CONSTRAINT "investigations_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "investigations" ADD CONSTRAINT "investigations_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "users"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "audit_logs" ADD CONSTRAINT "audit_logs_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "audit_logs" ADD CONSTRAINT "audit_logs_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "assets" ADD CONSTRAINT "assets_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "assets" ADD CONSTRAINT "assets_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "evidence" ADD CONSTRAINT "evidence_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "evidence" ADD CONSTRAINT "evidence_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "evidence" ADD CONSTRAINT "evidence_assetId_fkey" FOREIGN KEY ("assetId") REFERENCES "assets"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "evidence" ADD CONSTRAINT "evidence_findingId_fkey" FOREIGN KEY ("findingId") REFERENCES "findings"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "timeline_events" ADD CONSTRAINT "timeline_events_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "timeline_events" ADD CONSTRAINT "timeline_events_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "findings" ADD CONSTRAINT "findings_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "findings" ADD CONSTRAINT "findings_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "findings" ADD CONSTRAINT "findings_assetId_fkey" FOREIGN KEY ("assetId") REFERENCES "assets"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "alerts" ADD CONSTRAINT "alerts_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "alerts" ADD CONSTRAINT "alerts_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "alerts" ADD CONSTRAINT "alerts_findingId_fkey" FOREIGN KEY ("findingId") REFERENCES "findings"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "attack_graph_nodes" ADD CONSTRAINT "attack_graph_nodes_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "attack_graph_nodes" ADD CONSTRAINT "attack_graph_nodes_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "attack_graph_edges" ADD CONSTRAINT "attack_graph_edges_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "attack_graph_edges" ADD CONSTRAINT "attack_graph_edges_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "attack_graph_edges" ADD CONSTRAINT "attack_graph_edges_sourceNodeId_fkey" FOREIGN KEY ("sourceNodeId") REFERENCES "attack_graph_nodes"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "attack_graph_edges" ADD CONSTRAINT "attack_graph_edges_targetNodeId_fkey" FOREIGN KEY ("targetNodeId") REFERENCES "attack_graph_nodes"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "notes" ADD CONSTRAINT "notes_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "notes" ADD CONSTRAINT "notes_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "reports" ADD CONSTRAINT "reports_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "reports" ADD CONSTRAINT "reports_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "conversations" ADD CONSTRAINT "conversations_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "conversations" ADD CONSTRAINT "conversations_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "conversations" ADD CONSTRAINT "conversations_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "conversation_messages" ADD CONSTRAINT "conversation_messages_conversationId_fkey" FOREIGN KEY ("conversationId") REFERENCES "conversations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "conversation_messages" ADD CONSTRAINT "conversation_messages_parentMessageId_fkey" FOREIGN KEY ("parentMessageId") REFERENCES "conversation_messages"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "session_memories" ADD CONSTRAINT "session_memories_conversationId_fkey" FOREIGN KEY ("conversationId") REFERENCES "conversations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "session_memories" ADD CONSTRAINT "session_memories_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "session_memories" ADD CONSTRAINT "session_memories_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "session_memories" ADD CONSTRAINT "session_memories_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "memory_entries" ADD CONSTRAINT "memory_entries_memoryId_fkey" FOREIGN KEY ("memoryId") REFERENCES "session_memories"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "context_windows" ADD CONSTRAINT "context_windows_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "context_windows" ADD CONSTRAINT "context_windows_conversationId_fkey" FOREIGN KEY ("conversationId") REFERENCES "conversations"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "context_windows" ADD CONSTRAINT "context_windows_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "context_windows" ADD CONSTRAINT "context_windows_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "context_entries" ADD CONSTRAINT "context_entries_contextId_fkey" FOREIGN KEY ("contextId") REFERENCES "context_windows"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "prompt_assemblies" ADD CONSTRAINT "prompt_assemblies_reasoningId_fkey" FOREIGN KEY ("reasoningId") REFERENCES "reasoning_sessions"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "prompt_assemblies" ADD CONSTRAINT "prompt_assemblies_contextId_fkey" FOREIGN KEY ("contextId") REFERENCES "context_windows"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "prompt_assemblies" ADD CONSTRAINT "prompt_assemblies_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "prompt_assemblies" ADD CONSTRAINT "prompt_assemblies_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "prompt_assemblies" ADD CONSTRAINT "prompt_assemblies_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "prompt_sections" ADD CONSTRAINT "prompt_sections_promptId_fkey" FOREIGN KEY ("promptId") REFERENCES "prompt_assemblies"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "reasoning_sessions" ADD CONSTRAINT "reasoning_sessions_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "reasoning_sessions" ADD CONSTRAINT "reasoning_sessions_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "reasoning_sessions" ADD CONSTRAINT "reasoning_sessions_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "reasoning_steps" ADD CONSTRAINT "reasoning_steps_reasoningId_fkey" FOREIGN KEY ("reasoningId") REFERENCES "reasoning_sessions"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "provider_models" ADD CONSTRAINT "provider_models_providerId_fkey" FOREIGN KEY ("providerId") REFERENCES "providers"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "executions" ADD CONSTRAINT "executions_providerId_fkey" FOREIGN KEY ("providerId") REFERENCES "providers"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "executions" ADD CONSTRAINT "executions_providerModelId_fkey" FOREIGN KEY ("providerModelId") REFERENCES "provider_models"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "executions" ADD CONSTRAINT "executions_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "executions" ADD CONSTRAINT "executions_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "executions" ADD CONSTRAINT "executions_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "execution_usages" ADD CONSTRAINT "execution_usages_executionId_fkey" FOREIGN KEY ("executionId") REFERENCES "executions"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "streaming_sessions" ADD CONSTRAINT "streaming_sessions_executionId_fkey" FOREIGN KEY ("executionId") REFERENCES "executions"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "streaming_sessions" ADD CONSTRAINT "streaming_sessions_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "streaming_sessions" ADD CONSTRAINT "streaming_sessions_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "streaming_sessions" ADD CONSTRAINT "streaming_sessions_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "streaming_chunks" ADD CONSTRAINT "streaming_chunks_streamingId_fkey" FOREIGN KEY ("streamingId") REFERENCES "streaming_sessions"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "mitre_techniques" ADD CONSTRAINT "mitre_techniques_tacticId_fkey" FOREIGN KEY ("tacticId") REFERENCES "mitre_tactics"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "cvss_details" ADD CONSTRAINT "cvss_details_cveId_fkey" FOREIGN KEY ("cveId") REFERENCES "cves"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "affected_products" ADD CONSTRAINT "affected_products_cveId_fkey" FOREIGN KEY ("cveId") REFERENCES "cves"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ioc_relationships" ADD CONSTRAINT "ioc_relationships_iocId_fkey" FOREIGN KEY ("iocId") REFERENCES "iocs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ioc_relationships" ADD CONSTRAINT "ioc_relationships_cveId_fkey" FOREIGN KEY ("cveId") REFERENCES "cves"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ioc_relationships" ADD CONSTRAINT "ioc_relationships_mitreId_fkey" FOREIGN KEY ("mitreId") REFERENCES "mitre_techniques"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ioc_relationships" ADD CONSTRAINT "ioc_relationships_threatId_fkey" FOREIGN KEY ("threatId") REFERENCES "threat_actors"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ioc_relationships" ADD CONSTRAINT "ioc_relationships_campaignId_fkey" FOREIGN KEY ("campaignId") REFERENCES "threat_campaigns"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ioc_enrichments" ADD CONSTRAINT "ioc_enrichments_iocId_fkey" FOREIGN KEY ("iocId") REFERENCES "iocs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "threat_relationships" ADD CONSTRAINT "threat_relationships_threatId_fkey" FOREIGN KEY ("threatId") REFERENCES "threat_actors"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "threat_relationships" ADD CONSTRAINT "threat_relationships_campaignId_fkey" FOREIGN KEY ("campaignId") REFERENCES "threat_campaigns"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "threat_relationships" ADD CONSTRAINT "threat_relationships_cveId_fkey" FOREIGN KEY ("cveId") REFERENCES "cves"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "threat_relationships" ADD CONSTRAINT "threat_relationships_mitreId_fkey" FOREIGN KEY ("mitreId") REFERENCES "mitre_techniques"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "threat_relationships" ADD CONSTRAINT "threat_relationships_iocId_fkey" FOREIGN KEY ("iocId") REFERENCES "iocs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "threat_relationships" ADD CONSTRAINT "threat_relationships_targetCampaignId_fkey" FOREIGN KEY ("targetCampaignId") REFERENCES "threat_campaigns"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "playbooks" ADD CONSTRAINT "playbooks_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "playbooks" ADD CONSTRAINT "playbooks_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "playbook_steps" ADD CONSTRAINT "playbook_steps_playbookId_fkey" FOREIGN KEY ("playbookId") REFERENCES "playbooks"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "rules" ADD CONSTRAINT "rules_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "rules" ADD CONSTRAINT "rules_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "rule_conditions" ADD CONSTRAINT "rule_conditions_ruleId_fkey" FOREIGN KEY ("ruleId") REFERENCES "rules"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "rule_actions" ADD CONSTRAINT "rule_actions_ruleId_fkey" FOREIGN KEY ("ruleId") REFERENCES "rules"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "automations" ADD CONSTRAINT "automations_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "automations" ADD CONSTRAINT "automations_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "automations" ADD CONSTRAINT "automations_playbookId_fkey" FOREIGN KEY ("playbookId") REFERENCES "playbooks"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "automations" ADD CONSTRAINT "automations_ruleId_fkey" FOREIGN KEY ("ruleId") REFERENCES "rules"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "automation_steps" ADD CONSTRAINT "automation_steps_automationId_fkey" FOREIGN KEY ("automationId") REFERENCES "automations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "automation_executions" ADD CONSTRAINT "automation_executions_automationId_fkey" FOREIGN KEY ("automationId") REFERENCES "automations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "case_flows" ADD CONSTRAINT "case_flows_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "case_flows" ADD CONSTRAINT "case_flows_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "case_flows" ADD CONSTRAINT "case_flows_playbookId_fkey" FOREIGN KEY ("playbookId") REFERENCES "playbooks"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "case_flows" ADD CONSTRAINT "case_flows_automationId_fkey" FOREIGN KEY ("automationId") REFERENCES "automations"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "case_flow_steps" ADD CONSTRAINT "case_flow_steps_caseFlowId_fkey" FOREIGN KEY ("caseFlowId") REFERENCES "case_flows"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "case_flow_executions" ADD CONSTRAINT "case_flow_executions_caseFlowId_fkey" FOREIGN KEY ("caseFlowId") REFERENCES "case_flows"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "workflow_executions" ADD CONSTRAINT "workflow_executions_playbookId_fkey" FOREIGN KEY ("playbookId") REFERENCES "playbooks"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tags" ADD CONSTRAINT "tags_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tag_assignments" ADD CONSTRAINT "tag_assignments_tagId_fkey" FOREIGN KEY ("tagId") REFERENCES "tags"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tag_assignments" ADD CONSTRAINT "tag_assignments_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "comments" ADD CONSTRAINT "comments_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "comments" ADD CONSTRAINT "comments_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "comments" ADD CONSTRAINT "comments_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "attachments" ADD CONSTRAINT "attachments_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "attachments" ADD CONSTRAINT "attachments_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "favorites" ADD CONSTRAINT "favorites_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "notifications" ADD CONSTRAINT "notifications_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_preferences" ADD CONSTRAINT "user_preferences_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "activity_logs" ADD CONSTRAINT "activity_logs_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "activity_logs" ADD CONSTRAINT "activity_logs_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "projects"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "activity_logs" ADD CONSTRAINT "activity_logs_investigationId_fkey" FOREIGN KEY ("investigationId") REFERENCES "investigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "api_keys" ADD CONSTRAINT "api_keys_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ActorTechniques" ADD CONSTRAINT "_ActorTechniques_A_fkey" FOREIGN KEY ("A") REFERENCES "mitre_techniques"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ActorTechniques" ADD CONSTRAINT "_ActorTechniques_B_fkey" FOREIGN KEY ("B") REFERENCES "threat_actors"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CampaignTechniques" ADD CONSTRAINT "_CampaignTechniques_A_fkey" FOREIGN KEY ("A") REFERENCES "mitre_techniques"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CampaignTechniques" ADD CONSTRAINT "_CampaignTechniques_B_fkey" FOREIGN KEY ("B") REFERENCES "threat_campaigns"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_TechniqueMitigations" ADD CONSTRAINT "_TechniqueMitigations_A_fkey" FOREIGN KEY ("A") REFERENCES "mitre_mitigations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_TechniqueMitigations" ADD CONSTRAINT "_TechniqueMitigations_B_fkey" FOREIGN KEY ("B") REFERENCES "mitre_techniques"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CVETechniques" ADD CONSTRAINT "_CVETechniques_A_fkey" FOREIGN KEY ("A") REFERENCES "cves"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CVETechniques" ADD CONSTRAINT "_CVETechniques_B_fkey" FOREIGN KEY ("B") REFERENCES "mitre_techniques"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CVEIOCs" ADD CONSTRAINT "_CVEIOCs_A_fkey" FOREIGN KEY ("A") REFERENCES "cves"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CVEIOCs" ADD CONSTRAINT "_CVEIOCs_B_fkey" FOREIGN KEY ("B") REFERENCES "iocs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_IOCTechniques" ADD CONSTRAINT "_IOCTechniques_A_fkey" FOREIGN KEY ("A") REFERENCES "iocs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_IOCTechniques" ADD CONSTRAINT "_IOCTechniques_B_fkey" FOREIGN KEY ("B") REFERENCES "mitre_techniques"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_IOCActors" ADD CONSTRAINT "_IOCActors_A_fkey" FOREIGN KEY ("A") REFERENCES "iocs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_IOCActors" ADD CONSTRAINT "_IOCActors_B_fkey" FOREIGN KEY ("B") REFERENCES "threat_actors"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_IOCCampaigns" ADD CONSTRAINT "_IOCCampaigns_A_fkey" FOREIGN KEY ("A") REFERENCES "iocs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_IOCCampaigns" ADD CONSTRAINT "_IOCCampaigns_B_fkey" FOREIGN KEY ("B") REFERENCES "threat_campaigns"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ActorCampaigns" ADD CONSTRAINT "_ActorCampaigns_A_fkey" FOREIGN KEY ("A") REFERENCES "threat_actors"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ActorCampaigns" ADD CONSTRAINT "_ActorCampaigns_B_fkey" FOREIGN KEY ("B") REFERENCES "threat_campaigns"("id") ON DELETE CASCADE ON UPDATE CASCADE;

