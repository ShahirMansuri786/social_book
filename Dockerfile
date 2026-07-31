FROM ruby:3.2.0

RUN apt-get update -qq && apt-get install -y \
    build-essential \
    nodejs \
    sqlite3 \
    libsqlite3-dev \
    git

WORKDIR /app

COPY Gemfile Gemfile.lock ./

RUN bundle install

COPY . .

EXPOSE 3000

CMD ["bundle", "exec", "rails", "server", "-b", "0.0.0.0"]