# Testing Playground — Project Testing Plan

Purpose
-------
This branch and folder are dedicated to learning and proving end-to-end testing practices for this Spring Boot GraphQL project. The repo will act as a playground to explore unit, slice, integration, and end-to-end testing (including Testcontainers, Flyway behavior, GraphQL testing, and CI automation). Treat this as a training/testing sandbox — production code changes are out of scope.

Quick start (verify environment)
-------------------------------
1. Ensure JDK 17 is installed and active (Project SDK + Gradle JVM set to JDK17).
   ```powershell
   java -version
   $Env:JAVA_HOME
   .\gradlew -v
   ```
2. Run tests locally:
   ```powershell
   .\gradlew --no-daemon clean test --info
   ```
3. Open test report: `build/reports/tests/test/index.html`

What this folder contains
------------------------
- `src/test/resources/application.properties` — test-specific config (H2 in-memory, Flyway disabled for tests)
- `TESTING.md` — this document (30-day plan + purpose)
- `docs/testing/README.md` — short guides and links (detailed doc)

Stop criteria
-------------
Stop iterations in this playground when all the following are met:
- Tests cover unit, slice, integration levels for core app areas.
- CI runs tests and coverage on PRs and passes consistently.
- Coverage target met (e.g. >= 70%) and no critical flaky tests.
- Documentation (`TESTING.md` and `docs/testing/`) kept up-to-date.

30-day high-level plan (outline)
-------------------------------
Week 0: Environment and repo setup (days 0-2)
Week 1: Unit testing fundamentals (JUnit5, AssertJ, Mockito, parameterized tests)
Week 2: Spring slice tests (DataJpaTest, WebMvcTest, SpringBootTest)
Week 3: Integration with GraphQL, Testcontainers, Flyway behavior
Week 4: Quality gates (JaCoCo, PIT), CI automation, flaky test handling

Deliverables (by day 30)
------------------------
- Example tests for each layer under `src/test/java`
- `docs/testing/` with small how-to guides
- CI workflow to run tests and publish reports
- Coverage reports under `build/reports/jacoco` (if enabled)

Useful commands
---------------
- Run all tests: `./gradlew clean test`
- Run a single test class: `./gradlew test --tests "com.example.YourTest"`
- Generate coverage (after enabling JaCoCo): `./gradlew jacocoTestReport`

Notes
-----
This is a learning branch. When content stabilizes, we can merge relevant changes (recipes, CI config) into the mainline project and archive this playground branch.
