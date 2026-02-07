INSERT INTO
Users (user_id, first_name, last_name, year_of_birth, month_of_birth, day_of_birth, gender)
SELECT DISTINCT
user_id, first_name, last_name, year_of_birth, month_of_birth, day_of_birth, gender
FROM
project1.Public_User_Information;

INSERT INTO
Friends (user1_id, user2_id)
SELECT DISTINCT
user1_id, user2_id
FROM
project1.Public_Are_Friends;

INSERT INTO
Cities (city_name, state_name, country_name)
SELECT DISTINCT
current_city, current_state, current_country
FROM
project1.Public_User_Information
UNION
SELECT DISTINCT
hometown_city, hometown_state, hometown_country
FROM
project1.Public_User_Information
UNION
SELECT DISTINCT
event_city, event_state, event_country
FROM
project1.Public_Event_Information;

INSERT INTO
User_Current_Cities (user_id, current_city_id)
SELECT DISTINCT
user_info.user_id, city_info.city_id
FROM
project1.Public_User_Information user_info
JOIN
Cities city_info
ON
user_info.current_city = city_info.city_name
AND
user_info.current_state = city_info.state_name
AND
user_info.current_country = city_info.country_name;

INSERT INTO
User_Hometown_Cities (user_id, hometown_city_id)
SELECT DISTINCT
user_info.user_id, city_info.city_id
FROM
project1.Public_User_Information user_info
JOIN
Cities city_info
ON
user_info.hometown_city = city_info.city_name
AND
user_info.hometown_state = city_info.state_name
AND
user_info.hometown_country = city_info.country_name;

INSERT INTO
Programs (institution, concentration, degree)
SELECT DISTINCT
institution_name, program_concentration, program_degree
FROM
project1.Public_User_Information
WHERE
institution_name
IS NOT NULL;

INSERT INTO
Education (user_id, program_id, program_year)
SELECT DISTINCT
user_info.user_id, program_info.program_id, user_info.program_year
FROM
project1.Public_User_Information user_info
JOIN
Programs program_info
ON
user_info.institution_name = program_info.institution
AND
user_info.program_concentration = program_info.concentration
AND
user_info.program_degree = program_info.degree
WHERE
user_info.institution_name
IS NOT NULL;

INSERT INTO
User_Events (event_id, event_creator_id, event_name, event_tagline, event_description, event_host, event_type, event_subtype, event_address, event_city_id, event_start_time, event_end_time)
SELECT DISTINCT
event_info.event_id, event_info.event_creator_id, event_info.event_name, event_info.event_tagline, event_info.event_description, event_info.event_host, event_info.event_type, event_info.event_subtype, event_info.event_address, city_info.city_id, event_info.event_start_time, event_info.event_end_time
FROM project1.Public_Event_Information event_info
JOIN
Cities city_info
ON
event_info.event_city = city_info.city_name
AND
event_info.event_state = city_info.state_name
AND
event_info.event_country = city_info.country_name;

SET AUTOCOMMIT OFF;

INSERT INTO
Albums (album_id, album_owner_id, album_name, album_created_time, album_modified_time, album_link, album_visibility, cover_photo_id)
SELECT DISTINCT
album_id, owner_id, album_name, album_created_time, album_modified_time, album_link, album_visibility, cover_photo_id
FROM
project1.Public_Photo_Information;

INSERT INTO
Photos (photo_id, album_id, photo_caption, photo_created_time, photo_modified_time, photo_link)
SELECT DISTINCT
photo_id, album_id, photo_caption, photo_created_time, photo_modified_time, photo_link
FROM
project1.Public_Photo_Information;

COMMIT;

SET AUTOCOMMIT ON;

INSERT INTO
Tags (tag_photo_id, tag_subject_id, tag_created_time, tag_x, tag_y)
SELECT DISTINCT
photo_id, tag_subject_id, tag_created_time, tag_x_coordinate, tag_y_coordinate
FROM
project1.Public_Tag_Information;