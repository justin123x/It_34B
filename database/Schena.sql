CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    user_email VARCHAR(255) UNIQUE NOT NULL,
    user_password VARCHAR(255) NOT NULL,
    user_role ENUM('admin','manager','user') DEFAULT 'user',

    -- Email verification fields
    user_is_verfied TINYINT(1) DEFAULT 0,
    user_verification_token VARCHAR(64),
    user_email_verified_expires DATETIME NULL,

    -- date parameters
    user_create_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_update_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP

);

CREATE TABLE IF NOT EXISTS user_activity_logs(
    user_activity_log_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    user_email VARCHAR(255),
    user_activity_log_action VARCHAR(255) NOT NULL,
    user_activity_log_status ENUM('success','failed') DEFAULT 'success',

-- Client PARAMETERS
    user_activity_log_ip_address VARCHAR(45),
    user_activity_log_user VARCHAR(255),
    user_activity_log_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

-- Indexes
    INDEX idx_user_id (user_id),
    INDEX idx_user_action (user_activity_log_action),
    INDEX idx_created_at (user_activity_log_created_at)
   
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;