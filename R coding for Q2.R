# get the start and end points of the range of x from user
start <- as.numeric(readline(prompt= "enter start of  x range: "))
end <- as.numeric(readline(prompt= "enter end of x range: "))

# get the value of the variable sigma from user
sigma <- as.numeric(readline(prompt= "enter the sigma: "))

# get the value of the variable mu from user
mu <- as.numeric(readline(prompt= "enter the mu: "))

# define the range of x as a vector
x <- seq(start, end, by=0.01)

# define the probability density function 
probability_density <- function(x, mu, sigma){
result <- (1/(sqrt(2*pi*sigma^2)))* exp(-((x-mu)^2/(2*sigma^2)))
return (result)
}

# substitute the variables into the probability_density function and name the
# given as pdf_value
pdf_value <- probability_density(x, mu, sigma)

# print the pdf_value for user
print(pdf_value)

# write a caption stating the probability density at mu (mean of x) as a 
# reference value summarizing the probability density values over the entered
# range of x
cat("The probability density value at mu=", mu, "is", 
    probability_density(mu, mu, sigma), "\n")
