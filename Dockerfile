FROM ruby
EXPOSE 4000

COPY ./jdk-8u111-linux-x64.tar.gz /
RUN tar -xvf /jdk-8u111-linux-x64.tar.gz
ENV JAVA_HOME=/jdk1.8.0_111
ENV PATH=$PATH:$JAVA_HOME/bin
RUN gem install jekyll bundler
RUN gem install s3_website

RUN mkdir /jekyll
# VOLUME ["/jekyll"]
COPY jekyll /jekyll
COPY ./deploy.sh /
RUN chmod +x /deploy.sh
WORKDIR /jekyll
RUN bundle install
RUN bundle exec jekyll build
CMD bundle exec jekyll serve --host=0.0.0.0
