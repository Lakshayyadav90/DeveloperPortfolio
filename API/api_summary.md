# REST API Interaction & JSON Parsing Summary

## 1. What is a REST API?
A REST (Representational State Transfer) API is a standardized architectural interface that allows different software applications to communicate over the internet using standard HTTP methods like `GET`, `POST`, `PUT`, and `DELETE`. When a client sends a request to a specific URL endpoint, the server processes it and returns structured data—most commonly in JSON format.

## 2. HTTP Status Codes Observed
* **200 OK:** Indicates that the HTTP request succeeded and the server returned the requested JSON payload without any errors (observed when querying valid GitHub user and JSONPlaceholder endpoints).
* **404 Not Found:** Indicates that the server could not find the requested resource at the given URL endpoint (for example, querying a non-existent GitHub username or mistyped route).

## 3. Breakdown of the `jq` Filter Used
Command executed:
```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
cat << 'EOF' > Portfolio/learning_roadmap.md
# B.Tech CSE (AI & ML) — Personalised Learning Roadmap

## Semester 1 (Current Foundation)
* **Core Skills Learned:** Linux command-line navigation, file permissions, Bash shell scripting, version control with Git & GitHub, REST API interaction (`curl` & `jq`), Python fundamentals, and Markdown documentation.
* **Tools Mastered:** Ubuntu Terminal, Git, GitHub, VS Code, `jq`, and GitHub Pages.
* **Key Milestone:** Building and deploying the end-to-end **DeveloperPortfolio** Capstone repository demonstrating practical developer workflows.

## Semester 2 (Core Computer Science & Web Basics)
* **Data Structures & Algorithms (DSA):** Arrays, linked lists, stacks, queues, trees, and sorting/searching algorithms in C++ and Python.
* **Databases:** Relational database design, normalization, and writing SQL queries (MySQL / PostgreSQL).
* **Web Development Basics:** Semantic HTML5, modern CSS3 (Flexbox/Grid), and interactive JavaScript DOM manipulation.

## Semester 3 Onwards (Specialisation Track: Artificial Intelligence & Machine Learning)
* **Semester 3–4 (Data & Classical ML):** NumPy, Pandas, Matplotlib, probability & linear algebra for ML, and supervised/unsupervised models using Scikit-Learn.
* **Semester 5–6 (Deep Learning & MLOps):** Neural networks with PyTorch/TensorFlow, Computer Vision, NLP, and deploying ML models as REST APIs using FastAPI and Docker.
* **Semester 7–8 (Capstone & Industry Readiness):** End-to-end AI research/product capstone, open-source contributions, and technical internships.

## Target Certification (Before End of Semester 2)
* **Linux Foundation Certified IT Associate (LFCA)** or **CS50's Introduction to Computer Science (Harvard/edX)** — aimed at solidifying systems architecture, C/Python programming, and SQL fundamentals before entering Semester 3.
