-- Table: Gender
CREATE TABLE Gender (
    gender_id INT AUTO_INCREMENT,
    gender_name VARCHAR(20) NOT NULL,
    CONSTRAINT PK_Gender PRIMARY KEY (gender_id)
);

-- Table: Role
CREATE TABLE Role (
    role_id INT AUTO_INCREMENT,
    role_name VARCHAR(20) NOT NULL,
    CONSTRAINT PK_Role PRIMARY KEY (role_id)
);

-- Table: Family
CREATE TABLE Family (
    family_id INT AUTO_INCREMENT,
    family_name VARCHAR(100) NOT NULL,
    create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT PK_Family PRIMARY KEY (family_id)
);

-- Table: Type
CREATE TABLE Type (
    type_id INT AUTO_INCREMENT,
    type_name VARCHAR(20) NOT NULL,
    CONSTRAINT PK_Type PRIMARY KEY (type_id)
);

-- Table: Category
CREATE TABLE Category (
    category_id INT AUTO_INCREMENT,
    category_name VARCHAR(50) NOT NULL,
    CONSTRAINT PK_Category PRIMARY KEY (category_id)
);

-- Table: Family Category
CREATE TABLE Family_Category (
    category_id INT AUTO_INCREMENT,
    family_id INT NOT NULL,
    category_name VARCHAR(50) NOT NULL,
    CONSTRAINT PK_Category PRIMARY KEY (category_id),
    CONSTRAINT FK_family_category_family FOREIGN KEY (family_id) REFERENCES Family(family_id)
);

-- Table: User
-- Note: The 'encode' datatype for user_password is not a standard SQL type.
-- We will use a VARCHAR or TEXT type, as passwords should be stored as hashed strings.
CREATE TABLE User (
    user_id INT AUTO_INCREMENT,
    user_username VARCHAR(100) NOT NULL,
    user_password VARCHAR(255) NOT NULL, -- Storing the hashed password
    user_fname VARCHAR(100) NOT NULL,
    user_lname VARCHAR(100) NOT NULL,
    user_display_name VARCHAR(100) NOT NULL,
    user_birth_date DATE NOT NULL,
    user_gender_id INT NOT NULL,
    create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT PK_User PRIMARY KEY (user_id),
    CONSTRAINT FK_User_Gender FOREIGN KEY (user_gender_id) REFERENCES Gender(gender_id)
);

-- Table: assign_group
-- This is a junction table to handle relationships between Family, User, and Role.
-- We'll use a composite primary key to ensure unique combinations.
CREATE TABLE assign_group (
    family_id INT NOT NULL,
    user_id INT NOT NULL,
    role_id INT NOT NULL,
    create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT PK_assign_group PRIMARY KEY (family_id, user_id, role_id),
    CONSTRAINT FK_assign_group_Family FOREIGN KEY (family_id) REFERENCES Family(family_id),
    CONSTRAINT FK_assign_group_User FOREIGN KEY (user_id) REFERENCES User(user_id),
    CONSTRAINT FK_assign_group_Role FOREIGN KEY (role_id) REFERENCES Role(role_id)
);

-- Table: Transaction
CREATE TABLE Transaction (
    transaction_id INT AUTO_INCREMENT,
    user_id INT NOT NULL,
    type_id INT NOT NULL,
    category_id INT NOT NULL,
    description_txt VARCHAR(200),
    create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT PK_Transaction PRIMARY KEY (transaction_id),
    CONSTRAINT FK_Transaction_User FOREIGN KEY (user_id) REFERENCES User(user_id),
    CONSTRAINT FK_Transaction_Type FOREIGN KEY (type_id) REFERENCES Type(type_id),
    CONSTRAINT FK_Transaction_Category FOREIGN KEY (category_id) REFERENCES Category(category_id)
);
