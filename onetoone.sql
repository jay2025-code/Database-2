CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username varchar(50) UNIQUE NOT NULL
);

insert into Users(user_id, username) values (1, "Jay");


CREATE TABLE Profiles (
    profile_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT UNIQUE,
    bio TEXT, 
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

INSERT into Profiles (profile_id, user_id, bio) values (1,1,"My First Profile");