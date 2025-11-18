Getting and Cleaning Data – Course Project
Overview

This project demonstrates how to collect, clean, and create a tidy dataset from the Human Activity Recognition Using Smartphones data. The raw data contain measurements from smartphone accelerometers and gyroscopes.

The script run_analysis.R performs all steps required to transform the raw data into a tidy dataset.

Files in This Repository
1. run_analysis.R

This R script completes the following steps:

Downloads and unzips the dataset (if not already present).

Merges the training and test datasets into one combined dataset.

Extracts only the measurements on the mean and standard deviation.

Adds descriptive activity names (e.g., WALKING, SITTING).

Renames variables with clean, descriptive labels.

Creates the final tidy dataset containing the average of each variable for each subject and each activity.

Saves the tidy dataset to tidy_data.txt.

2. tidy_data.txt

This is the final output of the analysis.
It contains:

180 rows (30 subjects × 6 activities)

Only mean and standard deviation variables

One row per subject/activity pair

The average value of each measurement

3. CodeBook.md

This document explains:

The raw data used

All cleaning and processing steps

The meaning of each variable in the final tidy dataset

How to Run the Script

Open R or RStudio

Set your working directory to the folder containing this repository

Run the script:

source("run_analysis.R")


The script will:

Download the dataset (if needed)

Clean and process the data

Create the output file: tidy_data.txt

Source of the Data

Human Activity Recognition Using Smartphones Dataset
http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones
