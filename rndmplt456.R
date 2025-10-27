# Randomly named R script to create a bar chart

# Data for the bar chart
groups <- c("Group 1", "Group 2", "Group 3", "Group 4", "Group 5")
scores <- c(85, 90, 78, 92, 88)

# Generate the bar chart
barplot(scores,
        names.arg = groups,
        main = "Test Scores by Group",
        xlab = "Groups",
        ylab = "Scores",
        col = "coral",
        border = "red")

# To save the chart as an image file, uncomment the following lines:
# png("test_scores_chart.png", width = 800, height = 600)
# barplot(scores,
#         names.arg = groups,
#         main = "Test Scores by Group",
#         xlab = "Groups",
#         ylab = "Scores",
#         col = "coral",
#         border = "red")
# dev.off()