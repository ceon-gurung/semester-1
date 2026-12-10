import sqlite3

sql = sqlite3.connect("week1.11/session2/0_class_examples/leeds_eats.db")

query = input("")
while query.lower() != "exit":
    sql.execute("PRAGMA foreign_keys = ON;")
    try:
        out = sql.execute(query).fetchall()
        for (name) in out:
                print(name)
    except:
        print("error")

    query = input("")

sql.close()