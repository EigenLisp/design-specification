# Contributions

## 1. License

Every source-code repository of the project is distributed under the MIT License. Copyright notices name the group "The EigenLisp Contributors"; each contributor retains copyright in their own work. There is no copyright assignment and no contributor license agreement (see [Decisions](../plan/02-decisions.md), 2.3).

## 2. Developer Certificate of Origin

1. Every commit carries a `Signed-off-by:` trailer, by which its author certifies the Developer Certificate of Origin, version 1.1 (https://developercertificate.org/).
2. The name and address in the sign-off are identical to those of the commit's author. A continuous-integration check verifies the format of the trailer and this identity.
3. The certificate is the only requirement placed on contributors.

## 3. Identity

1. A sign-off uses the contributor's legal name. A pseudonym may be added in double quotation marks, before the legal name or between any two parts of it.
2. The continuous-integration check cannot verify that a name is a legal name; the maintainers verify it during review.

## 4. Commits

1. Commits prepared by Claude are authored and signed off by the person who directs the work, and credit Claude with the trailer `Co-authored-by: Claude <noreply@anthropic.com>`.
2. A commit whose author name begins with a quotation mark is written as a commit object directly (for example with `git hash-object -t commit -w`), since the commands of Git that record an identity remove a leading quotation mark. Commands that rewrite commits (`git commit --amend`, `git cherry-pick`, `git rebase`) are not used on such commits.

## 5. Pull Requests and Merges

1. A repository has at most one open pull request at a time.
2. Pull requests are not rebased.
3. A pull request is merged only on the instruction of the lead, or, after the maintainer body is formed, on its decision.
4. Pull requests are not merged with GitHub's merge function, which removes a leading quotation mark from the author's name. The merge commit is written as a commit object directly, with the sign-off of its author, and pushed to the default branch; GitHub then records the pull request as merged.

## 6. Content of the Repositories

1. Design, specification, planning and build documents are kept in `EigenLisp/design-specification`. The repositories of the software modules contain source code, its API documentation, the license, continuous integration and a minimal README.
2. The repositories contain only material that can be demonstrated or specified. Personal reflections and recollections are excluded.
3. Documentation follows the register of the ANSI Common Lisp standard.
