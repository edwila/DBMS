CREATE VIEW View_User_Information AS
SELECT
user_info.user_id,
user_info.first_name,
user_info.last_name,
user_info.year_of_birth,
user_info.month_of_birth,
user_info.day_of_birth,
user_info.gender,
current_city_info.city_name AS current_city,
current_city_info.state_name AS current_state,
current_city_info.country_name AS current_country,
home_city_info.city_name AS hometown_city,
home_city_info.state_name AS hometown_state,
home_city_info.country_name AS hometown_country,
program_info.institution AS institution_name,
education_info.program_year,
program_info.concentration AS program_concentration,
program_info.degree AS program_degree
FROM Users user_info
LEFT JOIN User_Current_Cities user_current_city ON user_info.user_id = user_current_city.user_id
LEFT JOIN Cities current_city_info ON user_current_city.current_city_id = current_city_info.city_id
LEFT JOIN User_Hometown_Cities user_home_city ON user_info.user_id = user_home_city.user_id
LEFT JOIN Cities home_city_info ON user_home_city.hometown_city_id = home_city_info.city_id
LEFT JOIN Education education_info ON user_info.user_id = education_info.user_id
LEFT JOIN Programs program_info ON education_info.program_id = program_info.program_id;

CREATE VIEW View_Are_Friends AS
SELECT user1_id, user2_id
FROM Friends;

CREATE VIEW View_Photo_Information AS
SELECT
album_info.album_id,
album_info.album_owner_id AS owner_id,
album_info.cover_photo_id,
album_info.album_name,
album_info.album_created_time,
album_info.album_modified_time,
album_info.album_link,
album_info.album_visibility,
photo_info.photo_id,
photo_info.photo_caption,
photo_info.photo_created_time,
photo_info.photo_modified_time,
photo_info.photo_link
FROM Albums album_info
JOIN Photos photo_info ON album_info.album_id = photo_info.album_id;

CREATE VIEW View_Event_Information AS
SELECT
event_info.event_id,
event_info.event_creator_id,
event_info.event_name,
event_info.event_tagline,
event_info.event_description,
event_info.event_host,
event_info.event_type,
event_info.event_subtype,
event_info.event_address,
city_info.city_name AS event_city,
city_info.state_name AS event_state,
city_info.country_name AS event_country,
event_info.event_start_time,
event_info.event_end_time
FROM User_Events event_info
JOIN Cities city_info ON event_info.event_city_id = city_info.city_id;

CREATE VIEW View_Tag_Information AS
SELECT
tag_info.tag_photo_id AS photo_id,
tag_info.tag_subject_id,
tag_info.tag_created_time,
tag_info.tag_x AS tag_x_coordinate,
tag_info.tag_y AS tag_y_coordinate
FROM Tags tag_info;