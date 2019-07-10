#!/bin/bash

echo "" >> log/start.log
echo "-----------------" >> log/start.log
date >> log/start.log

rm -rf tmp/

bundle install  >> log/start.log


bundle exec unicorn -c config/unicorn.rb >> log/start.log
