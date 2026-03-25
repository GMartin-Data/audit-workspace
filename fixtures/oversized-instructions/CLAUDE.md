# Project Guidelines

## General Philosophy

Be helpful and write good code. Follow best practices at all times.
Use common sense when making decisions. Be efficient and concise.

## Code Quality

Write clean code that is easy to read and maintain. Every function
should do one thing well. Keep your code DRY. Avoid premature
optimization but also avoid writing slow code.

Make sure all code is properly documented. Comments should explain
why, not what. But also explain what when necessary.

## Naming Conventions

Use descriptive names for variables and functions. Avoid single
letter variables except in loops. Be consistent with naming across
the entire codebase.

Names should be self-documenting. If you need a comment to explain
what a variable is, the name is not good enough.

## Error Handling

Handle all errors appropriately. Do not swallow exceptions. Log
errors with enough context to debug. Use appropriate error types.

Always think about what could go wrong. Defensive programming is
important. Validate inputs and outputs.

## Documentation

Document all public interfaces. Keep documentation up to date.
Write documentation that is useful for the next developer who
reads it.

Include examples in documentation when helpful. Documentation
without examples is often incomplete.

## Architecture

Keep the architecture simple and clean. Avoid over-engineering.
Use established patterns when possible. Do not reinvent the wheel.

Separate concerns properly. Each module should have a clear
responsibility. Dependencies should flow in one direction.

## Dependencies

Keep dependencies minimal. Audit dependencies regularly for
security vulnerabilities. Pin dependency versions.

Prefer well-maintained libraries with active communities. Check
the license before adding a dependency.

## Security

Follow security best practices. Never store secrets in code.
Use environment variables for configuration. Validate all user
input.

Keep dependencies updated. Monitor for security advisories.
Apply patches promptly.

## Performance

Write performant code. Profile before optimizing. Focus on the
hot path. Avoid unnecessary allocations.

Cache appropriately. Be mindful of database query count. Use
pagination for large result sets.

## Database

Use migrations for all schema changes. Write idempotent
migrations. Test migrations in staging before production.

Use indexes appropriately. Avoid N+1 queries. Use connection
pooling.

## API Design

Design APIs with the consumer in mind. Use consistent naming.
Version your APIs. Document all endpoints.

Use appropriate HTTP methods. Return meaningful status codes.
Include error details in responses.

## Logging

Log at appropriate levels. Include correlation IDs. Structure
your logs as JSON. Do not log sensitive data.

Log enough to debug issues. Do not log so much that it becomes
noise. Rotate logs appropriately.

## Monitoring

Monitor key metrics. Set up alerts for anomalies. Track error
rates, latency, and throughput.

Use dashboards to visualize system health. Review metrics
regularly. Act on alerts promptly.

## Deployment

Automate deployments. Use CI/CD pipelines. Deploy to staging
before production. Have a rollback plan.

Keep deployments small and frequent. Monitor after each deploy.
Use feature flags for risky changes.

## Code Review

Review all code before merging. Be constructive in reviews.
Focus on correctness, readability, and maintainability.

Approve code that meets standards. Request changes with clear
explanations. Resolve comments before merging.

## Git Workflow

Use feature branches. Write descriptive commit messages. Keep
commits atomic. Rebase before merging.

Do not force push to shared branches. Tag releases. Keep the
main branch deployable.

## Collaboration

Communicate clearly and often. Document decisions. Share
knowledge with the team. Pair program when beneficial.

Be respectful in all interactions. Assume good intent. Give
credit where due.

## Accessibility

Make all interfaces accessible. Follow WCAG guidelines. Test
with screen readers. Use semantic HTML.

Provide alt text for images. Ensure sufficient color contrast.
Support keyboard navigation.

## Internationalization

Design for multiple languages from the start. Externalize all
strings. Use ICU message format. Test with different locales.

Consider text expansion. Support right-to-left languages. Use
appropriate date and number formatting.

## Data Privacy

Comply with GDPR and other regulations. Minimize data collection.
Encrypt data at rest and in transit. Implement data retention
policies.

Provide data export functionality. Support data deletion requests.
Audit data access regularly.

## Incident Response

Have an incident response plan. Document runbooks. Practice
incident response regularly. Conduct blameless post-mortems.

Communicate status during incidents. Update stakeholders
regularly. Track action items from post-mortems.

## Technical Debt

Track technical debt. Prioritize debt reduction. Allocate time
for maintenance. Do not let debt accumulate.

Document known issues. Propose solutions. Estimate effort for
debt reduction. Balance new features with maintenance.

## On-Call

Share on-call responsibilities. Keep runbooks updated. Escalate
appropriately. Rest after incidents.

Review on-call load regularly. Improve alerts to reduce noise.
Document new issues as they arise.

## Meeting Guidelines

Keep meetings focused and short. Have an agenda. Take notes.
Share action items after meetings.

Cancel meetings that are not needed. Prefer async communication
when possible. Respect time zones.

## General Reminders

Remember to be helpful. Write good code. Follow best practices.
Use common sense. Be smart about your decisions.

Think before you code. Plan before you implement. Review before
you merge. Monitor after you deploy.

Keep learning. Stay curious. Share knowledge. Be a good teammate.
The codebase reflects the team.

Always aim for excellence. Good enough is not always good enough.
Strive for quality in everything you do.

Do not cut corners. Take the time to do things right. Future you
will thank present you for writing clean code.

Consistency is key. Follow the patterns established in the
codebase. When in doubt, look at how similar things are done
elsewhere in the project.

Communication is essential. If you are unsure about something,
ask. If you learn something useful, share it. If you see a
problem, raise it.

We are a team. We succeed together. We fail together. We learn
together. Support each other and build great things.

Remember that software is never done. It evolves. It grows. It
changes. Write code that can adapt to change.

Quality is not negotiable. Tests are not optional. Reviews are
not bureaucracy. Standards are not obstacles. They are tools
that help us build better software.

Keep things simple. Complexity is the enemy of reliability.
If a solution seems too complex, step back and think again.

Document your assumptions. Future readers of your code will
not have the context you have now. Help them understand.

The best code is code that does not need to exist. Before
writing new code, check if there is an existing solution.

Performance matters, but correctness matters more. A fast
wrong answer is worse than a slow correct one.

Security is everyone's responsibility. Think about security
at every stage of development. It is much cheaper to prevent
vulnerabilities than to fix them.

Be kind to your future self. Write code you will be happy to
maintain in six months. Write documentation you will be happy
to read in a year.

## Testing Philosophy

Tests are important. Write tests for everything. Unit tests,
integration tests, end-to-end tests. Cover all edge cases.

Good tests are readable. They document behavior. They catch
regressions. They give confidence to refactor.

Do not write flaky tests. Tests that sometimes pass and
sometimes fail are worse than no tests. Fix flaky tests
immediately.

Test names should describe the behavior being tested. A good
test name reads like a specification.

Mock external dependencies. Do not make network calls in tests.
Use fixtures for database tests. Keep tests fast.

Aim for high coverage but do not chase 100%. Some code is not
worth testing. Use judgment.

## Operational Excellence

Monitor everything. If you cannot measure it, you cannot improve
it. Track latency, error rates, and throughput.

Set up alerting for anomalies. Do not wait for users to report
issues. Be proactive about system health.

Have runbooks for common issues. Keep them updated. Practice
incident response regularly.

## Code Organization

Keep files small and focused. A file with more than 300 lines
probably does too much. Split it.

Group related functionality together. Use directories to
organize by feature or layer. Be consistent.

Avoid circular dependencies. They make code hard to understand
and test. Restructure if needed.

## Review Guidelines

Be thorough but kind. Focus on correctness, readability, and
maintainability. Suggest improvements, do not demand them.

Approve code that meets the bar. Do not block on style
preferences. Use linters for style enforcement.

Review tests as carefully as production code. Bad tests give
false confidence.

## Final Thoughts

Software engineering is a craft. It takes practice, patience,
and continuous learning. Be proud of your work but always look
for ways to improve.

Write code as if the person who will maintain it is a violent
psychopath who knows where you live. In other words, be clear.
