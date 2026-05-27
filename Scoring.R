# Script to score baby guesses
# Sam Siljee
# 27th May 2026

# Load libraries
library(dplyr) # Data manipulation

# Load the guessing data
guesses <- read.delim("baby_guesses.tsv", sep = "\t") %>%
    mutate(DoB = as.Date(DoB, format = "%Y-%m-%d"))

# Load the answers
answers <- read.delim("birth_details.tsv", sep = "\t") %>%
    mutate(DoB = as.Date(DoB, format = "%Y-%m-%d"))

# Score
scores <- data.frame(Names = guesses$Name)

# Sex
scores$Sex <- as.numeric(guesses$Sex == answers$Sex)

# DoB
scores$DoB <- as.numeric(abs(guesses$DoB - answers$DoB))
scores$DoB <- scores$DoB - min(scores$DoB)
scores$DoB <- scores$DoB / max(scores$DoB)

# Labour length
scores$Labour_length <- abs(guesses$Labour_length - answers$Labour_length)
scores$Labour_length <- scores$Labour_length - min(scores$Labour_length)
scores$Labour_length <- scores$Labour_length / max(scores$Labour_length)

# Weight
scores$Weight <- abs(guesses$Weight - answers$Weight)
scores$Weight <- scores$Weight - min(scores$Weight)
scores$Weight <- scores$Weight / max(scores$Weight)

# Length
scores$Length <- abs(guesses$Length - answers$Length)
scores$Length <- scores$Length - min(scores$Length)
scores$Length <- scores$Length / max(scores$Length)

# Hair
scores$Hair <- as.numeric(guesses$Hair == answers$Hair)

# Sum up the scores
scores$Score <- rowSums(scores[,-1])

# Save csv of results
write.csv(scores, "scores.csv", row.names = FALSE)
