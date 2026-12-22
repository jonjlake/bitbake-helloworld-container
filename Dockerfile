FROM ubuntu:24.04

COPY ca-certificates /usr/local/share/ca-certificates 

RUN apt-get update 

RUN apt-get install -y locales
RUN echo "en_US.UTF-8 UTF-8" >> /etc/locale.gen 
RUN locale-gen

RUN apt-get install git -y 

RUN apt-get install vim -y 

RUN apt-get install python3 -y 

RUN apt-get install gcc -y

RUN cd /root && git clone https://git.openembedded.org/bitbake

RUN cd /root/bitbake && git checkout 2.3.1

RUN cd /root && git clone https://github.com/jonjlake/bitbake-helloworld-code --branch helloprog 
 
