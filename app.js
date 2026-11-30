const SUPABASE_URL = "https://glgzgkzmkhzlmxritwlp.supabase.co";
const SUPABASE_KEY = "sb_publishable_C3sTB7RzE5IBdzuoeoVGTQ_K3wGYKR0";

async function fetchRows(query) {
  const res = await fetch(`${SUPABASE_URL}/rest/v1/${query}`, {
    headers: { apikey: SUPABASE_KEY, Authorization: "Bearer " + SUPABASE_KEY }
  });
  if (!res.ok) {
    const body = await res.text().catch(() => "");
    throw new Error("code " + res.status + " " + body.slice(0, 120));
  }
  return res.json();
}

function el(tag, className, text) {
  const node = document.createElement(tag);
  if (className) node.className = className;
  if (text != null) node.textContent = text;
  return node;
}

function card(title, text, href, coverUrl) {
  const box = el("div", "card");
  if (coverUrl) {
    const img = el("img");
    img.src = coverUrl;
    img.alt = "";
    box.appendChild(img);
  }
  const h = el("h3");
  const a = el("a", null, title);
  a.href = href;
  h.appendChild(a);
  box.appendChild(h);
  if (text) box.appendChild(el("p", "muted", text));
  return box;
}

async function loadHome() {
  const blogsBox = document.getElementById("blogs-list");
  const storiesBox = document.getElementById("stories-list");
  try {
    const blogs = await fetchRows("blogs?select=title,slug,excerpt,cover_image_url,created_at&status=eq.published&order=created_at.desc&limit=10");
    blogsBox.textContent = "";
    if (!blogs.length) blogsBox.appendChild(el("p", "muted", "No published blogs yet. The first reviewed blog will appear here."));
    blogs.forEach(b => blogsBox.appendChild(card(b.title, b.excerpt || "", "read.html?slug=" + encodeURIComponent(b.slug), b.cover_image_url)));
  } catch (e) { blogsBox.textContent = ""; blogsBox.appendChild(el("p", "muted", "Blogs could not be loaded right now. [" + e.message + "]")); }
  try {
    const stories = await fetchRows("stories?select=title,slug,synopsis,genre,cover_image_url,created_at&status=eq.published&order=created_at.desc&limit=10");
    storiesBox.textContent = "";
    if (!stories.length) storiesBox.appendChild(el("p", "muted", "No published stories yet. The first reviewed story will appear here."));
    stories.forEach(s => storiesBox.appendChild(card(s.title, s.genre ? s.genre + " — " + (s.synopsis || "") : (s.synopsis || ""), "story.html?slug=" + encodeURIComponent(s.slug), s.cover_image_url)));
  } catch (e) { storiesBox.textContent = ""; storiesBox.appendChild(el("p", "muted", "Stories could not be loaded right now. [" + e.message + "]")); }
}

async function loadBlog() {
  const slug = new URLSearchParams(location.search).get("slug");
  const title = document.getElementById("post-title");
  try {
    const rows = await fetchRows("blogs?select=*&status=eq.published&slug=eq." + encodeURIComponent(slug || ""));
    if (!rows.length) { title.textContent = "Blog not found"; return; }
    const b = rows[0];
    document.title = b.title + " — Poetic Karma";
    title.textContent = b.title;
    document.getElementById("post-date").textContent = new Date(b.created_at).toLocaleDateString();
    if (b.cover_image_url) { const img = document.getElementById("post-cover"); img.src = b.cover_image_url; img.hidden = false; }
    document.getElementById("post-content").textContent = b.content;
  } catch (e) { title.textContent = "Could not load this blog"; }
}

let currentStory = null;
async function loadStory() {
  const slug = new URLSearchParams(location.search).get("slug");
  const title = document.getElementById("story-title");
  try {
    const rows = await fetchRows("stories?select=*&status=eq.published&slug=eq." + encodeURIComponent(slug || ""));
    if (!rows.length) { title.textContent = "Story not found"; return; }
    const s = rows[0];
    currentStory = s;
    document.title = s.title + " — Poetic Karma";
    title.textContent = s.title;
    document.getElementById("story-genre").textContent = s.genre || "";
    if (s.cover_image_url) { const img = document.getElementById("story-cover"); img.src = s.cover_image_url; img.hidden = false; }
    document.getElementById("story-synopsis").textContent = s.synopsis || "";
    const chapters = await fetchRows("chapters?select=id,chapter_number,title&status=eq.published&story_id=eq." + s.id + "&order=chapter_number.asc");
    const list = document.getElementById("chapter-list");
    list.textContent = "";
    if (!chapters.length) list.appendChild(el("li", "muted", "No published chapters yet."));
    chapters.forEach(c => {
      const li = el("li");
      const a = el("a", null, "Chapter " + c.chapter_number + ": " + c.title);
      a.href = "chapter.html?id=" + c.id;
      li.appendChild(a);
      list.appendChild(li);
    });
  } catch (e) { title.textContent = "Could not load this story"; }
}

async function loadChapter() {
  const id = new URLSearchParams(location.search).get("id");
  const title = document.getElementById("chapter-title");
  try {
    const rows = await fetchRows("chapters?select=*&status=eq.published&id=eq." + encodeURIComponent(id || ""));
    if (!rows.length) { title.textContent = "Chapter not found"; return; }
    const c = rows[0];
    document.title = c.title + " — Poetic Karma";
    title.textContent = "Chapter " + c.chapter_number + ": " + c.title;
    document.getElementById("chapter-content").textContent = c.content;
    document.getElementById("back-to-story").href = "story.html?slug=";
    const storyRows = await fetchRows("stories?select=slug&status=eq.published&id=eq." + c.story_id);
    if (storyRows.length) document.getElementById("back-to-story").href = "story.html?slug=" + encodeURIComponent(storyRows[0].slug);
    const chapters = await fetchRows("chapters?select=id,chapter_number&status=eq.published&story_id=eq." + c.story_id + "&order=chapter_number.asc");
    const idx = chapters.findIndex(x => x.id === c.id);
    if (idx > 0) { const p = document.getElementById("prev-chapter"); p.href = "chapter.html?id=" + chapters[idx - 1].id; p.hidden = false; }
    if (idx >= 0 && idx < chapters.length - 1) { const n = document.getElementById("next-chapter"); n.href = "chapter.html?id=" + chapters[idx + 1].id; n.hidden = false; }
  } catch (e) { title.textContent = "Could not load this chapter"; }
}

const page = document.body.dataset.page;
if (page === "home") loadHome();
if (page === "blog") loadBlog();
if (page === "story") loadStory();
if (page === "chapter") loadChapter();
