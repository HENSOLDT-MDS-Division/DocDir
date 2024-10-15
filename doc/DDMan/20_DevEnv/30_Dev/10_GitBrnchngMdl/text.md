# Git Branching Model

To have configuration management under control the best-practices workflow highly recommends the following git branching model:

Each repository should have a configured (stable) branch, e.g. called `master`, that should always be buildable and stable (pass automated tests).

Branches called `data/*` are reserved for data inputs, such as DOORS, JIRA and External Objects (images, csv, pdf, ...).
These branches are orphan commits used for data storage and are kept in this repository just for convenience.

Changes to the `master` branch have to be done by creating a pull request.
Therefor create a new branch, make your changes to the data stored in the DocDir repository, commit your changes, push it and create a pull request to the `master` branch.

Each pull request will be automatically built by a continuous integration service called hydra, see [][CntnsInt].

[CntnsInt]: dd:urn:uuid:81d62f1b-6195-4f2e-b0e0-4693f337c22e
