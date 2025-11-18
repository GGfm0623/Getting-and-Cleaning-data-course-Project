
# Load required package ---------------------------------------------------

library(dplyr)

# 0. Download and unzip the dataset --------------------------------------

# Create a folder to store the data
if (!file.exists("./getcleandata")) {
  dir.create("./getcleandata")
}

fileurl  <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
zip_path <- "./getcleandata/projectdataset.zip"

# Download the zip file only if it doesn't already exist
if (!file.exists(zip_path)) {
  download.file(fileurl, destfile = zip_path, mode = "wb")
}

# Unzip the dataset if the folder doesn't already exist
if (!file.exists("./getcleandata/UCI HAR Dataset")) {
  unzip(zipfile = zip_path, exdir = "./getcleandata")
}

data_path <- "./getcleandata/UCI HAR Dataset"

# 1. Merge the training and the test sets to create one data set ---------

## 1.1 Read training data
x_train       <- read.table(file.path(data_path, "train", "X_train.txt"))
y_train       <- read.table(file.path(data_path, "train", "y_train.txt"))
subject_train <- read.table(file.path(data_path, "train", "subject_train.txt"))

## 1.2 Read test data
x_test       <- read.table(file.path(data_path, "test", "X_test.txt"))
y_test       <- read.table(file.path(data_path, "test", "y_test.txt"))
subject_test <- read.table(file.path(data_path, "test", "subject_test.txt"))

## 1.3 Read features and activity labels
features <- read.table(file.path(data_path, "features.txt"),
                       col.names = c("featureID", "featureName"))
activityLabels <- read.table(file.path(data_path, "activity_labels.txt"),
                             col.names = c("activityID", "activityType"))

## 1.4 Assign column names
colnames(x_train)       <- features$featureName
colnames(x_test)        <- features$featureName
colnames(y_train)       <- "activityID"
colnames(y_test)        <- "activityID"
colnames(subject_train) <- "subjectID"
colnames(subject_test)  <- "subjectID"

## 1.5 Combine subject, activity, and measurements for train & test
train_data <- cbind(subject_train, y_train, x_train)
test_data  <- cbind(subject_test,  y_test,  x_test)

## 1.6 Merge training and test into one data set
full_data <- rbind(train_data, test_data)

# 2. Extract only the measurements on the mean and standard deviation ----

# We keep:
#  - subjectID
#  - activityID
#  - any feature containing "mean()" or "std()"
mean_std_cols <- grepl("subjectID|activityID|mean\\(\\)|std\\(\\)", 
                       colnames(full_data))

mean_std_data <- full_data[, mean_std_cols]

# 3. Use descriptive activity names to name the activities in the data set

# Merge in the activity labels to get readable activity names
mean_std_data <- merge(mean_std_data, activityLabels,
                       by = "activityID",
                       all.x = TRUE)

# 4. Appropriately label the data set with descriptive variable names ----

# Clean up and expand abbreviations in variable names
clean_names <- colnames(mean_std_data)

clean_names <- gsub("^t", "time", clean_names)
clean_names <- gsub("^f", "frequency", clean_names)
clean_names <- gsub("Acc", "Accelerometer", clean_names)
clean_names <- gsub("Gyro", "Gyroscope", clean_names)
clean_names <- gsub("Mag", "Magnitude", clean_names)
clean_names <- gsub("BodyBody", "Body", clean_names)

# Optional: remove parentheses and dashes for nicer names
clean_names <- gsub("\\()", "", clean_names)
clean_names <- gsub("-", "_", clean_names)

colnames(mean_std_data) <- clean_names

# 5. Create a second, independent tidy data set with the average of
#    each variable for each activity and each subject --------------------

# Group by subject and activity, then compute the mean for each variable
tidy_data <- mean_std_data %>%
  group_by(subjectID, activityID, activityType) %>%
  summarise(across(everything(), mean))

# Write the tidy data to a text file (this is the file you submit)
write.table(tidy_data, "tidy_data.txt", row.names = FALSE)

