# ~~[App Link on Heroku](https://simple-cookie-demo-master-8bfd4fcafee6.herokuapp.com/)~~ deprecated

## Instructions to deploy to Heroku:

```bash
# Login to Heroku and Container Registry
heroku login
heroku container:login

# Make sure the app uses the container stack
heroku stack:set container --app simple-cookie-demo-master

# Build the Docker image
docker build -t simple-cookie-demo .

# Push the Docker image to Heroku
heroku container:push web --app simple-cookie-demo-master

# Release the app
heroku container:release web --app simple-cookie-demo-master

# Open the app in your browser
heroku open --app simple-cookie-demo-master
