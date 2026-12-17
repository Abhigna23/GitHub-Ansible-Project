
FROM python:3.12-slim

RUN pip install --no-cache-dir ansible

WORKDIR /ansible

COPY ansible/playbook.yml ./playbook.yml

CMD ["ansible-playbook", "-i", "localhost,", "-c", "local", "playbook.yml"]
