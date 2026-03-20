#!/bin/bash
if [ "$1" == "--help" ]; then
  echo "--help to display options"
  echo "--push-all or -pa it push all the files to git"
  echo "--push-specific pr -ps push only some files to git"
  exit 0
fi
if [[ ! -d ".git" ]]; then
  git init
fi
if [[ "$1" == "--push-all" || "$1" == "-pa" ]]; then
  git add .
  echo "enter the commit message:"
  read commit_msg
  git commit -m "$commit_msg"
  git branch -M main
fi
if [[ -z "$(git remote -v)" ]]; then
    echo "enter the remote origin"
    read remote_origin
    git remote add origin "$remote_origin"
    git push -u origin main
else
  git remote -v
  echo "proceed with remote origin or not say (y) yes or (n) no"
  read choice
  if [[ "$choice" == "y" || "$choice" == "yes" ]]; then
      git push
  else
      git remote remove origin
      echo "enter the new origin:"
      read new_origin
      git remote add origin "$new_origin"
      if [[ "$(git branch --show-current)" == "main" ]]; then
         git push -u origin main
      else
         git branch -M main
         git push -u origin main
fi
