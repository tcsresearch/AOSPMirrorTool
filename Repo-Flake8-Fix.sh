#!/bin/env bash

function Repo_Flake8-Fix() {
	cd .repo/repo || return
	git update-index --really-refresh .flake8
	git reset --hard
	cd - || return
}

Repo_Flake8-Fix



