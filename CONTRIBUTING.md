# Contributing to Romantic Love & Sleep

We welcome contributions from all team members and collaborators.

## Workflow for Team Members

1. **Accept the Collaborator Invite** on GitHub (`Settings → Collaborators`).
2. **Clone the repository** and create a feature branch for your section:
   ```bash
   git clone git@github.com:AM-mirzanejad/Romantic_Love.git
   cd Romantic_Love
   git checkout -b feature/your-name-section
   ```
3. **Make your changes** inside your designated notebook (`notebooks/`), report (`reports/`), or presentation slide (`presentation/`).
4. **Keep the pipeline leak-free:**
   - Never fit scalers, imputers, `GridSearchCV`, or threshold calibrators (`Youden`) on test data.
   - Keep `requirements.txt` updated if you add a new package.
5. **Commit and open a Pull Request** to `main`:
   ```bash
   git add .
   git commit -m "feat(memberX): brief description of your update"
   git push -u origin feature/your-name-section
   ```
