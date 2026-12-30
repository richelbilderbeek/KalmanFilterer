<!-- markdownlint-disable MD013 --><!-- Tables cannot be split up over lines, hence will break 80 characters per line -->

# Requirements

These are the requirements of KalmanFilterer.
The status of a requirement is 'Done' or 'To do'.
Its proof links to the proof that it is done, or to where its progress can be followed.

## 1. Requirements

The requirements of these requirements.

| ID | Requirement | Status | Proof |
| ---- | ------------- | -------- | ------- |
| R1.1 | All requirements are kept in `docs/requirements.md`, in a table for each section | Done | [1](https://github.com/richelbilderbeek/KalmanFilterer/blob/main/docs/requirements.md) |
| R1.1.1 | A table of requirements has the columns 'ID' (such as `R1.1`), 'Requirement' (its text), 'Status' and 'Proof' | Done | [1](#1-requirements) |
| R1.1.2 | The status of a requirement is 'Done' or 'To do' | Done | [1](#1-requirements) |
| R1.1.3 | The 'Proof' column links to one or more pieces of proof that the requirement is done, such as a CI script, a screenshot or a GitHub issue that has been closed with success | Done | [1](#1-requirements) |
| R1.1.4 | The pieces of proof are numbered, e.g. '1, 2, 3' | Done | [1](#1-requirements) |
| R1.2 | Each requirement has a number, `Ra.b`, where `a` is its section and `b` its place in the section (and `Ra.b.c` for a part of a requirement) | Done | [1](#1-requirements) |
| R1.3 | The section headings are numbered successively, starting at 1, such as '1. Requirements' | Done | [1](#2-code-coverage) |

## 2. Code coverage

| ID | Requirement | Status | Proof |
| ---- | ------------- | -------- | ------- |
| R2.1 | KalmanFilterer has 100% code coverage | To do | [1](https://richelbilderbeek.github.io/tools/statuses/) |

## 3. Technical

| ID | Requirement | Status | Proof |
| ---- | ------------- | -------- | ------- |
| R3.1 | The code is in [a public repository](https://github.com/richelbilderbeek/KalmanFilterer) | Done | [1](https://github.com/richelbilderbeek/KalmanFilterer) |
| R3.2 | Written in C++ | Done | [1](https://github.com/richelbilderbeek/KalmanFilterer/blob/main/main.cpp) |
| R3.3 | KalmanFilterer is free software, with the GPL 3.0 license | Done | [1](https://github.com/richelbilderbeek/KalmanFilterer/blob/main/LICENSE) |

## 4. Continuous integration

| ID | Requirement | Status | Proof |
| ---- | ------------- | -------- | ------- |
| R4.1 | A CI script checks that KalmanFilterer builds | Done | [1](https://github.com/richelbilderbeek/KalmanFilterer/blob/main/.github/workflows/check_build.yaml), [2](https://github.com/richelbilderbeek/KalmanFilterer/actions/workflows/check_build.yaml) |
| R4.2 | A CI script checks the style of all Markdown files | Done | [1](https://github.com/richelbilderbeek/KalmanFilterer/blob/main/.github/workflows/check_markdown.yaml), [2](https://github.com/richelbilderbeek/KalmanFilterer/actions/workflows/check_markdown.yaml) |
| R4.3 | A CI script checks the spelling of all Markdown files | Done | [1](https://github.com/richelbilderbeek/KalmanFilterer/blob/main/.github/workflows/check_spelling.yaml), [2](https://github.com/richelbilderbeek/KalmanFilterer/actions/workflows/check_spelling.yaml) |
| R4.4 | The code coverage of KalmanFilterer is displayed as a badge in the root `README.md` file | Done | [1](https://github.com/richelbilderbeek/KalmanFilterer/blob/main/README.md) |

## 5. Website

| ID | Requirement | Status | Proof |
| ---- | ------------- | -------- | ------- |
| R5.1 | There is a Zensical website about KalmanFilterer, that is updated by a CI script | Done | [1](https://github.com/richelbilderbeek/KalmanFilterer/blob/main/.github/workflows/create_zensical_website.yaml), [2](https://github.com/richelbilderbeek/KalmanFilterer/actions/workflows/create_zensical_website.yaml) |
| R5.2 | The website has a page called 'Screenshots', with screenshots | Done | [1](screenshots.md) |
| R5.3 | The visitors of each page are counted with GoatCounter, without using cookies | Done | [1](https://github.com/richelbilderbeek/KalmanFilterer/blob/main/docs/javascripts/goatcounter.js) |

<!-- markdownlint-enable MD013 -->
