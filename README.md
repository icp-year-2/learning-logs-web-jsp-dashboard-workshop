# Learning Logs — Week 10 Dashboard Workshop

## Chart.js Data Visualization

> You built the dashboard in the tutorial — KPI cards, recent topics, and aggregate SQL queries. Now you'll extend it with a **Chart.js bar chart** that visualizes how many entries you've created each day over the last week. This adds a new entity, a GROUP BY query, and client-side charting.

---

## What's Already Done

Everything from the tutorial is provided complete:

| Category | What's Included | Status |
|----------|----------------|--------|
| KPI cards | Total Topics, Total Entries, Entries Today, Topics This Week | Provided |
| Recent topics | List with links and formatted dates | Provided |
| Aggregate DAOs | countTopicsByUserId, countTopicsThisWeekByUserId, fetchRecentTopicsByUserId, countEntriesByUserId, countEntriesTodayByUserId | Provided |
| Dashboard servlet | doGet with all 5 DAO calls and request attributes | Provided |
| CRUD + Auth + Upload | Topics, entries, login, register, file upload | Provided |
| Dashboard CSS | KPI grid, cards, recent topics, chart-container | Provided |

---

## What You'll Build

5 TODOs across 4 files — adding a bar chart showing entries per day for the last 7 days:

| # | File | What You'll Build |
|---|------|-------------------|
| 1 | `WeeklyData.java` | New entity with `String date` and `int count` fields |
| 2 | `EntryDao.java` + `EntryDaoImpl.java` | Add + implement `fetchWeeklyEntryCountsByUserId` — DATE_SUB + GROUP BY query |
| 3 | `DashboardServlet.java` | Call the new DAO method, split into dates/counts lists, set attributes |
| 4 | `dashboard.jsp` | Add Chart.js CDN script and canvas element |
| 5 | `dashboard.jsp` | Write Chart.js JavaScript with c:forEach for data arrays |

---

## Key Learning Points

- **Chart.js library** — client-side charting via CDN, canvas rendering, bar chart configuration
- **Server-to-JavaScript data flow** — passing server data to JS using EL expressions and c:forEach
- **DATE_SUB / GROUP BY** — SQL for aggregating data by date range
- **WeeklyData entity** — simple model class for structured query results
- **c:forEach with varStatus** — generating comma-separated JavaScript arrays from server data

---

## Architecture

```
Browser GET /dashboard
  |
  v
DashboardServlet.doGet()
  |
  +-- (existing) topicDao KPI methods    --> totalTopics, topicsThisWeek, recentTopics
  +-- (existing) entryDao KPI methods    --> totalEntries, entriesToday
  +-- (NEW) entryDao.fetchWeeklyEntryCountsByUserId()
  |     |
  |     v
  |   ArrayList<WeeklyData> --> split into:
  |     +-- ArrayList<String> dates    (x-axis labels)
  |     +-- ArrayList<Integer> counts  (y-axis data)
  |
  v
request.setAttribute("dates", dates)
request.setAttribute("counts", counts)
  |
  v
dashboard.jsp:
  +-- (existing) KPI cards + recent topics
  +-- (NEW) Chart.js CDN <script>
  +-- (NEW) <canvas id="entryChart"> in chart-container div
  +-- (NEW) <script> with c:forEach building labels/data arrays
  +-- (NEW) new Chart() with type "bar"
```

---

## Project Structure

```
learning-logs-web-jsp-dashboard-workshop/
├── .gitignore
├── README.md
├── pom.xml
├── references/
│   ├── 01-aggregate-queries.md
│   ├── 02-dashboard-servlet-pattern.md
│   └── 03-chartjs-basics.md              <-- NEW reference
├── sql/
│   ├── learninglog.sql
│   └── seed.sql
└── src/main/
    ├── java/com/learninglogs/
    │   ├── controller/
    │   │   ├── DashboardServlet.java      <-- TODO 3: weekly data + attributes
    │   │   ├── EntryServlet.java
    │   │   ├── ImageServlet.java
    │   │   ├── LoginServlet.java
    │   │   ├── LogoutServlet.java
    │   │   ├── RegisterServlet.java
    │   │   ├── TopicServlet.java
    │   │   └── filter/
    │   │       └── AuthenticationFilter.java
    │   ├── dao/
    │   │   ├── EntryDao.java              <-- TODO 2: new signature
    │   │   ├── EntryDaoImpl.java          <-- TODO 2: implementation
    │   │   ├── TopicDao.java
    │   │   ├── TopicDaoImpl.java
    │   │   ├── UserDao.java
    │   │   └── UserDaoImpl.java
    │   ├── entity/
    │   │   ├── Entry.java
    │   │   ├── Topic.java
    │   │   ├── User.java
    │   │   └── WeeklyData.java            <-- TODO 1: new entity
    │   └── utils/
    │       ├── CookieUtil.java
    │       ├── DatabaseConnection.java
    │       ├── ImageUtil.java
    │       ├── PasswordUtil.java
    │       ├── SessionUtil.java
    │       └── ValidationUtil.java
    └── webapp/
        ├── error404.jsp
        ├── static/
        │   ├── css/
        │   │   ├── auth.css
        │   │   ├── dashboard.css
        │   │   ├── entry-add.css
        │   │   ├── entry-list.css
        │   │   ├── error.css
        │   │   ├── main.css
        │   │   ├── topic-add.css
        │   │   └── topic-list.css
        │   ├── images/book.png
        │   └── js/.gitkeep
        └── WEB-INF/
            ├── templates/
            │   ├── footer.html
            │   ├── head.jsp
            │   ├── header.jsp
            │   └── nav.jsp
            ├── views/
            │   ├── dashboard.jsp          <-- TODOs 4-5: chart HTML + JS
            │   ├── entry-add-edit.jsp
            │   ├── entry-list.jsp
            │   ├── login.jsp
            │   ├── register.jsp
            │   ├── topic-add-edit.jsp
            │   └── topic-list.jsp
            └── web.xml
```

---

## Getting Started

### 1. Database Setup

Run these files in phpMyAdmin (in order):

```
sql/learninglog.sql    -- creates tables
sql/seed.sql           -- adds sample data with spread dates
```

The seed data spreads entries across the last 7 days so the chart shows meaningful data on first run.

### 2. Build and Run

```bash
mvn clean compile cargo:run
```

Then open: `http://localhost:9090/learning-logs/dashboard`

### 3. Test Users

| Username | Password | Topics | Entries |
|----------|----------|--------|---------|
| testuser | Test@123 | 5 | 10 |
| demouser | Test@123 | 3 | 6 |

### 4. Internet Required

Chart.js is loaded from a CDN. You need an internet connection for the chart to render.

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| Chart doesn't appear | Check browser console for errors — Chart.js CDN requires internet |
| Chart shows no bars | Run seed.sql to add sample data with spread dates |
| "Chart is not defined" in console | Verify the Chart.js CDN `<script>` tag is before your chart code |
| Canvas shows but no chart | Check that the `c:forEach` loops produce valid JavaScript arrays (view page source) |
| Compile error on WeeklyData | Verify WeeklyData.java is in the `entity` package with correct imports |
| "method not found" error | Ensure fetchWeeklyEntryCountsByUserId is in both EntryDao (interface) and EntryDaoImpl |
| Blank dashboard | Check DashboardServlet forwards to the correct JSP path |
