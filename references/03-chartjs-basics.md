# Chart.js Basics

## CDN Inclusion

Add the Chart.js library via CDN in your page (not in head.jsp — it's page-specific):

```html
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
```

This requires an internet connection. The script tag goes before your chart code.

## Canvas Element

Chart.js renders into a `<canvas>` element. The canvas must be inside a wrapper div with a fixed height — without this, the chart will grow infinitely when `maintainAspectRatio` is `false`:

```html
<div class="chart-wrapper">
    <canvas id="entryChart"></canvas>
</div>
```

```css
.chart-wrapper {
    position: relative;
    height: 300px;
}
```

The `position: relative` on the wrapper is required — Chart.js uses it to calculate the canvas size. The `id` is used in JavaScript to get a reference to the canvas.

## Chart Constructor

Create a chart with `new Chart(ctx, config)`:

```javascript
const ctx = document.getElementById("entryChart");

new Chart(ctx, {
    type: "bar",
    data: {
        labels: ["Mon", "Tue", "Wed"],
        datasets: [{
            label: "Entries Created",
            data: [3, 7, 2],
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
```

## Chart Types

| Type | Description |
|------|-------------|
| `bar` | Vertical bar chart — good for comparing values across categories |
| `line` | Line chart — good for trends over time |
| `pie` | Pie chart — good for showing proportions |
| `doughnut` | Like pie with a hole in the center |

## Passing Server Data to JavaScript

In a JSP, you can't directly pass Java objects to JavaScript. Use JSTL `c:forEach` to build JavaScript arrays:

### Labels (String array)

```jsp
const labels = [
    <c:forEach var="d" items="${dates}" varStatus="status">
        "${d}"${!status.last ? ',' : ''}
    </c:forEach>
];
```

### Data (Number array)

```jsp
const data = [
    <c:forEach var="c" items="${counts}" varStatus="status">
        ${c}${!status.last ? ',' : ''}
    </c:forEach>
];
```

**How it works:**
- `c:forEach` iterates over the server-side ArrayList
- `varStatus="status"` tracks the loop position
- `${!status.last ? ',' : ''}` adds commas between items (but not after the last one)
- The output is valid JavaScript by the time it reaches the browser

## Responsive Options

| Option | Effect |
|--------|--------|
| `responsive: true` | Chart resizes with its container |
| `maintainAspectRatio: false` | Chart fills the container height (use with a fixed-height container) |
| `scales.y.beginAtZero: true` | Y-axis starts at 0 (important for bar charts) |
