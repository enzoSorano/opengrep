# Explore Homebrew on Linux.
#
# Usage:
#
#  $ docker build -t brew -f linuxbrew.Dockerfile .
#  $ docker run -it brew
#
# Homebrew is a git-based package manager widely used on MacOS.
# This dockerfile is meant for those of us who are on call and need to figure
# certain things about the Semgrep release for Homebrew.
#
# This file is excluded from hadolint checks due to too many irrelevant
# findings.

# Basic setup for brew
FROM debian:trixie-20260803@sha256:34cd9e9fd437c0a095ec39cb2e73422c9f30821b0d0848ed74fd0d43bae4d958
RUN apt-get -y update
RUN apt-get -y install curl git procps build-essential
RUN curl -O https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh
RUN bash install.sh
RUN echo 'eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"' >> ~/.bashrc

# Example
RUN eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)" \
 && brew install tree-sitter
