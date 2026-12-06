
import requests
import json
import os

# Create API folder if it does not exist
os.makedirs("API", exist_ok=True)

# Fetch GitHub profile data
profile_url = "https://api.github.com/users/Kunal-yadav7"

try:
    response = requests.get(profile_url, timeout=15)
    response.raise_for_status()

    profile_data = response.json()

    with open("API/github_profile.json", "w") as file:
        json.dump(profile_data, file, indent=4)

    print("GitHub profile data saved successfully!")

    # Fetch sample posts
    posts_url = "https://jsonplaceholder.typicode.com/posts"

    posts_response = requests.get(posts_url, timeout=15)
    posts_response.raise_for_status()

    posts_data = posts_response.json()

    with open("API/sample_posts.json", "w") as file:
        json.dump(posts_data[:10], file, indent=4)

    print("Sample posts saved successfully!")

except requests.exceptions.RequestException as error:
    print("API Error:", error)
