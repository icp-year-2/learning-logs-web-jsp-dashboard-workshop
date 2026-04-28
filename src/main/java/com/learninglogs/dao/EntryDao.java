package com.learninglogs.dao;

import com.learninglogs.entity.Entry;
import com.learninglogs.entity.WeeklyData;
import java.util.ArrayList;

public interface EntryDao {
    boolean insertEntry(Entry entry);
    ArrayList<Entry> fetchAllEntries();
    ArrayList<Entry> fetchEntriesByTopicId(int topicId);

    Entry findEntryById(int id);
    boolean updateEntry(Entry entry);
    boolean deleteEntry(int id);
    ArrayList<Entry> searchEntries(int topicId, String keyword);

    int countEntriesByUserId(int userId);
    int countEntriesTodayByUserId(int userId);

    // ============================================================
    // TODO 2: Add fetchWeeklyEntryCountsByUserId Signature
    // ============================================================
    // Add a method that returns the number of entries per day for
    // the last 7 days. Each day is represented as a WeeklyData
    // object with a date string and a count.
    //
    //   ArrayList<WeeklyData> fetchWeeklyEntryCountsByUserId(int userId)
    //
    // The DAO implementation will use DATE_SUB and GROUP BY to
    // aggregate entries by date. Results are ordered chronologically
    // (oldest first) so the chart reads left-to-right.
    //
    // See: references/01-aggregate-queries.md (DATE_SUB, GROUP BY)
    // See: references/03-chartjs-basics.md
    //
    // The complete code:
    //
    //   ArrayList<WeeklyData> fetchWeeklyEntryCountsByUserId(int userId);
    // ============================================================
    ArrayList<WeeklyData> fetchWeeklyEntryCountsByUserId(int userId);
}
