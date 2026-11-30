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
  } catch (e) { blogsBox.textContent = ""; blogsBox.appendChild(el("p", "muted", "Blogs could not be loaded right now.")); }
  try {
    const stories = await fetchRows("stories?select=title,slug,synopsis,genre,cover_image_url,created_at&status=eq.published&order=created_at.desc&limit=10");
    storiesBox.textContent = "";
    if (!stories.length) storiesBox.appendChild(el("p", "muted", "No published stories yet. The first reviewed story will appear here."));
    stories.forEach(s => storiesBox.appendChild(card(s.title, s.genre ? s.genre + " — " + (s.synopsis || "") : (s.synopsis || ""), "story.html?slug=" + encodeURIComponent(s.slug), s.cover_image_url)));
  } catch (e) { storiesBox.textContent = ""; storiesBox.appendChild(el("p", "muted", "Stories could not be loaded right now.")); }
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

const SESSION_KEY = "pk_session";

function getSession() {
  try { return JSON.parse(localStorage.getItem(SESSION_KEY) || "null"); }
  catch (e) { return null; }
}

function saveSession(s) { localStorage.setItem(SESSION_KEY, JSON.stringify(s)); }
function clearSession() { localStorage.removeItem(SESSION_KEY); }

function authErrorText(data, fallback) {
  if (!data) return fallback;
  return data.error_description || data.msg || data.message || data.error || fallback;
}

async function authRequest(path, body) {
  const res = await fetch(`${SUPABASE_URL}/auth/v1/${path}`, {
    method: "POST",
    headers: { apikey: SUPABASE_KEY, "Content-Type": "application/json" },
    body: JSON.stringify(body)
  });
  const data = await res.json().catch(() => ({}));
  if (!res.ok) throw new Error(authErrorText(data, "Request failed: " + res.status));
  return data;
}

async function signUp(email, password) {
  const data = await authRequest("signup", { email, password });
  if (data.access_token) {
    saveSession({ access_token: data.access_token, refresh_token: data.refresh_token, user: data.user });
    return { signedIn: true };
  }
  return { signedIn: false };
}

async function signIn(email, password) {
  const data = await authRequest("token?grant_type=password", { email, password });
  saveSession({ access_token: data.access_token, refresh_token: data.refresh_token, user: data.user });
  return data;
}

async function authedFetch(query) {
  const session = getSession();
  if (!session) throw new Error("not signed in");
  const res = await fetch(`${SUPABASE_URL}/rest/v1/${query}`, {
    headers: { apikey: SUPABASE_KEY, Authorization: "Bearer " + session.access_token }
  });
  if (!res.ok) throw new Error("Database request failed: " + res.status);
  return res.json();
}

async function insertRow(table, row) {
  const session = getSession();
  if (!session) throw new Error("not signed in");
  const res = await fetch(`${SUPABASE_URL}/rest/v1/${table}`, {
    method: "POST",
    headers: {
      apikey: SUPABASE_KEY,
      Authorization: "Bearer " + session.access_token,
      "Content-Type": "application/json",
      Prefer: "return=representation"
    },
    body: JSON.stringify(row)
  });
  if (!res.ok) {
    const text = await res.text().catch(() => "");
    throw new Error(text.slice(0, 160) || ("Request failed: " + res.status));
  }
  return res.json();
}

function slugify(title) {
  const base = title.toLowerCase().trim()
    .replace(/[^a-z0-9]+/g, "-").replace(/^-+|-+$/g, "").slice(0, 60) || "untitled";
  return base + "-" + Math.random().toString(16).slice(2, 6);
}

function showAccountState() {
  const session = getSession();
  const signedInBox = document.getElementById("signed-in-box");
  const guestBox = document.getElementById("guest-box");
  if (session && session.user) {
    signedInBox.hidden = false;
    guestBox.hidden = true;
    document.getElementById("account-status").textContent =
      "You are signed in as " + (session.user.email || "a writer") + ".";
  } else {
    signedInBox.hidden = true;
    guestBox.hidden = false;
  }
}

function loadAccount() {
  showAccountState();
  document.getElementById("signup-form").addEventListener("submit", async (ev) => {
    ev.preventDefault();
    const msg = document.getElementById("signup-msg");
    msg.textContent = "Creating your account…";
    try {
      const email = document.getElementById("signup-email").value.trim();
      const password = document.getElementById("signup-password").value;
      const result = await signUp(email, password);
      if (result.signedIn) {
        msg.textContent = "Account created — you are signed in.";
        showAccountState();
      } else {
        msg.textContent = "Account created. Check your email for the confirmation link, then log in below.";
      }
    } catch (e) { msg.textContent = "Could not create the account: " + e.message; }
  });
  document.getElementById("login-form").addEventListener("submit", async (ev) => {
    ev.preventDefault();
    const msg = document.getElementById("login-msg");
    msg.textContent = "Logging in…";
    try {
      const email = document.getElementById("login-email").value.trim();
      const password = document.getElementById("login-password").value;
      await signIn(email, password);
      msg.textContent = "Logged in.";
      showAccountState();
    } catch (e) { msg.textContent = "Could not log in: " + e.message; }
  });
  document.getElementById("signout-btn").addEventListener("click", () => {
    clearSession();
    showAccountState();
  });
}

async function loadWrite() {
  const session = getSession();
  const guest = document.getElementById("write-guest");
  const forms = document.getElementById("write-forms");
  if (!session || !session.user) {
    guest.hidden = false;
    forms.hidden = true;
    return;
  }
  guest.hidden = true;
  forms.hidden = false;
  document.getElementById("write-email").textContent = session.user.email || "";

  const storySelect = document.getElementById("chapter-story");
  try {
    const myStories = await authedFetch("stories?select=id,title&author_id=eq." + session.user.id + "&order=created_at.desc&limit=50");
    if (!myStories.length) {
      storySelect.appendChild(el("option", null, "No stories yet — start one above first"));
    }
    myStories.forEach(s => {
      const opt = el("option", null, s.title);
      opt.value = s.id;
      storySelect.appendChild(opt);
    });
  } catch (e) {
    storySelect.appendChild(el("option", null, "Could not load your stories"));
  }

  async function refreshMySubs() {
    const box = document.getElementById("my-subs");
    if (!box) return;
    box.textContent = "";
    try {
      const myBlogs = await authedFetch("blogs?select=title,status&author_id=eq." + session.user.id + "&order=created_at.desc&limit=50");
      const myStories = await authedFetch("stories?select=title,status&author_id=eq." + session.user.id + "&order=created_at.desc&limit=50");
      if (!myBlogs.length && !myStories.length) {
        box.appendChild(el("p", "muted", "Nothing yet. Your submissions will appear here with their review status."));
        return;
      }
      myBlogs.forEach(b => box.appendChild(el("p", null, "Blog: " + b.title + " — " + b.status)));
      myStories.forEach(s => box.appendChild(el("p", null, "Story: " + s.title + " — " + s.status)));
    } catch (e) {
      box.appendChild(el("p", "muted", "Could not load your submissions right now."));
    }
  }
  refreshMySubs();

  document.getElementById("blog-form").addEventListener("submit", async (ev) => {
    ev.preventDefault();
    const msg = document.getElementById("blog-msg");
    msg.textContent = "Sending for review…";
    try {
      const title = document.getElementById("blog-title").value.trim();
      await insertRow("blogs", {
        author_id: session.user.id,
        title,
        slug: slugify(title),
        excerpt: document.getElementById("blog-excerpt").value.trim() || null,
        content: document.getElementById("blog-content").value,
        cover_image_url: document.getElementById("blog-cover").value.trim() || null,
        status: "pending",
        copyright_confirmed: true
      });
      msg.textContent = "Sent! Your blog is now Pending Review.";
      ev.target.reset();
      refreshMySubs();
    } catch (e) { msg.textContent = "Could not send the blog: " + e.message; }
  });

  document.getElementById("story-form").addEventListener("submit", async (ev) => {
    ev.preventDefault();
    const msg = document.getElementById("story-msg");
    msg.textContent = "Sending for review…";
    try {
      const title = document.getElementById("story-title").value.trim();
      const rows = await insertRow("stories", {
        author_id: session.user.id,
        title,
        slug: slugify(title),
        genre: document.getElementById("story-genre").value.trim() || null,
        synopsis: document.getElementById("story-synopsis").value.trim() || null,
        cover_image_url: document.getElementById("story-cover").value.trim() || null,
        status: "pending",
        copyright_confirmed: true
      });
      msg.textContent = "Sent! Your story is now Pending Review. Add its first chapter below.";
      refreshMySubs();
      if (rows && rows[0]) {
        const opt = el("option", null, title);
        opt.value = rows[0].id;
        storySelect.appendChild(opt);
        storySelect.value = rows[0].id;
      }
      ev.target.reset();
    } catch (e) { msg.textContent = "Could not send the story: " + e.message; }
  });

  document.getElementById("chapter-form").addEventListener("submit", async (ev) => {
    ev.preventDefault();
    const msg = document.getElementById("chapter-msg");
    msg.textContent = "Sending for review…";
    try {
      await insertRow("chapters", {
        story_id: storySelect.value,
        chapter_number: parseInt(document.getElementById("chapter-number").value, 10),
        title: document.getElementById("chapter-title").value.trim(),
        content: document.getElementById("chapter-content").value,
        status: "pending"
      });
      msg.textContent = "Sent! Your chapter is now Pending Review.";
      ev.target.reset();
    } catch (e) { msg.textContent = "Could not send the chapter: " + e.message; }
  });
}

const page = document.body.dataset.page;
if (page === "home") loadHome();
if (page === "blog") loadBlog();
if (page === "story") loadStory();
if (page === "chapter") loadChapter();
if (page === "account") loadAccount();
if (page === "write") loadWrite();
