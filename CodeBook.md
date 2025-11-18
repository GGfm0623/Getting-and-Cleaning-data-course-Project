Getting and Cleaning Data – Course Project
1. Dataset Description

The data come from the Human Activity Recognition Using Smartphones project. The dataset contains measurements from accelerometers and gyroscopes on a Samsung Galaxy S smartphone, collected while subjects performed daily activities.

Source:
https://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones

2. Raw Data Used

Your script uses these files from the UCI HAR Dataset:

train/X_train.txt, test/X_test.txt — feature measurements

train/y_train.txt, test/y_test.txt — activity IDs

train/subject_train.txt, test/subject_test.txt — subject IDs

features.txt — names of all measurement variables

activity_labels.txt — links activity IDs to activity names

3. Processing Steps (What run_analysis.R Does)
Step 1 — Merge Training & Test Data

Reads subject, activity, and measurement data for both sets

Assigns column names using features.txt

Combines training and test data into one dataset

Step 2 — Extract Mean and Standard Deviation Measurements

Keeps only variables containing mean() or std()

Also keeps subjectID and activityID

Step 3 — Use Descriptive Activity Names

Merges the data with activity_labels.txt

Replaces activity IDs with names such as WALKING, SITTING, etc.

Step 4 — Clean Variable Names

The script modifies variable names by:

Replacing t with time

Replacing f with frequency

Expanding Acc, Gyro, and Mag

Fixing BodyBody → Body

Removing parentheses and replacing - with _

Step 5 — Create the Final Tidy Dataset

Groups data by subject and activity

Computes the average of each measurement

Outputs the result to tidy_data.txt

4. Variables in the Final Tidy Dataset
Identifiers
Variable	Meaning
subjectID	ID of the participant (1–30)
activityID	Numeric ID for activity (1–6)
activityType	Descriptive activity name
Measurements

All other variables are averages of the selected mean and standard deviation measurements.
Examples:

timeBodyAccelerometer_mean_X

timeBodyAccelerometer_std_Z

frequencyBodyGyroscope_mean_X

There are 66 measurement variables in total (mean and std only).

5. Output File

tidy_data.txt
This file contains:

180 rows (30 subjects × 6 activities)

1 row for each subject/activity combination

Averages of all selected measurement variables