FROM ruby:2.3.1

WORKDIR /app

COPY Gemfile Gemfile.lock ./

RUN gem install bundler -v 1.16.4

RUN bundle install --without development test

COPY . .

EXPOSE 4567

CMD bundle exec rackup config.ru -p ${PORT:-4567} -o 0.0.0.0
