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

