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

// Fill an element with text, turning any http(s) URLs into real clickable
// links (built as DOM nodes, so writer content stays safely un-executable).
function fillLinkedText(elm, text) {
  elm.textContent = "";
  const re = /(https?:\/\/[^\s()]+)/g;
  let last = 0, m;
  while ((m = re.exec(text)) !== null) {
    let url = m[1];
    let trail = "";
    while (/[.,;:!?]$/.test(url)) { trail = url.slice(-1) + trail; url = url.slice(0, -1); }
    if (m.index > last) elm.appendChild(document.createTextNode(text.slice(last, m.index)));
    const a = document.createElement("a");
    a.href = url;
    a.textContent = url;
    a.target = "_blank";
    a.rel = url.includes("amazon.") ? "sponsored nofollow noopener" : "noopener";
    elm.appendChild(a);
    if (trail) elm.appendChild(document.createTextNode(trail));
    last = m.index + m[1].length;
  }
  if (last < text.length) elm.appendChild(document.createTextNode(text.slice(last)));
}

function authorName(row) {
  return row && row.profiles && row.profiles.username ? row.profiles.username : null;
}

function card(title, text, href, coverUrl, author) {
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
  if (author) {
    const by = el("p", "author-line", "by ");
    const wa = el("a", null, author);
    wa.href = "writer.html?u=" + encodeURIComponent(author);
    by.appendChild(wa);
    box.appendChild(by);
  }
  if (text) box.appendChild(el("p", "muted", text));
  return box;
}

async function loadHome() {
  const blogsBox = document.getElementById("blogs-list");
  const storiesBox = document.getElementById("stories-list");
  try {
    const blogs = await fetchRows("blogs?select=title,slug,excerpt,cover_image_url,created_at,profiles(username)&status=eq.published&order=created_at.desc&limit=10");
    blogsBox.textContent = "";
    if (!blogs.length) blogsBox.appendChild(el("p", "muted", "No published blogs yet. The first reviewed blog will appear here."));
    blogs.forEach(b => blogsBox.appendChild(card(b.title, b.excerpt || "", "read.html?slug=" + encodeURIComponent(b.slug), b.cover_image_url, authorName(b))));
  } catch (e) { blogsBox.textContent = ""; blogsBox.appendChild(el("p", "muted", "Blogs could not be loaded right now.")); }
  try {
    const stories = await fetchRows("stories?select=title,slug,synopsis,genre,cover_image_url,created_at,profiles(username)&status=eq.published&order=created_at.desc&limit=10");
    storiesBox.textContent = "";
    if (!stories.length) storiesBox.appendChild(el("p", "muted", "No published stories yet. The first reviewed story will appear here."));
    stories.forEach(s => storiesBox.appendChild(card(s.title, s.genre ? s.genre + " — " + (s.synopsis || "") : (s.synopsis || ""), "story.html?slug=" + encodeURIComponent(s.slug), s.cover_image_url, authorName(s))));
  } catch (e) { storiesBox.textContent = ""; storiesBox.appendChild(el("p", "muted", "Stories could not be loaded right now.")); }
}

async function loadBlog() {
  const slug = new URLSearchParams(location.search).get("slug");
  const title = document.getElementById("post-title");
  try {
    const rows = await fetchRows("blogs?select=*,profiles(username)&status=eq.published&slug=eq." + encodeURIComponent(slug || ""));
    if (!rows.length) { title.textContent = "Blog not found"; return; }
    const b = rows[0];
    document.title = b.title + " — Poetic Karma";
    title.textContent = b.title;
    const dateEl = document.getElementById("post-date");
    dateEl.textContent = new Date(b.created_at).toLocaleDateString();
    const bAuthor = authorName(b);
    if (bAuthor) {
      dateEl.appendChild(document.createTextNode(" · by "));
      const wa = el("a", null, bAuthor);
      wa.href = "writer.html?u=" + encodeURIComponent(bAuthor);
      dateEl.appendChild(wa);
    }
    if (b.cover_image_url) { const img = document.getElementById("post-cover"); img.src = b.cover_image_url; img.hidden = false; }
    fillLinkedText(document.getElementById("post-content"), b.content);
    setupEngagement("blog", b.id);
  } catch (e) { title.textContent = "Could not load this blog"; }
}

let currentStory = null;
async function loadStory() {
  const slug = new URLSearchParams(location.search).get("slug");
  const title = document.getElementById("story-title");
  try {
    const rows = await fetchRows("stories?select=*,profiles(username)&status=eq.published&slug=eq." + encodeURIComponent(slug || ""));
    if (!rows.length) {
      title.textContent = "Story not found";
      const nl = document.getElementById("chapter-list");
      if (nl) { nl.textContent = ""; nl.appendChild(el("li", "muted", "No chapters to show.")); }
      return;
    }
    const s = rows[0];
    currentStory = s;
    document.title = s.title + " — Poetic Karma";
    title.textContent = s.title;
    const genreEl = document.getElementById("story-genre");
    genreEl.textContent = s.genre || "";
    const sAuthor = authorName(s);
    if (sAuthor) {
      genreEl.appendChild(document.createTextNode((s.genre ? " · " : "") + "by "));
      const wa = el("a", null, sAuthor);
      wa.href = "writer.html?u=" + encodeURIComponent(sAuthor);
      genreEl.appendChild(wa);
    }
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
    setupEngagement("story", s.id);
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
    fillLinkedText(document.getElementById("chapter-content"), c.content);
    document.getElementById("back-to-story").href = "story.html?slug=";
    const storyRows = await fetchRows("stories?select=slug&status=eq.published&id=eq." + c.story_id);
    if (storyRows.length) document.getElementById("back-to-story").href = "story.html?slug=" + encodeURIComponent(storyRows[0].slug);
    const chapters = await fetchRows("chapters?select=id,chapter_number&status=eq.published&story_id=eq." + c.story_id + "&order=chapter_number.asc");
    const idx = chapters.findIndex(x => x.id === c.id);
    if (idx > 0) { const p = document.getElementById("prev-chapter"); p.href = "chapter.html?id=" + chapters[idx - 1].id; p.hidden = false; }
    if (idx >= 0 && idx < chapters.length - 1) { const n = document.getElementById("next-chapter"); n.href = "chapter.html?id=" + chapters[idx + 1].id; n.hidden = false; }
    setupEngagement("chapter", c.id);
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

async function deleteRows(query) {
  const session = getSession();
  if (!session) throw new Error("not signed in");
  const res = await fetch(`${SUPABASE_URL}/rest/v1/${query}`, {
    method: "DELETE",
    headers: { apikey: SUPABASE_KEY, Authorization: "Bearer " + session.access_token }
  });
  if (!res.ok) throw new Error("Delete failed: " + res.status);
}

async function updateRows(query, patch) {
  const session = getSession();
  if (!session) throw new Error("not signed in");
  const res = await fetch(`${SUPABASE_URL}/rest/v1/${query}`, {
    method: "PATCH",
    headers: {
      apikey: SUPABASE_KEY,
      Authorization: "Bearer " + session.access_token,
      "Content-Type": "application/json",
      Prefer: "return=representation"
    },
    body: JSON.stringify(patch)
  });
  if (!res.ok) {
    const text = await res.text().catch(() => "");
    throw new Error(text.slice(0, 160) || ("Update failed: " + res.status));
  }
  return res.json();
}

// ---- Owner review queue (review.html) ----
function reviewCard(item, table, titleText, metaText, bodyText) {
  const box = el("div", "card");
  box.appendChild(el("h3", null, titleText));
  if (metaText) box.appendChild(el("p", "author-line", metaText));
  const preview = el("p", "muted", (bodyText || "").slice(0, 300) + ((bodyText || "").length > 300 ? "…" : ""));
  box.appendChild(preview);
  if ((bodyText || "").length > 300) {
    const full = el("div", "body-text", bodyText);
    full.hidden = true;
    const toggle = el("button", null, "Read full text");
    toggle.type = "button";
    toggle.addEventListener("click", () => {
      full.hidden = !full.hidden;
      preview.hidden = !full.hidden;
      toggle.textContent = full.hidden ? "Read full text" : "Show less";
    });
    box.appendChild(toggle);
    box.appendChild(full);
  }
  const row = el("p");
  const approve = el("button", null, "✓ Approve — publish it");
  approve.type = "button";
  const reject = el("button", null, "✗ Reject");
  reject.type = "button";
  const msg = document.getElementById("review-msg");
  approve.addEventListener("click", async () => {
    approve.disabled = true; reject.disabled = true;
    try {
      await updateRows(table + "?id=eq." + item.id, { status: "published" });
      msg.textContent = "Published: " + titleText;
      loadReview();
    } catch (e) { msg.textContent = "Could not publish: " + e.message; approve.disabled = false; reject.disabled = false; }
  });
  reject.addEventListener("click", async () => {
    approve.disabled = true; reject.disabled = true;
    try {
      await updateRows(table + "?id=eq." + item.id, { status: "rejected" });
      msg.textContent = "Rejected: " + titleText;
      loadReview();
    } catch (e) { msg.textContent = "Could not reject: " + e.message; approve.disabled = false; reject.disabled = false; }
  });
  row.appendChild(approve);
  row.appendChild(document.createTextNode(" "));
  row.appendChild(reject);
  box.appendChild(row);
  return box;
}

async function fillReviewSection(boxId, query, table, describe) {
  const box = document.getElementById(boxId);
  box.textContent = "";
  try {
    const rows = await authedFetch(query);
    if (!rows.length) { box.appendChild(el("p", "muted", "Nothing waiting.")); return 0; }
    rows.forEach(r => box.appendChild(reviewCard(r, table, ...describe(r))));
    return rows.length;
  } catch (e) {
    box.appendChild(el("p", "muted", "Could not load this list. If you are not on the owner account, submissions stay hidden."));
    return 0;
  }
}

async function loadReview() {
  const session = getSession();
  const loginBox = document.getElementById("review-login");
  const main = document.getElementById("review-main");
  if (!session) { loginBox.hidden = false; main.hidden = true; return; }
  loginBox.hidden = true; main.hidden = false;
  document.getElementById("review-who").textContent =
    "Logged in as " + (session.user && session.user.email ? session.user.email : "owner") +
    ". Only the owner account can see and approve submissions here.";
  const by = r => (r.profiles && r.profiles.username ? "@" + r.profiles.username : "unknown writer") +
    " · " + new Date(r.created_at).toLocaleDateString();
  await fillReviewSection("rev-blogs",
    "blogs?select=id,title,excerpt,content,created_at,profiles(username)&status=eq.pending&order=created_at.asc",
    "blogs", r => [r.title, by(r), r.content || r.excerpt || ""]);
  await fillReviewSection("rev-stories",
    "stories?select=id,title,synopsis,genre,created_at,profiles(username)&status=eq.pending&order=created_at.asc",
    "stories", r => [r.title, (r.genre ? r.genre + " · " : "") + by(r), r.synopsis || ""]);
  await fillReviewSection("rev-chapters",
    "chapters?select=id,title,chapter_number,content,created_at,stories(title)&status=eq.pending&order=created_at.asc",
    "chapters", r => ["Chapter " + r.chapter_number + ": " + r.title,
      (r.stories && r.stories.title ? "Story: " + r.stories.title + " · " : "") + new Date(r.created_at).toLocaleDateString(),
      r.content || ""]);
  await fillReviewSection("rev-comments",
    "comments?select=id,body,target_type,created_at,profiles(username)&status=eq.pending&order=created_at.asc",
    "comments", r => ["Comment on a " + r.target_type, by(r), r.body || ""]);
}

async function setupEngagement(type, targetId) {
  const wrap = document.getElementById("engage");
  if (!wrap || !targetId) return;
  wrap.hidden = false;
  const session = getSession();
  const myId = session && session.user ? session.user.id : null;
  const likeBtn = document.getElementById("like-btn");
  const listBox = document.getElementById("comments-list");
  const formWrap = document.getElementById("comment-form-wrap");

  async function refreshLikes() {
    try {
      const likes = await fetchRows("likes?select=id,user_id&target_type=eq." + type + "&target_id=eq." + targetId + "&limit=1000");
      const mine = myId && likes.some(l => l.user_id === myId);
      likeBtn.textContent = (mine ? "♥" : "♡") + " Karma · " + likes.length;
      likeBtn.classList.toggle("liked", !!mine);
    } catch (e) { likeBtn.textContent = "♥ Karma"; }
  }

  likeBtn.addEventListener("click", async () => {
    if (!myId) { location.href = "account.html"; return; }
    likeBtn.disabled = true;
    try {
      const likes = await fetchRows("likes?select=id&target_type=eq." + type + "&target_id=eq." + targetId + "&user_id=eq." + myId);
      if (likes.length) {
        await deleteRows("likes?target_type=eq." + type + "&target_id=eq." + targetId + "&user_id=eq." + myId);
      } else {
        await insertRow("likes", { user_id: myId, target_type: type, target_id: targetId });
      }
    } catch (e) { /* count refresh below shows the true state */ }
    likeBtn.disabled = false;
    refreshLikes();
  });

  async function refreshComments() {
    try {
      const q = "comments?select=id,body,status,created_at,user_id,profiles(username)&target_type=eq." + type + "&target_id=eq." + targetId + "&order=created_at.asc&limit=200";
      const rows = myId ? await authedFetch(q) : await fetchRows(q);
      listBox.textContent = "";
      if (!rows.length) { listBox.appendChild(el("p", "muted", "No comments yet — be the first.")); return; }
      rows.forEach(c => {
        const box = el("div", "comment");
        const head = el("p", "comment-head");
        const who = el("a", null, "@" + (c.profiles && c.profiles.username ? c.profiles.username : "writer"));
        who.href = "writer.html?u=" + encodeURIComponent(c.profiles && c.profiles.username ? c.profiles.username : "");
        head.appendChild(who);
        head.appendChild(document.createTextNode(" · " + new Date(c.created_at).toLocaleDateString()));
        if (c.status === "pending") head.appendChild(el("span", "pending-badge", "pending review — only you can see this"));
        box.appendChild(head);
        box.appendChild(el("p", "comment-body", c.body));
        listBox.appendChild(box);
      });
    } catch (e) { listBox.textContent = ""; listBox.appendChild(el("p", "muted", "Comments could not be loaded right now.")); }
  }

  formWrap.textContent = "";
  if (myId) {
    const ta = el("textarea");
    ta.id = "comment-input";
    ta.maxLength = 2000;
    ta.placeholder = "Share your thoughts… (comments appear after a quick review)";
    const btn = el("button", null, "Post comment");
    btn.type = "button";
    const note = el("p", "muted", "");
    btn.addEventListener("click", async () => {
      const body = ta.value.trim();
      if (!body) return;
      btn.disabled = true;
      try {
        await insertRow("comments", { user_id: myId, target_type: type, target_id: targetId, body: body, status: "pending" });
        ta.value = "";
        note.textContent = "Posted — thanks! It will appear for everyone after review.";
        refreshComments();
      } catch (e) { note.textContent = "That didn't post — please try again."; }
      btn.disabled = false;
    });
    formWrap.appendChild(ta);
    formWrap.appendChild(btn);
    formWrap.appendChild(note);
  } else {
    const p = el("p", "muted", "");
    const a = el("a", null, "Log in");
    a.href = "account.html";
    p.appendChild(a);
    p.appendChild(document.createTextNode(" to like and join the conversation."));
    formWrap.appendChild(p);
  }

  refreshLikes();
  refreshComments();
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

let recoveryToken = null;

async function handleRecoveryLink() {
  const box = document.getElementById("recovery-box");
  if (!box) return;
  const hash = new URLSearchParams(location.hash.replace(/^#/, ""));
  const query = new URLSearchParams(location.search);
  if (hash.get("type") === "recovery" && hash.get("access_token")) {
    recoveryToken = hash.get("access_token");
    box.hidden = false;
    document.getElementById("guest-box").hidden = true;
    history.replaceState(null, "", location.pathname);
    return;
  }
  if (query.get("type") === "recovery" && query.get("token_hash")) {
    try {
      const data = await authRequest("verify", { token_hash: query.get("token_hash"), type: "recovery" });
      if (data.access_token) {
        recoveryToken = data.access_token;
        box.hidden = false;
        document.getElementById("guest-box").hidden = true;
        history.replaceState(null, "", location.pathname);
      }
    } catch (e) { /* link invalid or expired — normal login still works */ }
  }
}

function loadAccount() {
  handleRecoveryLink();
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
  const forgotBtn = document.getElementById("forgot-btn");
  if (forgotBtn) forgotBtn.addEventListener("click", () => {
    document.getElementById("forgot-form").hidden = false;
    forgotBtn.hidden = true;
  });
  const forgotForm = document.getElementById("forgot-form");
  if (forgotForm) forgotForm.addEventListener("submit", async (ev) => {
    ev.preventDefault();
    const msg = document.getElementById("forgot-msg");
    msg.textContent = "Sending…";
    try {
      const email = document.getElementById("forgot-email").value.trim();
      const redirect = location.origin + location.pathname;
      const res = await fetch(`${SUPABASE_URL}/auth/v1/recover?redirect_to=${encodeURIComponent(redirect)}`, {
        method: "POST",
        headers: { apikey: SUPABASE_KEY, "Content-Type": "application/json" },
        body: JSON.stringify({ email })
      });
      if (!res.ok) { const d = await res.json().catch(() => ({})); throw new Error(authErrorText(d, "Request failed: " + res.status)); }
      msg.textContent = "Reset link sent — check your email, then tap the link in it to set a new password.";
    } catch (e) { msg.textContent = "Could not send the reset link: " + e.message; }
  });
  const recoveryForm = document.getElementById("recovery-form");
  if (recoveryForm) recoveryForm.addEventListener("submit", async (ev) => {
    ev.preventDefault();
    const msg = document.getElementById("recovery-msg");
    msg.textContent = "Saving…";
    try {
      const password = document.getElementById("recovery-password").value;
      const res = await fetch(`${SUPABASE_URL}/auth/v1/user`, {
        method: "PUT",
        headers: { apikey: SUPABASE_KEY, Authorization: "Bearer " + recoveryToken, "Content-Type": "application/json" },
        body: JSON.stringify({ password })
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) throw new Error(authErrorText(data, "Request failed: " + res.status));
      saveSession({ access_token: recoveryToken, user: { email: data.email, id: data.id } });
      msg.textContent = "Password changed — you are signed in.";
      document.getElementById("recovery-box").hidden = true;
      showAccountState();
    } catch (e) { msg.textContent = "Could not set the password: " + e.message; }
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

let browseItems = [];
function renderBrowse() {
  const list = document.getElementById("browse-list");
  const q = (document.getElementById("browse-search").value || "").toLowerCase();
  const genre = document.getElementById("browse-genre").value;
  const type = document.getElementById("browse-type").value;
  const hits = browseItems.filter(it =>
    (!q || it.title.toLowerCase().includes(q) || (it.author || "").toLowerCase().includes(q)) &&
    (!genre || it.genre === genre) &&
    (!type || it.type === type)
  );
  list.textContent = "";
  if (!hits.length) { list.appendChild(el("p", "muted", "Nothing matches that search yet.")); return; }
  hits.forEach(it => list.appendChild(card(it.title, (it.type === "story" ? "Story" : "Blog") + (it.genre ? " · " + it.genre : "") + (it.text ? " — " + it.text : ""), it.href, it.cover, it.author)));
}

async function loadBrowse() {
  const list = document.getElementById("browse-list");
  try {
    const blogs = await fetchRows("blogs?select=title,slug,excerpt,cover_image_url,created_at,profiles(username)&status=eq.published&order=created_at.desc&limit=100");
    const stories = await fetchRows("stories?select=title,slug,synopsis,genre,cover_image_url,created_at,profiles(username)&status=eq.published&order=created_at.desc&limit=100");
    browseItems = [];
    blogs.forEach(b => browseItems.push({ type: "blog", title: b.title, text: b.excerpt || "", genre: "", author: authorName(b), href: "read.html?slug=" + encodeURIComponent(b.slug), cover: b.cover_image_url, created: b.created_at }));
    stories.forEach(s => browseItems.push({ type: "story", title: s.title, text: s.synopsis || "", genre: s.genre || "", author: authorName(s), href: "story.html?slug=" + encodeURIComponent(s.slug), cover: s.cover_image_url, created: s.created_at }));
    browseItems.sort((a, b) => new Date(b.created) - new Date(a.created));
    const genreSel = document.getElementById("browse-genre");
    [...new Set(stories.map(s => s.genre).filter(Boolean))].sort().forEach(g => {
      const opt = el("option", null, g);
      opt.value = g;
      genreSel.appendChild(opt);
    });
    ["browse-search", "browse-genre", "browse-type"].forEach(id => {
      document.getElementById(id).addEventListener("input", renderBrowse);
      document.getElementById(id).addEventListener("change", renderBrowse);
    });
    if (!browseItems.length) { list.textContent = ""; list.appendChild(el("p", "muted", "Nothing published yet — the first reviewed pieces will appear here.")); return; }
    renderBrowse();
  } catch (e) { list.textContent = ""; list.appendChild(el("p", "muted", "Browse could not be loaded right now.")); }
}

async function loadWriter() {
  const u = new URLSearchParams(location.search).get("u") || "";
  const nameEl = document.getElementById("writer-name");
  const blogsBox = document.getElementById("writer-blogs");
  const storiesBox = document.getElementById("writer-stories");
  nameEl.textContent = u ? "@" + u : "Writer";
  document.title = (u ? "@" + u : "Writer") + " — Poetic Karma";
  const enc = encodeURIComponent(u);
  try {
    const blogs = await fetchRows("blogs?select=title,slug,excerpt,cover_image_url,created_at,profiles!inner(username)&profiles.username=eq." + enc + "&status=eq.published&order=created_at.desc&limit=100");
    blogsBox.textContent = "";
    if (!blogs.length) blogsBox.appendChild(el("p", "muted", "No published blogs yet."));
    blogs.forEach(b => blogsBox.appendChild(card(b.title, b.excerpt || "", "read.html?slug=" + encodeURIComponent(b.slug), b.cover_image_url, u)));
  } catch (e) { blogsBox.textContent = ""; blogsBox.appendChild(el("p", "muted", "Blogs could not be loaded right now.")); }
  try {
    const stories = await fetchRows("stories?select=title,slug,synopsis,genre,cover_image_url,created_at,profiles!inner(username)&profiles.username=eq." + enc + "&status=eq.published&order=created_at.desc&limit=100");
    storiesBox.textContent = "";
    if (!stories.length) storiesBox.appendChild(el("p", "muted", "No published stories yet."));
    stories.forEach(s => storiesBox.appendChild(card(s.title, s.genre ? s.genre + " — " + (s.synopsis || "") : (s.synopsis || ""), "story.html?slug=" + encodeURIComponent(s.slug), s.cover_image_url, u)));
  } catch (e) { storiesBox.textContent = ""; storiesBox.appendChild(el("p", "muted", "Stories could not be loaded right now.")); }
}

const page = document.body.dataset.page;
if (page === "home") loadHome();
if (page === "blog") loadBlog();
if (page === "story") loadStory();
if (page === "chapter") loadChapter();
if (page === "account") loadAccount();
if (page === "write") loadWrite();
if (page === "browse") loadBrowse();
if (page === "review") loadReview();
if (page === "writer") loadWriter();
