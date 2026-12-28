# Publish on GitHub

1. Sign in to GitHub and open https://github.com/new.
2. Repository name: `Enterprise-Active-Directory-Security-Lab`.
3. Description: Enterprise AD lab design, IAM automation, access-control testing and security hardening exercises.
4. Select Public if you want recruiters to view it. Create an empty repo; the package contains the README and .gitignore.
5. Extract the ZIP. Use Add file > Upload files and select the extracted repository contents (not the ZIP). Preserve directory structure; GitHub's browser upload can vary. Alternatively use Git commands from inside the extracted repository folder:

```bash
git init
git add .
git commit -m "Add enterprise AD lab design and automation toolkit"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/Enterprise-Active-Directory-Security-Lab.git
git push -u origin main
```

Replace YOUR-USERNAME with your actual username. Authenticate using GitHub's supported method; never put tokens into repository files or URLs. If Git requires identity configuration, use your GitHub profile name and preferred commit email (a GitHub no-reply email is an option).

6. Open the repository page, verify the README renders and all folders are visible. Add topics: active-directory, windows-server, cybersecurity, powershell, iam, homelab, security-auditing.
7. Copy the actual repository URL to your CV. Retain the validation-pending status until you have genuine results.
