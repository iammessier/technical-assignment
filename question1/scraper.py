import urllib.parse
from curl_cffi import requests as cffi_requests
from bs4 import BeautifulSoup

search_term = input("Enter search term: ")
encoded_term = urllib.parse.quote(search_term) # handles spaces to %20
url = f"https://mdcomputers.in/?route=product/search&search={encoded_term}"
headers = {
    "User-Agent": "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36",
    "Accept": "*/*",
    "Accept-Language": "en-US,en;q=0.7",
}



response = cffi_requests.get(url, headers=headers ,impersonate="chrome", timeout=10)
response.raise_for_status()


soup = BeautifulSoup(response.text, "html.parser")
products = soup.find_all("div", class_="product-wrapper")

if not products:
    print(f'No products found for {search_term}')

count = 1
for product in products:

   name_tag = product.find("h3", class_="product-entities-title")  # placeholder
   name = name_tag.find("a").get_text(strip=True) if name_tag else "NA"
   price_container = product.find("span", class_="price")
   if price_container:
       ins_price = price_container.find("span", class_="ins")
       if ins_price:
           selling_price = ins_price.get_text(strip=True)
       else:
           # no discount — price_container itself might hold a plain amount
           selling_price = price_container.get_text(strip=True)
   else:
       selling_price = "N/A"
   print(f"{count}. {name} — {selling_price}")
   count = count + 1