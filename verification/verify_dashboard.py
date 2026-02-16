from playwright.sync_api import sync_playwright

def run():
    with sync_playwright() as p:
        browser = p.chromium.launch(headless=True)
        context = browser.new_context(viewport={'width': 1280, 'height': 720})
        page = context.new_page()

        try:
            print("Navigating to app...")
            page.goto("http://localhost:8080")

            # Wait for Flutter to load
            page.wait_for_timeout(10000)

            # Take dashboard screenshot
            page.screenshot(path="verification/dashboard_view.png")
            print("Dashboard screenshot taken")

        except Exception as e:
            print(f"Error: {e}")
            page.screenshot(path="verification/error_dashboard.png")
        finally:
            browser.close()

if __name__ == "__main__":
    run()
