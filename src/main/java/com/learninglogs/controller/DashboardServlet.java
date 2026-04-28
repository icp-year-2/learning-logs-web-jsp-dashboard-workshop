package com.learninglogs.controller;

import com.learninglogs.dao.EntryDao;
import com.learninglogs.dao.EntryDaoImpl;
import com.learninglogs.dao.TopicDao;
import com.learninglogs.dao.TopicDaoImpl;
import com.learninglogs.entity.Topic;
import com.learninglogs.entity.User;
import com.learninglogs.entity.WeeklyData;
import com.learninglogs.utils.SessionUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.ArrayList;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private final TopicDao topicDao = new TopicDaoImpl();
    private final EntryDao entryDao = new EntryDaoImpl();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) SessionUtil.getAttribute(request, "user");

        int totalTopics = topicDao.countTopicsByUserId(user.getId());
        int topicsThisWeek = topicDao.countTopicsThisWeekByUserId(user.getId());
        ArrayList<Topic> recentTopics = topicDao.fetchRecentTopicsByUserId(user.getId(), 5);
        int totalEntries = entryDao.countEntriesByUserId(user.getId());
        int entriesToday = entryDao.countEntriesTodayByUserId(user.getId());

        request.setAttribute("totalTopics", totalTopics);
        request.setAttribute("topicsThisWeek", topicsThisWeek);
        request.setAttribute("recentTopics", recentTopics);
        request.setAttribute("totalEntries", totalEntries);
        request.setAttribute("entriesToday", entriesToday);

        // ============================================================
        // TODO 3: Fetch Weekly Entry Counts and Set Chart Data
        // ============================================================
        // Call the new DAO method to get entries-per-day for the
        // last 7 days, then split the results into two ArrayLists
        // that Chart.js can use as labels (dates) and data (counts).
        //
        // Steps:
        //   1. Call entryDao.fetchWeeklyEntryCountsByUserId(user.getId())
        //      to get an ArrayList<WeeklyData>
        //
        //   2. Create two lists:
        //      - ArrayList<String> dates   (for x-axis labels)
        //      - ArrayList<Integer> counts (for y-axis data)
        //
        //   3. Loop through the WeeklyData list:
        //      - dates.add(wd.getDate())
        //      - counts.add(wd.getCount())
        //
        //   4. Set both as request attributes:
        //      - "dates" and "counts"
        //
        // WHY split into two lists: Chart.js needs separate arrays
        // for labels and data. The servlet does this split so the
        // JSP can iterate over each independently.
        //
        // The complete code:
        //
        //   ArrayList<WeeklyData> weeklyData = entryDao.fetchWeeklyEntryCountsByUserId(user.getId());
        //
        //   ArrayList<String> dates = new ArrayList<>();
        //   ArrayList<Integer> counts = new ArrayList<>();
        //   for (WeeklyData wd : weeklyData) {
        //       dates.add(wd.getDate());
        //       counts.add(wd.getCount());
        //   }
        //
        //   request.setAttribute("dates", dates);
        //   request.setAttribute("counts", counts);
        // ============================================================
        ArrayList<WeeklyData> weeklyData = entryDao.fetchWeeklyEntryCountsByUserId(user.getId());

        ArrayList<String> dates = new ArrayList<>();
        ArrayList<Integer> counts = new ArrayList<>();
        for (WeeklyData wd : weeklyData) {
            dates.add(wd.getDate());
            counts.add(wd.getCount());
        }

        request.setAttribute("dates", dates);
        request.setAttribute("counts", counts);

        request.getRequestDispatcher("/WEB-INF/views/dashboard.jsp")
               .forward(request, response);
    }
}
