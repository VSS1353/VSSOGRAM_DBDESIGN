CREATE TABLE "users" (
  "id" integer PRIMARY KEY,
  "user_name" varchar UNIQUE NOT NULL,
  "first_name" varchar,
  "last_name" varchar,
  "email" varchar UNIQUE NOT NULL,
  "phone_number" varchar,
  "profile_picture_url" varchar,
  "bio" text,
  "created_at" timestamp
);

CREATE TABLE "login" (
  "user_id" integer PRIMARY KEY,
  "password_hash" varchar NOT NULL
);

CREATE TABLE "follows" (
  "following_user_id" integer,
  "followed_user_id" integer,
  "created_at" timestamp,
  "Primary" "Key(following_user_id,followed_user_id)"
);

CREATE TABLE "posts" (
  "post_id" integer PRIMARY KEY,
  "user_id" integer NOT NULL,
  "caption" text,
  "location" varchar,
  "music_id" integer,
  "created_at" timestamp
);

CREATE TABLE "post_media" (
  "id" integer PRIMARY KEY,
  "post_id" integer,
  "media_url" varchar NOT NULL,
  "media_type" varchar,
  "position" integer
);

CREATE TABLE "music" (
  "id" integer PRIMARY KEY,
  "title" varchar,
  "artist" varchar,
  "url" varchar,
  "duration_seconds" integer
);

CREATE TABLE "comments" (
  "id" integer PRIMARY KEY,
  "post_id" integer,
  "user_id" integer,
  "content" text,
  "parent_comment_id" integer,
  "created_at" timestamp
);

CREATE TABLE "likes" (
  "user_id" integer,
  "post_id" integer,
  "created_at" timestamp,
  "Primary" "Key(user_id,post_id)"
);

CREATE TABLE "stories" (
  "story_id" integer PRIMARY KEY,
  "user_id" integer,
  "media_url" varchar,
  "caption" text,
  "created_at" timestamp,
  "expires_at" timestamp
);

CREATE TABLE "tags" (
  "id" integer PRIMARY KEY,
  "name" varchar UNIQUE
);

CREATE TABLE "post_tags" (
  "post_id" integer,
  "tag_id" integer,
  "Primary" "Key(post_id,tag_id)"
);

COMMENT ON TABLE "follows" IS 'Tracks who follows whom';

COMMENT ON TABLE "posts" IS 'Each post can have multiple media items (carousel), one optional music, and an optional location';

COMMENT ON COLUMN "post_media"."media_type" IS 'image, video';

COMMENT ON COLUMN "post_media"."position" IS 'Order in carousel';

COMMENT ON COLUMN "music"."url" IS 'Link to audio file or music clip';

COMMENT ON TABLE "comments" IS 'Supports unlimited nested replies using parent_comment_id';

ALTER TABLE "login" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "follows" ADD FOREIGN KEY ("following_user_id") REFERENCES "users" ("id");

ALTER TABLE "follows" ADD FOREIGN KEY ("followed_user_id") REFERENCES "users" ("id");

ALTER TABLE "posts" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "posts" ADD FOREIGN KEY ("music_id") REFERENCES "music" ("id");

ALTER TABLE "post_media" ADD FOREIGN KEY ("post_id") REFERENCES "posts" ("post_id");

ALTER TABLE "comments" ADD FOREIGN KEY ("post_id") REFERENCES "posts" ("post_id");

ALTER TABLE "comments" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "comments" ADD FOREIGN KEY ("parent_comment_id") REFERENCES "comments" ("id");

ALTER TABLE "likes" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "likes" ADD FOREIGN KEY ("post_id") REFERENCES "posts" ("post_id");

ALTER TABLE "stories" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "post_tags" ADD FOREIGN KEY ("post_id") REFERENCES "posts" ("post_id");

ALTER TABLE "post_tags" ADD FOREIGN KEY ("tag_id") REFERENCES "tags" ("id");
