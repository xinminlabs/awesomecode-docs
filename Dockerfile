FROM ruby:4.0.10-alpine AS jekyll-builder
RUN apk update && apk add build-base linux-headers libffi-dev
WORKDIR /app
COPY Gemfile* /app/
RUN bundle install
COPY . /app
RUN bundle exec jekyll build

FROM nginx:alpine
COPY --from=jekyll-builder /app/_site /usr/share/nginx/html
