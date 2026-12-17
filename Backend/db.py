
import os
import mysql.connector

connection = mysql.connector.connect(
    host="localhost",
    port=3306,
    user="root",
    password=os.getenv("MYSQL_PASSWORD"),
    database="warranty_intelligence"
)

cursor = connection.cursor()

users = [
    ("Aarav Sharma", "aarav.sharma@example.com", None),
    ("Priya Verma", "priya.verma@example.com", None),
    ("Rohan Mehta", "rohan.mehta@example.com", None),
    ("Ananya Singh", "ananya.singh@example.com", None),
    ("Kabir Gupta", "kabir.gupta@example.com", None),
    ("Ishita Kapoor", "ishita.kapoor@example.com", None),
    ("Aditya Malhotra", "aditya.malhotra@example.com", None),
    ("Sneha Agarwal", "sneha.agarwal@example.com", None),
    ("Arjun Nair", "arjun.nair@example.com", None),
    ("Meera Joshi", "meera.joshi@example.com", None)
]

try:
    query = """
    INSERT INTO users (name, email, password_hash)
    VALUES (%s, %s, %s)
    """

    cursor.executemany(query, users)
    connection.commit()

    print(cursor.rowcount, "customers inserted!")

except mysql.connector.Error as e:
    connection.rollback()
    print("Database error:", e)

finally:
    cursor.close()
    connection.close()


# data is needed to be inserted uniquely hence whenver run insert query here check first if email is already inserted or not
