# 参考サイト : https://docs.docker.com/compose/rails/

# 親イメージの指定
FROM ruby:2.5.1

# ワーキングディレクトリの指定
ENV APP_ROOT /usr/src/app
WORKDIR $APP_ROOT

# 必要なライブラリをインストール
RUN curl -sL https://deb.nodesource.com/setup_10.x | bash - \
        && apt-get install -y nodejs

RUN apt-get update -qq && apt-get install -y build-essential libpq-dev nodejs


# Gemfileをワーキングディレクトリへコピー
COPY Gemfile $APP_ROOT
COPY Gemfile.lock $APP_ROOT

# bundlerの設定と実行(Gemfileの中身が実行される)
RUN bundle install

# データをコピー
COPY . $APP_ROOT

# railsのサーバーを起動するよう指定
# CMD ["bundle", "exec", "unicorn", "-c", "config/unicorn.rb"]
CMD ["sh", "/usr/src/app/start.sh"]
