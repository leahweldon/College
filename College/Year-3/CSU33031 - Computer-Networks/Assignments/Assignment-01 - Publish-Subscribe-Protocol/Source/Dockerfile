FROM ubuntu
WORKDIR /compnets
RUN apt-get update && \
    apt-get install -y net-tools netcat tcpdump inetutils-ping python3 python3-pip && \
    apt-get clean
RUN pip3 install pillow
COPY ./FrameSamples ./
COPY ./First20Frames ./
CMD ["/bin/bash"]


# COPY broker.py ./
# COPY consumer.py ./
# COPY producer.py ./
