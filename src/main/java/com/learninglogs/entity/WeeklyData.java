package com.learninglogs.entity;

// ============================================================
// TODO 1: Create the WeeklyData Entity
// ============================================================
// This entity holds one row of chart data: a date string and
// an entry count for that date. The DAO query returns one
// WeeklyData per day, and the servlet splits them into two
// lists (dates and counts) for Chart.js.
//
// Steps:
//   1. Add two private fields:
//      - String date  (the date as "YYYY-MM-DD")
//      - int count    (number of entries on that date)
//
//   2. Add a 2-argument constructor:
//      WeeklyData(String date, int count)
//
//   3. Add getters and setters for both fields
//
// WHY String for date: JavaScript/Chart.js works with string
// labels. Storing as String avoids extra date formatting in
// the servlet.
//
// The complete code:
//
//   private String date;
//   private int count;
//
//   public WeeklyData(String date, int count) {
//       this.date = date;
//       this.count = count;
//   }
//
//   public String getDate() {
//       return date;
//   }
//
//   public void setDate(String date) {
//       this.date = date;
//   }
//
//   public int getCount() {
//       return count;
//   }
//
//   public void setCount(int count) {
//       this.count = count;
//   }
// ============================================================
public class WeeklyData {

    private String date;
    private int count;

    public WeeklyData(String date, int count) {
        this.date = date;
        this.count = count;
    }

    public String getDate() {
        return date;
    }

    public void setDate(String date) {
        this.date = date;
    }

    public int getCount() {
        return count;
    }

    public void setCount(int count) {
        this.count = count;
    }
}
