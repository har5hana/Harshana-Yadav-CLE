
# Week 1 - Data Engineering Fundamentals

import csv
import json
import sqlite3
from pathlib import Path


# 1. Understanding basic data

students = [
    {"id": 1, "name": "Rahul", "age": 21, "marks": 85},
    {"id": 2, "name": "Priya", "age": 22, "marks": 90},
    {"id": 3, "name": "Amit", "age": 20, "marks": 75},
    {"id": 4, "name": "Sneha", "age": 21, "marks": 95}
]

print("Student details:")
print(students)


# 2. Working with an ETL pipeline

# Extract - getting the original data
def extract_data():
    print("\nGetting student data...")
    return students


# Transform - making some changes to the data
def transform_data(data):
    updated_students = []

    for student in data:
        new_student = {
            "id": student["id"],
            "name": student["name"].upper(),
            "age": student["age"],
            "marks": student["marks"]
        }

        if student["marks"] >= 40:
            new_student["result"] = "Pass"
        else:
            new_student["result"] = "Fail"

        updated_students.append(new_student)

    return updated_students


# Load - displaying the processed data
def load_data(data):
    print("\nProcessed student records:")

    for student in data:
        print(student)


# Running all three steps
def run_pipeline():
    data = extract_data()
    data = transform_data(data)
    load_data(data)


run_pipeline()


# 3. Saving data in different formats

# Saving student details in a CSV file
with open("students.csv", "w", newline="") as file:
    writer = csv.DictWriter(
        file,
        fieldnames=["id", "name", "age", "marks"]
    )

    writer.writeheader()
    writer.writerows(students)

print("\nStudent data saved in CSV file.")


# Saving the same data in JSON format
with open("students.json", "w") as file:
    json.dump(students, file, indent=4)

print("Student data saved in JSON file.")


# Reading data back from the JSON file
with open("students.json", "r") as file:
    saved_data = json.load(file)

print("\nData read from JSON:")
print(saved_data)


# 4. Storing data in a database using SQLite

conn = sqlite3.connect("students.db")
cursor = conn.cursor()

cursor.execute("""
CREATE TABLE IF NOT EXISTS students (
    id INTEGER PRIMARY KEY,
    name TEXT,
    age INTEGER,
    marks INTEGER
)
""")

# Adding student records to the table
cursor.executemany("""
INSERT OR REPLACE INTO students (id, name, age, marks)
VALUES (?, ?, ?, ?)
""", [
    (s["id"], s["name"], s["age"], s["marks"])
    for s in students
])

conn.commit()

# Getting all records from the database
cursor.execute("SELECT * FROM students")

print("\nStudents stored in database:")

records = cursor.fetchall()

for record in records:
    print(record)

conn.close()


# 5. Examples of structured data

# Data arranged in rows and columns
student_records = [
    (1, "Rahul", 85),
    (2, "Priya", 90),
    (3, "Amit", 75)
]

print("\nStructured data:")
print(student_records)


# 6. Examples of semi-structured data

# JSON data can have nested values and lists
student_info = {
    "student": {
        "id": 1,
        "name": "Rahul",
        "skills": ["Python", "SQL"]
    }
}

print("\nSemi-structured data:")
print(student_info)


# 7. Examples of unstructured data

# These are examples of files that do not follow a fixed table format
other_files = [
    "student_photo.jpg",
    "lecture_video.mp4",
    "recording.mp3"
]

print("\nUnstructured data:")
print(other_files)


# 8. Processing data in batches

def batch_processing(data):
    print("\nProcessing students in batches:")

    batch_size = 2

    for i in range(0, len(data), batch_size):
        current_batch = data[i:i + batch_size]

        print("Current batch:", current_batch)


batch_processing(students)


# 9. Processing incoming data (Streaming)

def streaming_processing(events):
    print("\nProcessing incoming events:")

    for event in events:
        print("New event received:", event)


events = ["Login", "Purchase", "Logout"]

streaming_processing(events)


# End of Week 1

print("\nWeek 1 practice completed!")
