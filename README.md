# Class-Final
Mac 250 Final

Student DB Management Expanded with parent portal and Finance section

Tools: MySQL, DB Browser and drawDb for SQLite



The updated HTML page and following instructions is not a part of my final submission

When saving the SQL date from within the HTML page it will save as a .sqlite file.

The seed.sql file attached to this project was written in MySQL and the INSERT Statements will not run within the HTML console.

To get the insert statement to run the INSERT statement will need to be changed to the following: INSERT OR IGNORE INTO

Some test SELECT queries to run if you want to see it work

SELECT
  Students.student_id,
  Students.first_name,
  Bill.bill_id,
  Bill.due_date
FROM students
JOIN Bill
ON 
  Students.student_id = Bill.student_id;




(This took way to long to figure out)

SELECT
  Students.student_id,
  Students.first_name,
  Final_bill.final_balance,
  Final_bill.student_paid,
  Student_Courses.attended_credits
From Students
JOIN Bill
    ON Students.student_id = Bill.student_id
JOIN Final_bill
    ON Bill.bill_id = Final_bill.bill_id
JOIN Student_Courses
    ON Students.student_id = Student_Courses.student_id
JOIN Student_Major
  ON Students.student_id = Student_Major.student_id
JOIN Major
    ON Student_Major.major_id = Major.major_id
WHERE Major.major_id = 1;


