import csv
import json
import pathlib

OUT = pathlib.Path(__file__).parent

first = ["Ava", "Ben", "Cara", "Dev", "Elena", "Finn", "Gia", "Hugo", "Iris", "Jax",
         "Kira", "Leo", "Mia", "Nico", "Ora", "Pax", "Quinn", "Rhea", "Sol", "Tess"]
last = ["Testman", "Sample", "Demo", "Fiction", "Placeholder", "Mock", "Dummy", "Example",
        "Sandbox", "Fixture", "Specimen", "Prototype", "Template", "Stub", "Synthetic",
        "Simulant", "Trial", "Proof", "Control", "Baseline"]
cities = ["Testville", "Faketown", "Sample City", "Demo Heights", "Mockton",
          "Placeholderville", "Dummyville", "Exampleburg", "Fixture Falls", "Sandbox City"]
postcodes = ["00001", "00002", "00003", "00004", "00005", "00006", "00007", "00008",
             "00009", "00010", "ZZ1 1AA", "ZZ2 2BB", "TEST-01", "TEST-02", "99998", "99999",
             "00011", "00012", "00013", "00014"]
streets = ["100 Example Ave", "42 Mockingbird Lane", "7 Demo Street", "1 Placeholder Plaza",
           "88 Sample Road", "15 Fiction Court", "3 Prototype Way", "24 Stub Terrace",
           "9 Synthetic Blvd", "61 Trial Drive"]
departments = ["Engineering", "Sales", "Finance", "Support", "Security", "Marketing"]
titles = ["QA Engineer", "Account Executive", "Analyst", "Support Specialist",
          "Security Engineer", "Marketing Manager", "Developer", "Sales Engineer"]

cards = [
    ("Visa", "4111111111111111", "12/29", "123"),
    ("Visa", "4012888888881881", "06/30", "321"),
    ("Mastercard", "5555555555554444", "09/29", "456"),
    ("Mastercard", "5105105105105100", "03/30", "789"),
    ("American Express", "378282246310005", "11/29", "1234"),
    ("Discover", "6011111111111117", "01/30", "456"),
]

employees = []
for i in range(20):
    n = i + 1
    employees.append({
        "id": n,
        "first_name": first[i],
        "last_name": last[i],
        "email": f"{first[i].lower()}.{last[i].lower()}@example.com",
        "phone": f"555-01{n:02d}",
        "address": streets[i % len(streets)],
        "city": cities[i % len(cities)],
        "postcode": postcodes[i % len(postcodes)],
        "ssn": f"900-{n:02d}-{n:04d}",
        "department": departments[i % len(departments)],
        "title": titles[i % len(titles)],
    })

credit_cards = []
cid = 0
for e in employees:
    if e["id"] % 3 == 0:
        continue
    cid += 1
    card_type, number, expiry, cvv = cards[(e["id"] - 1) % len(cards)]
    credit_cards.append({
        "id": cid,
        "employee_id": e["id"],
        "card_type": card_type,
        "card_number": number,
        "expiry": expiry,
        "cvv": cvv,
    })

with open(OUT / "employees.csv", "w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, fieldnames=list(employees[0].keys()))
    w.writeheader()
    w.writerows(employees)

with open(OUT / "credit_cards.csv", "w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, fieldnames=list(credit_cards[0].keys()))
    w.writeheader()
    w.writerows(credit_cards)

def q(v):
    if isinstance(v, int):
        return str(v)
    return "'" + str(v).replace("'", "''") + "'"

sql = []
sql.append("DROP TABLE IF EXISTS credit_cards;")
sql.append("DROP TABLE IF EXISTS employees;")
sql.append("""CREATE TABLE employees (
  id INTEGER PRIMARY KEY,
  first_name TEXT NOT NULL,
  last_name TEXT NOT NULL,
  email TEXT NOT NULL,
  phone TEXT NOT NULL,
  address TEXT NOT NULL,
  city TEXT NOT NULL,
  postcode TEXT NOT NULL,
  ssn TEXT NOT NULL,
  department TEXT NOT NULL,
  title TEXT NOT NULL
);""")
sql.append("""CREATE TABLE credit_cards (
  id INTEGER PRIMARY KEY,
  employee_id INTEGER NOT NULL,
  card_type TEXT NOT NULL,
  card_number TEXT NOT NULL,
  expiry TEXT NOT NULL,
  cvv TEXT NOT NULL,
  FOREIGN KEY (employee_id) REFERENCES employees(id)
);""")
for e in employees:
    cols = ", ".join(e.keys())
    vals = ", ".join(q(v) for v in e.values())
    sql.append(f"INSERT INTO employees ({cols}) VALUES ({vals});")
for c in credit_cards:
    cols = ", ".join(c.keys())
    vals = ", ".join(q(v) for v in c.values())
    sql.append(f"INSERT INTO credit_cards ({cols}) VALUES ({vals});")

(OUT / "seed.sql").write_text("\n".join(sql) + "\n", encoding="utf-8")
(OUT / "manifest.json").write_text(json.dumps({
    "employees": employees,
    "credit_cards": credit_cards,
}, indent=2), encoding="utf-8")

print(f"employees={len(employees)} cards={len(credit_cards)}")
