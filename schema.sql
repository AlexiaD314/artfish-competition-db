CREATE DATABASE IF NOT EXISTS artfish_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE artfish_db;

CREATE TABLE schools (
    school_id INT AUTO_INCREMENT PRIMARY KEY,
    school_name VARCHAR(150) NOT NULL,
    city VARCHAR(80) NOT NULL,
    county VARCHAR(80) NOT NULL
);

CREATE TABLE participants (
    participant_id INT AUTO_INCREMENT PRIMARY KEY,
    school_id INT NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    grade_level TINYINT NOT NULL CHECK (grade_level BETWEEN 9 AND 12),
    email VARCHAR(120) UNIQUE NOT NULL,
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (school_id) REFERENCES schools(school_id) ON DELETE RESTRICT
);

CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(80) UNIQUE NOT NULL,
    description TEXT
);

CREATE TABLE posters (
    poster_id INT AUTO_INCREMENT PRIMARY KEY,
    participant_id INT NOT NULL,
    category_id INT NOT NULL,
    title VARCHAR(150) NOT NULL,
    book_inspired VARCHAR(150) NOT NULL,
    author_name VARCHAR(100) NOT NULL,
    submission_date DATE NOT NULL,
    status ENUM('Submitted', 'Under Review', 'Approved', 'Disqualified') DEFAULT 'Submitted',
    FOREIGN KEY (participant_id) REFERENCES participants(participant_id) ON DELETE CASCADE,
    FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE RESTRICT
);

CREATE TABLE jury_members (
    jury_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL
);

CREATE TABLE jury_scores (
    score_id INT AUTO_INCREMENT PRIMARY KEY,
    poster_id INT NOT NULL,
    jury_id INT NOT NULL,
    creativity_score DECIMAL(4,2) NOT NULL CHECK (creativity_score BETWEEN 1.00 AND 10.00),
    relevance_score DECIMAL(4,2) NOT NULL CHECK (relevance_score BETWEEN 1.00 AND 10.00),
    technique_score DECIMAL(4,2) NOT NULL CHECK (technique_score BETWEEN 1.00 AND 10.00),
    feedback TEXT,
    evaluated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (poster_id, jury_id),
    FOREIGN KEY (poster_id) REFERENCES posters(poster_id) ON DELETE CASCADE,
    FOREIGN KEY (jury_id) REFERENCES jury_members(jury_id) ON DELETE CASCADE
);

-- Indexes for frequent filtering and leaderboard joins
CREATE INDEX idx_posters_category_status ON posters(category_id, status);
CREATE INDEX idx_scores_poster ON jury_scores(poster_id);
CREATE INDEX idx_participants_school ON participants(school_id);
