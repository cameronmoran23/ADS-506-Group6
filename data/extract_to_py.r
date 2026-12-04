# This script extracts the USgas datasets to CSV so they can be used in Python as well
library(USgas)

# list of datasets available in the USgas package
datasets <- c("us_total", "us_monthly", "us_residential", "usgas")

# output to the folder the script is in
out_dir <- dirname(sys.frame(1)$ofile)

# write us_total as is to a CSV file
write.csv(us_total, file.path(out_dir, "us_total.csv"), row.names = FALSE)

# write us_total filtered to Massachusetts to a CSV file
ma <- subset(us_total, state == "Massachusetts")
write.csv(ma, file.path(out_dir, "us_total_massachusetts.csv"), row.names = FALSE)