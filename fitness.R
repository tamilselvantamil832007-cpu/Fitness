fitness <- data.frame(Day = 1:12,
                      steps = c(3000,3500,4000,5000,6000,7000,8000,8500,9000,9500,10000,11000),
                      calories = c(150,170,190,230,260,300,340,360,380,400,430,470))

fitness

plot(fitness$steps, fitness$calories,
     xlim = c(3000,11000),
     ylim = c(150,470),
     xlab = "Steps",
     ylab = "Calories",
     type = "l",pch =10,
     col = "skyblue")
plot(fitness$Day, fitness$steps, type = "l", col = "blue", xlab = "Day", ylab = "Steps")

barplot(fitness$calories, col = "blue", xlab = "Day", ylab = "Calories")

fitness$Day[which.max(fitness$steps)]

hist(fitness$steps, col = "lightblue", xlab = "Steps", main = "Steps Distribution")

model <- lm(calories ~ steps, data = fitness)
summary(model)