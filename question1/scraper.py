import re
import requests
from bs4 import BeautifulSoup


BASE_URL = "https://mdcomputers.in/"


def search_products(search_term):
    """Search MDComputers and extract product names and selling prices."""

    parameters = {
        "route": "product/search",
        "search": search_term
    }

    headers = {
        "User-Agent": (
            "Mozilla/5.0 (Windows NT 10.0; Win64; x64) "
            "AppleWebKit/537.36 (KHTML, like Gecko) "
            "Chrome/151.0.0.0 Safari/537.36"
        ),
        "Accept": (
            "text/html,application/xhtml+xml,application/xml;"
            "q=0.9,image/avif,image/webp,*/*;q=0.8"
        ),
        "Accept-Language": "en-US,en;q=0.9",
        "Referer": BASE_URL
    }

    try:
        response = requests.get(
            BASE_URL,
            params=parameters,
            headers=headers,
            timeout=15
        )

        response.raise_for_status()

    except requests.exceptions.HTTPError as error:
        print(f"HTTP error: {error}")
        return []

    except requests.exceptions.RequestException as error:
        print(f"Error retrieving the website: {error}")
        return []

    # Parsing procedure
    soup = BeautifulSoup(response.text, "html.parser")

    products = []

    # It holds search results and product links
    # inside heading elements.
    product_links = soup.select(
        'h2 a[href*="/product/"], '
        'h3 a[href*="/product/"], '
        'h4 a[href*="/product/"]'
    )

    for product_link in product_links:

        product_name = product_link.get_text(" ", strip=True)

        if not product_name:
            continue

        # Price evaluation and final price cut.
        current_element = product_link

        price_text = ""

        for _ in range(6):
            current_element = current_element.parent

            if current_element is None:
                break

            text = current_element.get_text(" ", strip=True)

            prices = re.findall(r"₹\s*[\d,]+", text)

            if prices:
                # The last price is the selling/offer price.
                price_text = prices[-1]
                break

        if price_text:
            products.append({
                "name": product_name,
                "price": price_text
            })

    return products


def main():
    """Get a search term and display matching products."""

    search_term = input("Enter search term: ").strip()

    if not search_term:
        print("Please enter a search term.")
        return

    products = search_products(search_term)

    if not products:
        print(f"No products found for '{search_term}'.")
        return

    print(f"\nProducts found for '{search_term}':")
    print("=" * 70)

    for number, product in enumerate(products, start=1):
        print(f"{number}. {product['name']}")
        print(f"   Selling Price: {product['price']}")
        print("-" * 70)

if __name__ == "__main__":
    main()
