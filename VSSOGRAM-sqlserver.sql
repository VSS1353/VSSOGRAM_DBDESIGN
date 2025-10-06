CREATE TABLE [users] (
  [id] integer PRIMARY KEY,
  [user_name] nvarchar(255) UNIQUE NOT NULL,
  [first_name] nvarchar(255),
  [last_name] nvarchar(255),
  [email] nvarchar(255) UNIQUE NOT NULL,
  [phone_number] nvarchar(255),
  [profile_picture_url] nvarchar(255),
  [bio] text,
  [created_at] timestamp
)
GO

CREATE TABLE [login] (
  [user_id] integer PRIMARY KEY,
  [password_hash] nvarchar(255) NOT NULL
)
GO

CREATE TABLE [follows] (
  [following_user_id] integer,
  [followed_user_id] integer,
  [created_at] timestamp,
  [Primary] Key(following_user_id,followed_user_id)
)
GO

CREATE TABLE [posts] (
  [post_id] integer PRIMARY KEY,
  [user_id] integer NOT NULL,
  [caption] text,
  [location] nvarchar(255),
  [music_id] integer,
  [created_at] timestamp
)
GO

CREATE TABLE [post_media] (
  [id] integer PRIMARY KEY,
  [post_id] integer,
  [media_url] nvarchar(255) NOT NULL,
  [media_type] nvarchar(255),
  [position] integer
)
GO

CREATE TABLE [music] (
  [id] integer PRIMARY KEY,
  [title] nvarchar(255),
  [artist] nvarchar(255),
  [url] nvarchar(255),
  [duration_seconds] integer
)
GO

CREATE TABLE [comments] (
  [id] integer PRIMARY KEY,
  [post_id] integer,
  [user_id] integer,
  [content] text,
  [parent_comment_id] integer,
  [created_at] timestamp
)
GO

CREATE TABLE [likes] (
  [user_id] integer,
  [post_id] integer,
  [created_at] timestamp,
  [Primary] Key(user_id,post_id)
)
GO

CREATE TABLE [stories] (
  [story_id] integer PRIMARY KEY,
  [user_id] integer,
  [media_url] nvarchar(255),
  [caption] text,
  [created_at] timestamp,
  [expires_at] timestamp
)
GO

CREATE TABLE [tags] (
  [id] integer PRIMARY KEY,
  [name] nvarchar(255) UNIQUE
)
GO

CREATE TABLE [post_tags] (
  [post_id] integer,
  [tag_id] integer,
  [Primary] Key(post_id,tag_id)
)
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Tracks who follows whom',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'follows';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Each post can have multiple media items (carousel), one optional music, and an optional location',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'posts';
GO

EXEC sp_addextendedproperty
@name = N'Column_Description',
@value = 'image, video',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'post_media',
@level2type = N'Column', @level2name = 'media_type';
GO

EXEC sp_addextendedproperty
@name = N'Column_Description',
@value = 'Order in carousel',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'post_media',
@level2type = N'Column', @level2name = 'position';
GO

EXEC sp_addextendedproperty
@name = N'Column_Description',
@value = 'Link to audio file or music clip',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'music',
@level2type = N'Column', @level2name = 'url';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Supports unlimited nested replies using parent_comment_id',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'comments';
GO

ALTER TABLE [login] ADD FOREIGN KEY ([user_id]) REFERENCES [users] ([id])
GO

ALTER TABLE [follows] ADD FOREIGN KEY ([following_user_id]) REFERENCES [users] ([id])
GO

ALTER TABLE [follows] ADD FOREIGN KEY ([followed_user_id]) REFERENCES [users] ([id])
GO

ALTER TABLE [posts] ADD FOREIGN KEY ([user_id]) REFERENCES [users] ([id])
GO

ALTER TABLE [posts] ADD FOREIGN KEY ([music_id]) REFERENCES [music] ([id])
GO

ALTER TABLE [post_media] ADD FOREIGN KEY ([post_id]) REFERENCES [posts] ([post_id])
GO

ALTER TABLE [comments] ADD FOREIGN KEY ([post_id]) REFERENCES [posts] ([post_id])
GO

ALTER TABLE [comments] ADD FOREIGN KEY ([user_id]) REFERENCES [users] ([id])
GO

ALTER TABLE [comments] ADD FOREIGN KEY ([parent_comment_id]) REFERENCES [comments] ([id])
GO

ALTER TABLE [likes] ADD FOREIGN KEY ([user_id]) REFERENCES [users] ([id])
GO

ALTER TABLE [likes] ADD FOREIGN KEY ([post_id]) REFERENCES [posts] ([post_id])
GO

ALTER TABLE [stories] ADD FOREIGN KEY ([user_id]) REFERENCES [users] ([id])
GO

ALTER TABLE [post_tags] ADD FOREIGN KEY ([post_id]) REFERENCES [posts] ([post_id])
GO

ALTER TABLE [post_tags] ADD FOREIGN KEY ([tag_id]) REFERENCES [tags] ([id])
GO
