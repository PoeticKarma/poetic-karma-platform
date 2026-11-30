-- Poetic Karma: give the OWNER account reviewer powers.
-- This makes the account signed in with poetry.like.karma.13@gmail.com able to
-- SEE all pending blogs/stories/chapters/comments and APPROVE or REJECT them
-- from the site's private Review page (review.html).
-- Safe to re-run: old copies of these rules are removed first.
-- It changes nothing for regular writers or readers.

grant select, update on public.blogs, public.stories, public.chapters, public.comments to authenticated;

drop policy if exists owner_read_blogs on public.blogs;
drop policy if exists owner_update_blogs on public.blogs;
create policy owner_read_blogs on public.blogs for select to authenticated
  using ((auth.jwt() ->> 'email') = 'poetry.like.karma.13@gmail.com');
create policy owner_update_blogs on public.blogs for update to authenticated
  using ((auth.jwt() ->> 'email') = 'poetry.like.karma.13@gmail.com')
  with check ((auth.jwt() ->> 'email') = 'poetry.like.karma.13@gmail.com');

drop policy if exists owner_read_stories on public.stories;
drop policy if exists owner_update_stories on public.stories;
create policy owner_read_stories on public.stories for select to authenticated
  using ((auth.jwt() ->> 'email') = 'poetry.like.karma.13@gmail.com');
create policy owner_update_stories on public.stories for update to authenticated
  using ((auth.jwt() ->> 'email') = 'poetry.like.karma.13@gmail.com')
  with check ((auth.jwt() ->> 'email') = 'poetry.like.karma.13@gmail.com');

drop policy if exists owner_read_chapters on public.chapters;
drop policy if exists owner_update_chapters on public.chapters;
create policy owner_read_chapters on public.chapters for select to authenticated
  using ((auth.jwt() ->> 'email') = 'poetry.like.karma.13@gmail.com');
create policy owner_update_chapters on public.chapters for update to authenticated
  using ((auth.jwt() ->> 'email') = 'poetry.like.karma.13@gmail.com')
  with check ((auth.jwt() ->> 'email') = 'poetry.like.karma.13@gmail.com');

drop policy if exists owner_read_comments on public.comments;
drop policy if exists owner_update_comments on public.comments;
create policy owner_read_comments on public.comments for select to authenticated
  using ((auth.jwt() ->> 'email') = 'poetry.like.karma.13@gmail.com');
create policy owner_update_comments on public.comments for update to authenticated
  using ((auth.jwt() ->> 'email') = 'poetry.like.karma.13@gmail.com')
  with check ((auth.jwt() ->> 'email') = 'poetry.like.karma.13@gmail.com');
