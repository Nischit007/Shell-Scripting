#!/bin/bash


echo "What github opeation do you want to perform ( push/pull ) : "
read OPERATION


read -p "Commit comment to push into your github : " COMMIT

read -p "which branch do you want to push (Default-> main) : " BRANCH

if [ -z "$BRANCH" ]; then
        BRANCH="main"
fi

if [ "$OPERATION" = "push" ]; then
        git add .

        git commit -m "$COMMIT"
        git push origin "$BRANCH"

elif [ "$OPERATION" = "pull" ]; then
        git pull origin "$BRANCH"
else
        echo "invalid operation"
fi
