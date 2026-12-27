
data <- read.table(
  "household_power_consumption.txt",
  header = TRUE,
  sep = ";",
  na.strings = "?",
  colClasses = c("character", "character",
                 rep("numeric", 7))
)

data2 <- subset(data, Date %in% c("1/2/2007", "2/2/2007"))

datetime <- strptime(
  paste(data2$Date, data2$Time),
  "%d/%m/%Y %H:%M:%S"
)

png("plot3.png", width = 480, height = 480)

plot(datetime, data2$Sub_metering_1,
     type = "n",
     xlab = "",
     ylab = "Energy sub metering")

lines(datetime, data2$Sub_metering_1,
      col = "black")

lines(datetime, data2$Sub_metering_2,
      col = "red")

lines(datetime, data2$Sub_metering_3,
      col = "blue")

legend("topright",
       legend = c("Sub_metering_1",
                  "Sub_metering_2",
                  "Sub_metering_3"),
       col = c("black", "red", "blue"),
       lty = 1)

dev.off()
