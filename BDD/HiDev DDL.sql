CREATE TABLE "users" (
  "user_id" SERIAL PRIMARY KEY,
  "name" "VARCHAR(100)" NOT NULL,
  "email" "VARCHAR(100)" UNIQUE NOT NULL,
  "password" "VARCHAR(255)",
  "avatar" "VARCHAR(255)",
  "status" BOOLEAN DEFAULT true,
  "national_id" "VARCHAR(20)" UNIQUE,
  "phone" "VARCHAR(20)",
  "registration_date" TIMESTAMP DEFAULT (CURRENT_TIMESTAMP),
  "last_connection" TIMESTAMP
);

CREATE TABLE "roles" (
  "role_id" SERIAL PRIMARY KEY,
  "role_name" "VARCHAR(50)" UNIQUE NOT NULL,
  "description" TEXT
);

CREATE TABLE "permissions" (
  "permission_id" SERIAL PRIMARY KEY,
  "permission_name" "VARCHAR(100)" UNIQUE NOT NULL,
  "description" TEXT
);

CREATE TABLE "user_roles" (
  "user_role_id" SERIAL PRIMARY KEY,
  "user_id" INTEGER NOT NULL,
  "role_id" INTEGER NOT NULL
);

CREATE TABLE "role_permissions" (
  "role_permission_id" SERIAL PRIMARY KEY,
  "role_id" INTEGER NOT NULL,
  "permission_id" INTEGER NOT NULL
);

CREATE TABLE "teacher_information" (
  "teacher_info_id" SERIAL PRIMARY KEY,
  "user_id" INTEGER UNIQUE NOT NULL,
  "cell_phone" "VARCHAR(20)",
  "telephone" "VARCHAR(20)",
  "institutional_email" "VARCHAR(100)",
  "orcid" "VARCHAR(40)",
  "professional_profile" TEXT
);

CREATE TABLE "academic_degrees" (
  "degree_id" SERIAL PRIMARY KEY,
  "teacher_info_id" INTEGER NOT NULL,
  "degree_code" "VARCHAR(50)" NOT NULL,
  "degree_name" "VARCHAR(255)" NOT NULL,
  "level" "VARCHAR(20)" NOT NULL,
  "institution" "VARCHAR(255)" NOT NULL,
  "type" "VARCHAR(50)",
  "registration_number" "VARCHAR(50)",
  "registration_date" DATE,
  "knowledge_area" "VARCHAR(100)",
  "observation" TEXT
);

CREATE TABLE "user_periods" (
  "user_period_id" SERIAL PRIMARY KEY,
  "user_id" INTEGER NOT NULL,
  "period_id" INTEGER NOT NULL,
  "assignment_date" DATE DEFAULT (CURRENT_DATE),
  "active" BOOLEAN DEFAULT true,
  "notes" TEXT
);

CREATE TABLE "career_coordinators_assignments" (
  "coordinator_assignment_id" SERIAL PRIMARY KEY,
  "career_id" INTEGER NOT NULL,
  "user_period_id" INTEGER NOT NULL,
  "active" BOOLEAN DEFAULT true,
  "notes" TEXT
);

CREATE TABLE "teacher_subject_assignments" (
  "assignment_id" SERIAL PRIMARY KEY,
  "user_period_id" INTEGER NOT NULL,
  "career_subject_id" INTEGER NOT NULL,
  "assignment_date" DATE DEFAULT (CURRENT_DATE),
  "active" BOOLEAN DEFAULT true,
  "notes" TEXT
);

CREATE TABLE "academic_periods" (
  "period_id" SERIAL PRIMARY KEY,
  "campus_id" INTEGER NOT NULL,
  "period_code" "VARCHAR(20)" NOT NULL,
  "period_description" "VARCHAR(50)" NOT NULL,
  "start_date" DATE NOT NULL,
  "end_date" DATE NOT NULL,
  "active" BOOLEAN DEFAULT true
);

CREATE TABLE "modalities" (
  "modality_id" SERIAL PRIMARY KEY,
  "modality_name" "VARCHAR(50)" UNIQUE NOT NULL,
  "description" TEXT
);

CREATE TABLE "study_schedules" (
  "schedule_id" SERIAL PRIMARY KEY,
  "schedule_name" "VARCHAR(50)" NOT NULL,
  "description" "VARCHAR(255)"
);

CREATE TABLE "knowledge_areas" (
  "knowledge_area_id" SERIAL PRIMARY KEY,
  "name" "VARCHAR(100)" UNIQUE NOT NULL,
  "description" TEXT,
  "active" BOOLEAN DEFAULT true
);

CREATE TABLE "careers" (
  "career_id" SERIAL PRIMARY KEY,
  "institution_id" INTEGER NOT NULL,
  "career_code" "VARCHAR(20)" UNIQUE NOT NULL,
  "career_name" "VARCHAR(255)" NOT NULL,
  "graduation_profile" TEXT,
  "broad_field" "VARCHAR(100)",
  "specific_field" "VARCHAR(100)",
  "detailed_field" "VARCHAR(100)",
  "degree_awarded" "VARCHAR(255)",
  "teacher_hours" "DECIMAL(7,2)" DEFAULT 0,
  "autonomous_hours" "DECIMAL(7,2)" DEFAULT 0,
  "practical_hours" "DECIMAL(7,2)" DEFAULT 0,
  "teacher_practical_hours" "DECIMAL(7,2)" DEFAULT 0,
  "autonomous_practical_hours" "DECIMAL(7,2)" DEFAULT 0,
  "credits" INTEGER,
  "modality_id" INTEGER,
  "schedule_id" INTEGER,
  "total_periods" INTEGER,
  "weeks_per_period" INTEGER,
  "career_approval_date" DATE,
  "resolution_number" "VARCHAR(50)",
  "active" BOOLEAN DEFAULT true
);

CREATE TABLE "career_documents" (
  "document_id" SERIAL PRIMARY KEY,
  "career_id" INTEGER,
  "document_type" "VARCHAR(50)" NOT NULL,
  "file_name" "VARCHAR(255)" NOT NULL,
  "file_path" "VARCHAR(255)" NOT NULL,
  "upload_date" TIMESTAMP DEFAULT (CURRENT_TIMESTAMP)
);

CREATE TABLE "levels" (
  "level_id" SERIAL PRIMARY KEY,
  "career_id" INTEGER,
  "level_number" INTEGER NOT NULL,
  "level_name" "VARCHAR(50)" NOT NULL
);

CREATE TABLE "level_parallels" (
  "level_parallel_id" SERIAL PRIMARY KEY,
  "level_id" INTEGER NOT NULL,
  "parallel_name" "VARCHAR(2)" NOT NULL,
  "active" BOOLEAN DEFAULT true
);

CREATE TABLE "subjects" (
  "subject_id" SERIAL PRIMARY KEY,
  "subject_code" "VARCHAR(20)" UNIQUE,
  "subject_name" "VARCHAR(100)" NOT NULL,
  "subject_description" TEXT,
  "subject_contribution" TEXT,
  "career_learning_outcome" TEXT,
  "subject_objective" TEXT,
  "subject_learning_outcome" TEXT,
  "teacher_hours" "DECIMAL(5,2)" DEFAULT 0,
  "autonomous_hours" "DECIMAL(5,2)" DEFAULT 0,
  "practical_hours" "DECIMAL(7,2)" DEFAULT 0,
  "teacher_practical_hours" "DECIMAL(5,2)" DEFAULT 0,
  "autonomous_practical_hours" "DECIMAL(5,2)" DEFAULT 0,
  "modality_id" INTEGER,
  "knowledge_area_id" INTEGER,
  "active" BOOLEAN DEFAULT true,
  "teacher_profile_undergraduate" TEXT,
  "teacher_profile_graduate" TEXT
);

CREATE TABLE "career_subjects" (
  "career_subject_id" SERIAL PRIMARY KEY,
  "subject_id" INTEGER NOT NULL,
  "level_id" INTEGER NOT NULL,
  "period_id" INTEGER NOT NULL,
  "active" BOOLEAN DEFAULT true
);

CREATE TABLE "requirements" (
  "requirement_id" SERIAL PRIMARY KEY,
  "main_subject_id" INTEGER,
  "required_subject_id" INTEGER,
  "requirement_type" "VARCHAR(20)" NOT NULL
);

CREATE TABLE "academic_planning" (
  "planning_id" SERIAL PRIMARY KEY,
  "career_subject_id" INTEGER NOT NULL,
  "level_parallel_id" INTEGER,
  "teacher_id" INTEGER NOT NULL,
  "period_id" INTEGER NOT NULL,
  "teaching_resources" TEXT,
  "status" INTEGER DEFAULT 1,
  "active" BOOLEAN DEFAULT true,
  "signed" BOOLEAN DEFAULT false,
  "created_at" TIMESTAMP DEFAULT (CURRENT_TIMESTAMP),
  "updated_at" TIMESTAMP DEFAULT (CURRENT_TIMESTAMP)
);

CREATE TABLE "academic_planning_documents" (
  "document_id" SERIAL PRIMARY KEY,
  "planning_id" INTEGER,
  "file_name" "VARCHAR(255)" NOT NULL,
  "file_path" "VARCHAR(255)" NOT NULL,
  "upload_date" TIMESTAMP DEFAULT (CURRENT_TIMESTAMP)
);

CREATE TABLE "academic_evaluations" (
  "evaluation_id" SERIAL PRIMARY KEY,
  "planning_id" INTEGER NOT NULL,
  "activity_type" INTEGER NOT NULL,
  "activity_name" "VARCHAR(255)" NOT NULL,
  "evidence" "VARCHAR(255)",
  "criteria" TEXT,
  "points" "DECIMAL(5,2)" NOT NULL,
  "percentage" "DECIMAL(5,2)" NOT NULL,
  "final_points" "DECIMAL(5,2)" NOT NULL,
  "week_day" INTEGER
);

CREATE TABLE "bibliographic_references" (
  "reference_id" SERIAL PRIMARY KEY,
  "reference_type" "VARCHAR(20)" NOT NULL,
  "is_internal" BOOLEAN DEFAULT false,
  "institution_id" INTEGER,
  "authors" TEXT NOT NULL,
  "publication_year" INTEGER NOT NULL,
  "title" TEXT NOT NULL,
  "subtitle" TEXT,
  "publisher" "VARCHAR(255)",
  "journal_name" "VARCHAR(255)",
  "volume" "VARCHAR(20)",
  "issue" "VARCHAR(20)",
  "pages" "VARCHAR(50)",
  "doi" "VARCHAR(100)",
  "url" TEXT,
  "access_date" DATE,
  "edition" "VARCHAR(20)",
  "city" "VARCHAR(100)",
  "country" "VARCHAR(100)",
  "isbn" "VARCHAR(20)",
  "issn" "VARCHAR(20)",
  "apa_citation" TEXT NOT NULL,
  "created_by" INTEGER NOT NULL,
  "created_date" TIMESTAMP DEFAULT (CURRENT_TIMESTAMP),
  "updated_date" TIMESTAMP DEFAULT (CURRENT_TIMESTAMP),
  "active" BOOLEAN DEFAULT true,
  "notes" TEXT
);

CREATE TABLE "planning_references" (
  "planning_reference_id" SERIAL PRIMARY KEY,
  "reference_id" INTEGER NOT NULL,
  "planning_id" INTEGER NOT NULL,
  "reference_category" "VARCHAR(20)" DEFAULT 'BASIC',
  "order_number" INTEGER DEFAULT 1,
  "active" BOOLEAN DEFAULT true
);

CREATE TABLE "planning_approvals" (
  "approval_id" SERIAL PRIMARY KEY,
  "approver_id" INTEGER,
  "planning_id" INTEGER,
  "approver_type" "VARCHAR(20)" NOT NULL,
  "status" "VARCHAR(50)",
  "approval_date" TIMESTAMP,
  "comment" TEXT,
  "active" BOOLEAN DEFAULT true
);

CREATE TABLE "activity_types" (
  "activity_type_id" SERIAL PRIMARY KEY,
  "name" "VARCHAR(50)" UNIQUE NOT NULL
);

CREATE TABLE "learning_outcomes" (
  "outcome_id" SERIAL PRIMARY KEY,
  "subject_id" INTEGER NOT NULL,
  "contribution" "VARCHAR(20)" NOT NULL,
  "description" TEXT NOT NULL
);

CREATE TABLE "syllabus_units" (
  "unit_id" SERIAL PRIMARY KEY,
  "subject_id" INTEGER NOT NULL,
  "unit_number" INTEGER NOT NULL,
  "unit_title" "VARCHAR(255)" NOT NULL,
  "unit_description" TEXT,
  "content_units" TEXT,
  "total_hours" INTEGER DEFAULT 0
);

CREATE TABLE "unit_learning_outcomes" (
  "unit_outcome_id" SERIAL PRIMARY KEY,
  "outcome_id" INTEGER NOT NULL,
  "unit_id" INTEGER NOT NULL
);

CREATE TABLE "unit_topics" (
  "topic_id" SERIAL PRIMARY KEY,
  "unit_id" INTEGER NOT NULL,
  "topic_number" INTEGER NOT NULL,
  "topic_title" "VARCHAR(255)" NOT NULL
);

CREATE TABLE "topic_subtopics" (
  "subtopic_id" SERIAL PRIMARY KEY,
  "topic_id" INTEGER NOT NULL,
  "subtopic_number" INTEGER NOT NULL,
  "subtopic_title" "VARCHAR(255)" NOT NULL
);

CREATE TABLE "subtopic_activities" (
  "activity_id" SERIAL PRIMARY KEY,
  "subtopic_id" INTEGER NOT NULL,
  "activity_type_id" INTEGER NOT NULL,
  "planning_id" INTEGER,
  "description" TEXT NOT NULL,
  "hours" "DECIMAL(5,2)" DEFAULT 0
);

CREATE UNIQUE INDEX ON "academic_periods" ("campus_id", "period_code");

ALTER TABLE "user_roles" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("user_id");

ALTER TABLE "user_roles" ADD FOREIGN KEY ("role_id") REFERENCES "roles" ("role_id");

ALTER TABLE "role_permissions" ADD FOREIGN KEY ("role_id") REFERENCES "roles" ("role_id");

ALTER TABLE "role_permissions" ADD FOREIGN KEY ("permission_id") REFERENCES "permissions" ("permission_id");

ALTER TABLE "teacher_information" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("user_id");

ALTER TABLE "academic_degrees" ADD FOREIGN KEY ("teacher_info_id") REFERENCES "teacher_information" ("teacher_info_id");

ALTER TABLE "career_subjects" ADD FOREIGN KEY ("period_id") REFERENCES "academic_periods" ("period_id");

ALTER TABLE "careers" ADD FOREIGN KEY ("modality_id") REFERENCES "modalities" ("modality_id");

ALTER TABLE "careers" ADD FOREIGN KEY ("schedule_id") REFERENCES "study_schedules" ("schedule_id");

ALTER TABLE "levels" ADD FOREIGN KEY ("career_id") REFERENCES "careers" ("career_id");

ALTER TABLE "level_parallels" ADD FOREIGN KEY ("level_id") REFERENCES "levels" ("level_id");

ALTER TABLE "career_subjects" ADD FOREIGN KEY ("subject_id") REFERENCES "subjects" ("subject_id");

ALTER TABLE "career_subjects" ADD FOREIGN KEY ("level_id") REFERENCES "levels" ("level_id");

ALTER TABLE "subjects" ADD FOREIGN KEY ("modality_id") REFERENCES "modalities" ("modality_id");

ALTER TABLE "subjects" ADD FOREIGN KEY ("knowledge_area_id") REFERENCES "knowledge_areas" ("knowledge_area_id");

ALTER TABLE "requirements" ADD FOREIGN KEY ("main_subject_id") REFERENCES "subjects" ("subject_id");

ALTER TABLE "requirements" ADD FOREIGN KEY ("required_subject_id") REFERENCES "subjects" ("subject_id");

ALTER TABLE "career_documents" ADD FOREIGN KEY ("career_id") REFERENCES "careers" ("career_id");

ALTER TABLE "career_coordinators_assignments" ADD FOREIGN KEY ("career_id") REFERENCES "careers" ("career_id") ON DELETE CASCADE;

ALTER TABLE "teacher_subject_assignments" ADD FOREIGN KEY ("career_subject_id") REFERENCES "career_subjects" ("career_subject_id") ON DELETE CASCADE;

ALTER TABLE "user_periods" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("user_id") ON DELETE CASCADE;

ALTER TABLE "user_periods" ADD FOREIGN KEY ("period_id") REFERENCES "academic_periods" ("period_id") ON DELETE CASCADE;

ALTER TABLE "career_coordinators_assignments" ADD FOREIGN KEY ("user_period_id") REFERENCES "user_periods" ("user_period_id") ON DELETE CASCADE;

ALTER TABLE "teacher_subject_assignments" ADD FOREIGN KEY ("user_period_id") REFERENCES "user_periods" ("user_period_id") ON DELETE CASCADE;

ALTER TABLE "academic_planning" ADD FOREIGN KEY ("career_subject_id") REFERENCES "career_subjects" ("career_subject_id") ON DELETE CASCADE;

ALTER TABLE "academic_planning" ADD FOREIGN KEY ("teacher_id") REFERENCES "user_periods" ("user_period_id");

ALTER TABLE "academic_planning_documents" ADD FOREIGN KEY ("planning_id") REFERENCES "academic_planning" ("planning_id");

ALTER TABLE "academic_evaluations" ADD FOREIGN KEY ("planning_id") REFERENCES "academic_planning" ("planning_id") ON DELETE CASCADE;

ALTER TABLE "academic_evaluations" ADD FOREIGN KEY ("activity_type") REFERENCES "activity_types" ("activity_type_id");

ALTER TABLE "planning_references" ADD FOREIGN KEY ("planning_id") REFERENCES "academic_planning" ("planning_id");

ALTER TABLE "planning_references" ADD FOREIGN KEY ("reference_id") REFERENCES "bibliographic_references" ("reference_id");

ALTER TABLE "planning_approvals" ADD FOREIGN KEY ("planning_id") REFERENCES "academic_planning" ("planning_id");

ALTER TABLE "planning_approvals" ADD FOREIGN KEY ("approver_id") REFERENCES "user_periods" ("user_period_id");

ALTER TABLE "learning_outcomes" ADD FOREIGN KEY ("subject_id") REFERENCES "subjects" ("subject_id");

ALTER TABLE "syllabus_units" ADD FOREIGN KEY ("subject_id") REFERENCES "subjects" ("subject_id");

ALTER TABLE "unit_learning_outcomes" ADD FOREIGN KEY ("unit_id") REFERENCES "syllabus_units" ("unit_id");

ALTER TABLE "unit_learning_outcomes" ADD FOREIGN KEY ("outcome_id") REFERENCES "learning_outcomes" ("outcome_id");

ALTER TABLE "unit_topics" ADD FOREIGN KEY ("unit_id") REFERENCES "syllabus_units" ("unit_id");

ALTER TABLE "topic_subtopics" ADD FOREIGN KEY ("topic_id") REFERENCES "unit_topics" ("topic_id");

ALTER TABLE "subtopic_activities" ADD FOREIGN KEY ("subtopic_id") REFERENCES "topic_subtopics" ("subtopic_id");

ALTER TABLE "subtopic_activities" ADD FOREIGN KEY ("activity_type_id") REFERENCES "activity_types" ("activity_type_id");

ALTER TABLE "subtopic_activities" ADD FOREIGN KEY ("planning_id") REFERENCES "academic_planning" ("planning_id");
