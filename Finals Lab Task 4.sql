CREATE DATABASE assignment_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE assignment_db;

CREATE TABLE IF NOT EXISTS student (
  username VARCHAR(50) NOT NULL,
  PRIMARY KEY (username)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS assignment (
  shortname VARCHAR(50) NOT NULL,
  due_date DATE NOT NULL,
  url VARCHAR(255) DEFAULT NULL,
  PRIMARY KEY (shortname)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS submission (
  username VARCHAR(50) NOT NULL,
  shortname VARCHAR(50) NOT NULL,
  version INT NOT NULL,
  submit_date DATE NOT NULL,
  data TEXT,
  PRIMARY KEY (username, shortname, version),
  CONSTRAINT fk_submission_student
    FOREIGN KEY (username) REFERENCES student(username)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT fk_submission_assignment
    FOREIGN KEY (shortname) REFERENCES assignment(shortname)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


USE assignment_db;
SHOW TABLES;
DESCRIBE student;
DESCRIBE assignment;
DESCRIBE submission;


SELECT 
  table_name, constraint_name, referenced_table_name 
FROM information_schema.REFERENTIAL_CONSTRAINTS
WHERE constraint_schema = 'assignment_db';






