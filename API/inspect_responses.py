"""Inspect the saved API responses without making network requests."""

import json
from pathlib import Path


def main():
    api_directory = Path(__file__).resolve().parent
    profile = json.loads((api_directory / "github_profile.json").read_text(encoding="utf-8"))
    posts = json.loads((api_directory / "sample_posts.json").read_text(encoding="utf-8"))
    if profile.get("login", "").lower() != "hrj2008":
        raise ValueError("The saved GitHub response is not the HRJ2008 profile.")
    if not isinstance(posts, list) or any(
        not isinstance(post, dict) or not {"userId", "id", "title", "body"} <= post.keys()
        for post in posts
    ):
        raise ValueError("The saved JSONPlaceholder response must be an array of posts.")

    selected = {
        "name": profile["name"],
        "repos": profile["public_repos"],
        "followers": profile["followers"],
        "joined": profile["created_at"],
    }
    print(json.dumps(selected, indent=2))
    print(f"Sample posts: {len(posts)}")


if __name__ == "__main__":
    main()
