# Git

Git is a decentralized version control system developed by Linus Torvalds.
It provides multiple features, making it suitable for local as well as distributed development of (software) projects.

Amongst these are:

- Branching and merging,
- Decentralized and centralized check-in (commit),
- Version tagging,
- Generation of difference descriptions (diff).

It can be used for traceable versioning of developed applications, as well as their associated documentation and tools.

All data are kept in one main repository that is placed under the version control system Git.

Dependencies to other Git repositories are managed by a configuration file within this main repository.
Dependencies to other items that are not managed by Git are uniquely referenced by its source URL and its hash value and will be archived.

Git ensures configuration identification and control because it uses a content addressed store.
Each data item is addressed by its checksum.

For calculating the checksum of each data item, Git uses a SHA-1 hash function, typically rendered as a hexadecimal number, 40 digits long.

Using the `git commit` command a particular version of all configuration items of the main repository will be stored permanently in Git.
This action can be uniquely identified by the hash value calculated by the content of the commit.
A revision parameter `<rev>` names a commit object and allows referring to a single commit.
Besides the full, 40-character SHA-1 hash value, the commit can also be referred by the short SHA-1 hash value, typically a sub-string of the first seven characters of the full SHA-1 hash value but at least as many characters to ensure no collisions.

Additionally, to a commit, Git can count the number of preceding commits (including itself) known as `<rev count>`.

```
git rev-list --count HEAD
```

This can be used to give the user an information about the order of the commit.
Comparing two commits and its revision counts can show which commit happened before the other one.

Baselines can be implemented as Git branches, Git holds the status of all baselines.
Git shows which baselines are created, displays the tree of branches, which shows the relationship between the baselines and shows all changes made to the baselines as a result of problem reports.

DocDir uses all these features for document creation and management.

To become familiar with Git the following tutorial is suitable: [https://learngitbranching.js.org/?locale=de_DE](https://learngitbranching.js.org/?locale=de_DE).

The DocDir Manual assumes the user to be familiar with Git.
