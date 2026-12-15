
# Week 2 - Python Programming

# 1. Variables and data types

name = "Rahul"
age = 21
marks = 85.5
is_passed = True

print("Student Name:", name)
print("Age:", age)
print("Marks:", marks)
print("Passed:", is_passed)

# Checking the type of each variable
print(type(name))
print(type(age))
print(type(marks))
print(type(is_passed))


# 2. Type conversion

number = "100"

# Converting string into integer
number = int(number)

print("After conversion:", number + 50)

value = 25
value = str(value)

print("Converted value:", value)


# 3. Operators in Python

a = 20
b = 10

# Basic mathematical operations
print("Addition:", a + b)
print("Subtraction:", a - b)
print("Multiplication:", a * b)
print("Division:", a / b)
print("Floor Division:", a // b)
print("Remainder:", a % b)
print("Power:", a ** b)

# Comparing two values
print(a > b)
print(a < b)
print(a == b)
print(a != b)

# Using logical operators
print(a > 10 and b < 20)
print(a > 10 or b > 20)
print(not(a > 10))


# 4. If else conditions

marks = 75

if marks >= 90:
    print("Grade A")

elif marks >= 75:
    print("Grade B")

elif marks >= 60:
    print("Grade C")

else:
    print("Grade D")


# 5. Loops

# Printing numbers using for loop
for i in range(1, 6):
    print(i)


# Running a loop using while
count = 1

while count <= 5:
    print("Count is:", count)
    count += 1


# Stopping the loop using break
for i in range(1, 10):
    if i == 5:
        break
    print(i)


# Skipping a value using continue
for i in range(1, 6):
    if i == 3:
        continue
    print(i)


# 6. Python data structures

# List - stores multiple values

numbers = [10, 20, 30, 40, 50]

numbers.append(60)
numbers.insert(1, 15)
numbers.remove(30)

print("Updated list:", numbers)
print("First value:", numbers[0])
print("Last value:", numbers[-1])
print("Total elements:", len(numbers))
print("Selected values:", numbers[1:4])


# Tuple - values cannot be changed after creation

coordinates = (10, 20, 30)

print("Coordinates:", coordinates)
print("First coordinate:", coordinates[0])


# Set - stores unique values

unique_numbers = {10, 20, 20, 30, 40}

unique_numbers.add(50)

print("Unique numbers:", unique_numbers)

set1 = {1, 2, 3}
set2 = {3, 4, 5}

print("Combined values:", set1.union(set2))
print("Common values:", set1.intersection(set2))
print("Different values:", set1.difference(set2))


# Dictionary - stores data in key-value pairs

student = {
    "name": "Rahul",
    "age": 21,
    "marks": 85
}

print("Student details:", student)
print("Student name:", student["name"])

# Adding and updating information
student["city"] = "Pune"
student["marks"] = 90

print("Updated details:", student)

for key, value in student.items():
    print(key, ":", value)


# 7. Functions

# A simple function
def greet():
    print("Welcome to Python!")

greet()


# Function that takes two values
def add(a, b):
    return a + b

print("Sum:", add(10, 20))


# Using default values
def introduce(name, age=20):
    print("Name:", name, "Age:", age)

introduce("Rahul")
introduce("Priya", 22)


# Passing arguments by name
def student_info(name, marks):
    print(name, marks)

student_info(marks=90, name="Amit")


# Function that accepts multiple values
def total_marks(*marks):
    return sum(marks)

print("Total marks:", total_marks(80, 85, 90))


# Accepting multiple keyword arguments
def employee(**details):
    print("Employee details:", details)

employee(name="Rahul", age=22, department="IT")


# Short function using lambda
square = lambda x: x * x

print("Square of 5:", square(5))


# 8. Working with files

# Creating a file and writing some text
with open("sample.txt", "w") as file:
    file.write("Learning Python\n")
    file.write("Practising Data Engineering")

print("\nFile created successfully.")


# Reading the saved content
with open("sample.txt", "r") as file:
    content = file.read()

print("File content:")
print(content)


# Adding more text without deleting existing content
with open("sample.txt", "a") as file:
    file.write("\nLearning SQL")


# Reading the file one line at a time
with open("sample.txt", "r") as file:
    for line in file:
        print(line.strip())


# 9. Exception handling

# Handling errors so the program does not stop unexpectedly
try:
    a = 10
    b = 0

    result = a / b
    print(result)

except ZeroDivisionError:
    print("Division by zero is not allowed.")

except Exception as error:
    print("Something went wrong:", error)

finally:
    print("Program finished.")


# Creating and handling our own error
try:
    age = 15

    if age < 18:
        raise ValueError("Age should be 18 or above.")

except ValueError as error:
    print(error)


# 10. Object-oriented programming (OOP)

# Creating a class and an object

class Student:

    def __init__(self, name, marks):
        self.name = name
        self.marks = marks

    def display(self):
        print("Name:", self.name)
        print("Marks:", self.marks)


student1 = Student("Rahul", 90)
student1.display()


# Inheritance - using properties of another class

class Person:

    def __init__(self, name):
        self.name = name

    def show_name(self):
        print("Name:", self.name)


class Employee(Person):

    def display_role(self):
        print("Role: Data Engineer")


emp = Employee("Amit")

emp.show_name()
emp.display_role()


# Encapsulation - keeping data inside a class

class BankAccount:

    def __init__(self, balance):
        self.__balance = balance

    def get_balance(self):
        return self.__balance


account = BankAccount(10000)

print("Account balance:", account.get_balance())


# Polymorphism - same method name, different behaviour

class Dog:

    def sound(self):
        print("Dog barks")


class Cat:

    def sound(self):
        print("Cat meows")


animals = [Dog(), Cat()]

for animal in animals:
    animal.sound()


# Abstraction - defining a common structure for classes

from abc import ABC, abstractmethod


class DataProcessor(ABC):

    @abstractmethod
    def process(self):
        pass


class CSVProcessor(DataProcessor):

    def process(self):
        print("Reading and processing CSV data")


processor = CSVProcessor()
processor.process()


# 11. Some more useful Python concepts

# List comprehension - creating a list in one line

numbers = [1, 2, 3, 4, 5]

squares = [x * x for x in numbers]

print("Squares:", squares)


# Getting only even numbers
even_numbers = [x for x in numbers if x % 2 == 0]

print("Even numbers:", even_numbers)


# MAP - applying an operation to every element

numbers = [1, 2, 3, 4]

result = list(map(lambda x: x * 2, numbers))

print("After using map:", result)


# FILTER - selecting values based on a condition

result = list(filter(lambda x: x > 2, numbers))

print("Values greater than 2:", result)


# REDUCE - combining all values into one result

from functools import reduce

total = reduce(lambda x, y: x + y, numbers)

print("Sum of all numbers:", total)


# ZIP - combining two lists

names = ["Rahul", "Priya", "Amit"]
marks = [85, 90, 75]

combined = list(zip(names, marks))

print("Names and marks:", combined)


# ENUMERATE - getting index along with values

for index, name in enumerate(names):
    print(index, name)


# GENERATORS - producing values one at a time

def generate_numbers():
    for i in range(1, 6):
        yield i


for number in generate_numbers():
    print("Generated value:", number)


# ITERATORS - accessing values one by one

values = [10, 20, 30]

iterator = iter(values)

print(next(iterator))
print(next(iterator))
print(next(iterator))


# MODULES - using built-in Python functionality

import math

print("Square root:", math.sqrt(25))
print("Factorial:", math.factorial(5))


# Dictionary comprehension

squares_dict = {x: x * x for x in range(1, 6)}

print("Square dictionary:", squares_dict)


# End of Week 2

print("\nWeek 2 practice completed!")
