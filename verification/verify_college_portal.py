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

            # Take login screenshot
            page.screenshot(path="verification/login_page.png")
            print("Login screenshot taken")

            print("Interacting using keyboard navigation...")

            # Click near top-center (Title "Welcome Back") to focus the webview
            page.mouse.click(640, 224)
            page.wait_for_timeout(1000)

            # Tab to Email field
            # We might need multiple tabs if focus starts at top.
            # But usually first tab goes to first focusable element.
            page.keyboard.press("Tab")
            page.wait_for_timeout(500)
            page.keyboard.type("student@college.edu")
            print("Typed email")

            # Tab to Password
            page.keyboard.press("Tab")
            page.wait_for_timeout(500)
            page.keyboard.type("password123")
            print("Typed password")

            # Press Enter to submit (or Tab to button and Enter)
            page.keyboard.press("Enter")
            print("Pressed Enter")

            # Wait for navigation
            page.wait_for_timeout(10000)

            # Take dashboard screenshot
            page.screenshot(path="verification/dashboard_page.png")
            print("Dashboard screenshot taken")

        except Exception as e:
            print(f"Error: {e}")
            page.screenshot(path="verification/error.png")
        finally:
            browser.close()

if __name__ == "__main__":
    run()
