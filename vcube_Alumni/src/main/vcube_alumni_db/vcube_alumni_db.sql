CREATE DATABASE IF NOT EXISTS vcube_alumni_db;
USE vcube_alumni_db;

-- Table for Events, News, and Placement Updates
CREATE TABLE events (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150),
    description TEXT,
    event_date DATE,
    type VARCHAR(50), -- Values: 'EVENT', 'PLACEMENT', 'WORKSHOP'
    location VARCHAR(100),
    image_url VARCHAR(255), -- To store banner image path
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert some dummy VCube content so the page isn't empty
INSERT INTO events (title, description, event_date, type, location) VALUES 
('Java Full Stack Workshop', 'A comprehensive 2-day workshop on Spring Boot and Microservices architecture.', '2025-12-10', 'WORKSHOP', 'VCube Kukatpally Campus'),
('Capgemini Recruitment Drive', 'Off-campus drive for 2024/2025 passed outs. Role: Software Analyst.', '2025-12-15', 'PLACEMENT', 'Virtual / Online'),
('Alumni Meet 2025', 'The Grand Annual Alumni Meet for all batches. Dinner and Networking.', '2025-12-25', 'EVENT', 'Marriott Hotel, Hyderabad');

CREATE TABLE alumni (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    password VARCHAR(255),
    role VARCHAR(20) DEFAULT 'ALUMNI',
    branch VARCHAR(50),
    passout_year VARCHAR(10),
    company VARCHAR(100),
    designation VARCHAR(100),
    location VARCHAR(100),
    profile_pic VARCHAR(255),
    bio TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
select * from alumni;
select * from events;
SELECT * FROM alumni WHERE role = 'ADMIN';
-- This inserts an admin with:
-- Email: admin@vcube.com
-- Password: admin (This long string is the BCrypt hash for "admin")

INSERT INTO alumni (name, email, password, role, designation, company, location) 
VALUES (
    'Super Admin', 
    'admin@vcube.com', 
    '$2a$10$D.h/j.0/1.2/3.4/5.6.7.8.9.0.1.2.3.4.5.6.7.8.9.0.1.2', -- Hash for "admin" (example)
    'ADMIN', 
    'System Administrator', 
    'VCube Solutions', 
    'Hyderabad'
);
update alumni set role="admin" where id=1;
UPDATE alumni SET role = 'ADMIN' WHERE email = 'newadmin@vcube.com';
 -- Replace with the email you just registered
-- Insert an Admin user (Password: admin123)
-- Note: In real life, use the Register page to create users so passwords get Hashed.
-- This manual insert is just for setup, you might not be able to login with it until you hash the password.


-- 1. Add Resume Column to Alumni Table
ALTER TABLE alumni ADD COLUMN resume VARCHAR(255);

-- 2. Table for Success Stories (For the scrolling section)
CREATE TABLE success_stories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_name VARCHAR(100),
    company_name VARCHAR(100),
    package VARCHAR(50), -- e.g., "12 LPA"
    designation VARCHAR(100),
    batch_year VARCHAR(10),
    photo_path VARCHAR(255), -- User photo
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Table for Mentors
CREATE TABLE mentors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    expertise VARCHAR(100), -- e.g. "Java Expert"
    experience VARCHAR(50), -- e.g. "15+ Years"
    photo_path VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
select * from success_stories;
select * from mentors;


USE vcube_alumni_db;

CREATE TABLE job_referrals (
    id INT AUTO_INCREMENT PRIMARY KEY,
    alumni_id INT, -- Links to the alumni who posted this
    company_name VARCHAR(100),
    job_role VARCHAR(100),
    description TEXT,
    apply_link VARCHAR(255), -- Or email to send resume to
    status VARCHAR(20) DEFAULT 'PENDING', -- PENDING, APPROVED, REJECTED
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (alumni_id) REFERENCES alumni(id) ON DELETE CASCADE
);


ALTER TABLE job_referrals ADD COLUMN admin_feedback VARCHAR(255);


USE vcube_alumni_db;

-- 1. Create Gallery Table
CREATE TABLE gallery (
    id INT AUTO_INCREMENT PRIMARY KEY,
    image_path VARCHAR(500), -- Can be a URL (Internet) or a File Path (Uploads)
    caption VARCHAR(150),
    category VARCHAR(50), -- e.g., 'EVENTS', 'CAMPUS', 'CONVOCATION'
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Pre-fill with "VCube-Style" Internet Photos
INSERT INTO gallery (image_path, caption, category) VALUES 
('https://images.unsplash.com/photo-1531482615713-2afd69097998?q=80&w=2070', 'Advanced Coding Lab Session', 'CAMPUS'),
('https://images.unsplash.com/photo-1544531586-fde5298cdd40?q=80&w=2070', 'Weekend Workshop on Microservices', 'EVENTS'),
('https://images.unsplash.com/photo-1523240795612-9a054b0db644?q=80&w=2070', 'Batch 2024 Convocation Day', 'CONVOCATION'),
('https://images.unsplash.com/photo-1551836022-d5d88e9218df?q=80&w=2070', 'Placement Success Party', 'EVENTS'),
('https://images.unsplash.com/photo-1524178232363-1fb2b075b655?q=80&w=2070', 'Classroom Training in Progress', 'CAMPUS'),
('https://images.speedycourse.com/18b9ef37-e884-4b8f-85f1-b3246f9566c2-20240828130618458.png?scale=down&w=200&h=200&mode=pad&quality=80&bgcolor=fff', 'VCube Official Logo', 'BRANDING');


USE vcube_alumni_db;

CREATE TABLE contact_messages (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    subject VARCHAR(200),
    message TEXT,
    status VARCHAR(20) DEFAULT 'UNREAD', -- 'UNREAD' or 'READ'
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


USE vcube_alumni_db;

CREATE TABLE applications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    event_id INT,        -- Links to the 'events' table (Admin posts)
    referral_id INT,     -- Links to 'job_referrals' table (Alumni posts)
    student_id INT,      -- The student who applied
    status VARCHAR(20) DEFAULT 'APPLIED',
    applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Foreign Keys
    FOREIGN KEY (student_id) REFERENCES alumni(id) ON DELETE CASCADE
);