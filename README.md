# Technical Assignment

## Overview
This repository contains 3 folders with solutions to each question asked in the technical assignment.

## Prerequisites
- Python 3.12+
- MySQL client (for Q2)
- bash + gawk (for Q3)

## Question 1: Web Scraping
### Setup
pip install requests beautifulsoup4 curl_cffi

### Running
python3 question1/scraper.py

### Example Output
Enter search term: wireless headphones
1. Ant Esports Stealth 10 RGB Black Wireless Gaming Headset — ₹2,600
2. Logitech Zone Vibe 100 Graphite Wireless Headset — ₹8,325
3. Razer Barracuda X (2022) Wireless Gaming Headset (Black) — ₹11,850
4. Razer Barracuda X (2022) Wireless Gaming Headset (Mercury) — ₹11,850
5. Razer Barracuda X Chroma RGB Wireless Gaming Headset — ₹14,700
6. Razer Barracuda X Chroma RGB Wireless White Gaming Headset — ₹14,700
7. Razer Barracuda Wireless Gaming Headset (Black) — ₹15,400
8. Razer Barracuda Wireless Quartz Gaming Headset — ₹15,450
9. Logitech G733 Lightspeed RGB Gaming Headset — ₹15,750
10. Razer BlackShark V2 HyperSpeed Wireless Gaming Headset (White) —₹15,800
11. Razer Barracuda X Chroma RGB Phantom Green Wireless Gaming Headset — ₹16,750
12. Razer BlackShark V2 Pro 2023 Edition Wireless Gaming Headset (Black) — ₹22,500
13. Razer BlackShark V2 Pro White 2023 Edition Wireless Gaming Headset — ₹22,500
14. Razer Barracuda Pro Wireless Gaming Headset (Black) — ₹28,250

## Question 2: SQL Queries
For running sql queries you can copy paste them in sql console by selecting that database.
I used Datagrip for connecting to public database.

## Question 3: Shell Script

### Running
cd question3

chmod +x companies.sh (for one time only)

./companies.sh "DATASET_URL"

### Example Output
1994 Crown Castle "Houston

1980 CSX Corporation "Jacksonville

1919 Cummins "Columbus

1996 CVS Health "Woonsocket

1969 Danaher Corporation "Washington

1938 Darden Restaurants "Orlando

#Assumptions/Limitations
1. For quesiton 1 site uses Cloudflare/bot protection, so plain requests gets blocked — you switched to curl_cffi with impersonate="chrome" to work around it. Also the site contains pagination but not included pagination logic for solution for now.
2. For question 2 - Assumed species LIKE 'Acacia%' / 'Triticum%' correctly captures "Acacia" and "wheat" types.
3. For question 3 - Assumes the CSV always has exactly the columns in this header order and csv fields have "," inside quotes.