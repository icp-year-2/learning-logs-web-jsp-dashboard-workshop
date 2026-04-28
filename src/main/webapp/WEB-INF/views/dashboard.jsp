<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">

  <jsp:include page="/WEB-INF/templates/head.jsp">
    <jsp:param name="title" value="Learning Log | Dashboard" />
    <jsp:param name="cssFile" value="dashboard" />
  </jsp:include>

  <body>
    <div class="page">

      <jsp:include page="/WEB-INF/templates/header.jsp" />

      <jsp:include page="/WEB-INF/templates/nav.jsp">
        <jsp:param name="back_title" value="" />
        <jsp:param name="back_href" value="" />
        <jsp:param name="page_title" value="Dashboard" />
        <jsp:param name="add_title" value="My Topics >" />
        <jsp:param name="add_href" value="${pageContext.request.contextPath}/topic" />
      </jsp:include>

      <main class="content">

        <div class="kpi-grid">
          <div class="kpi-card">
            <h3>Total Topics</h3>
            <p class="metric">${totalTopics}</p>
          </div>
          <div class="kpi-card">
            <h3>Total Entries</h3>
            <p class="metric">${totalEntries}</p>
          </div>
          <div class="kpi-card">
            <h3>Entries Today</h3>
            <p class="metric">${entriesToday}</p>
          </div>
          <div class="kpi-card">
            <h3>Topics This Week</h3>
            <p class="metric">${topicsThisWeek}</p>
          </div>
        </div>

        <div class="recent-topics">
          <h3>Recent Topics</h3>
          <ul>
            <c:forEach var="topic" items="${recentTopics}">
              <li>
                <a href="${pageContext.request.contextPath}/entry?topicid=${topic.id}"><c:out value="${topic.name}" /></a>
                <span><fmt:formatDate value="${topic.createdAt}" pattern="MMM d, yyyy" /></span>
              </li>
            </c:forEach>
          </ul>
        </div>

        <%-- ============================================================
             TODO 4: Add Chart.js CDN and Canvas Element
             ============================================================
             Add the Chart.js library via CDN and create a container
             div with a canvas element for the bar chart.

             Steps:
               1. After the closing </div> of the page div (after
                  footer), add the Chart.js CDN script tag:
                  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

               2. Here (inside <main>), create a div with class
                  "chart-container" (CSS already in dashboard.css)

               3. Inside it, add an h3 with text "Entries This Week"

               4. Add a div with class "chart-wrapper" (this constrains
                  the chart height — CSS sets it to 300px)

               5. Inside the wrapper, add a canvas with id "entryChart"

             WHY canvas: Chart.js draws charts onto HTML5 canvas
             elements. The id is used in JavaScript to get a
             reference to the canvas.
             WHY CDN before chart code: The Chart.js library must
             load before your chart script runs.

             The complete code:

               (in <main>, after recent-topics div)
               <div class="chart-container">
                 <h3>Entries This Week</h3>
                 <div class="chart-wrapper">
                   <canvas id="entryChart"></canvas>
                 </div>
               </div>

               (after closing </div> of page div, before </body>)
               <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
             ============================================================ --%>

        <div class="chart-container">
          <h3>Entries This Week</h3>
          <div class="chart-wrapper">
            <canvas id="entryChart"></canvas>
          </div>
        </div>

      </main>

      <%@ include file="/WEB-INF/templates/footer.html" %>

    </div>

    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <%-- ============================================================
         TODO 5: Add Chart.js Bar Chart JavaScript
         ============================================================
         Write a script block that builds two JavaScript arrays from
         the server-side dates and counts, then creates a Chart.js
         bar chart.

         Steps:
           1. Get the canvas element:
              const ctx = document.getElementById("entryChart");

           2. Build the labels array using c:forEach over ${dates}:
              - Use varStatus="status" to track position
              - Add quotes around each date string
              - Add a comma after each item except the last

           3. Build the data array using c:forEach over ${counts}:
              - Same pattern, but no quotes (numbers)

           4. Create the chart with new Chart(ctx, config):
              - type: "bar"
              - data.labels: the dates array
              - data.datasets: one dataset with label "Entries Created"
              - options: responsive, y-axis begins at zero

         WHY c:forEach for both arrays: The dates and counts
         ArrayLists are Java objects on the server. c:forEach
         iterates over them at render time, producing valid
         JavaScript array literals in the HTML output.

         See: references/03-chartjs-basics.md

         The complete code:

           <script>
               const ctx = document.getElementById("entryChart");

               const dates = [
                   <c:forEach var="d" items="${dates}" varStatus="status">
                       "${d}"${!status.last ? ',' : ''}
                   </c:forEach>
               ];

               const counts = [
                   <c:forEach var="c" items="${counts}" varStatus="status">
                       ${c}${!status.last ? ',' : ''}
                   </c:forEach>
               ];

               new Chart(ctx, {
                   type: "bar",
                   data: {
                       labels: dates,
                       datasets: [{
                           label: "Entries Created",
                           data: counts,
                           borderWidth: 2
                       }]
                   },
                   options: {
                       responsive: true,
                       maintainAspectRatio: false,
                       plugins: {
                           legend: {
                               position: "top"
                           }
                       },
                       scales: {
                           y: {
                               beginAtZero: true
                           }
                       }
                   }
               });
           </script>
         ============================================================ --%>

    <script>
        const ctx = document.getElementById("entryChart");

        const dates = [
            <c:forEach var="d" items="${dates}" varStatus="status">
                "${d}"${!status.last ? ',' : ''}
            </c:forEach>
        ];

        const counts = [
            <c:forEach var="c" items="${counts}" varStatus="status">
                ${c}${!status.last ? ',' : ''}
            </c:forEach>
        ];

        new Chart(ctx, {
            type: "bar",
            data: {
                labels: dates,
                datasets: [{
                    label: "Entries Created",
                    data: counts,
                    borderWidth: 2
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        position: "top"
                    }
                },
                scales: {
                    y: {
                        beginAtZero: true
                    }
                }
            }
        });
    </script>
  </body>
</html>
