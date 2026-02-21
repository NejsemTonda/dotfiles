#!/usr/bin/python
import os
from datetime import datetime, timedelta

DOW = [
    "po",
    "út",
    "st",
    "čt",
    "pá",
    "so",
    "ne",
]

YEAR = 365
user = os.environ["USER"]
calendar_file = f'/home/{user}/calendar.txt'

if os.path.isfile(calendar_file):
    quit()

today = datetime.now()
with open(calendar_file, 'w') as file:
    for day_delta in range(YEAR):
        date = today + timedelta(days=day_delta)
        file.write(f"{DOW[date.weekday()]} {date.day:02}.{date.month:02} > []\n")


    

