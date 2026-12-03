# Simple Kafka topic CRUD

Use Bash and curl only. From the repository root:

```bash
cp .env.example .env
# Edit .env with your Kafka REST endpoint, cluster ID and credentials
source .env
bash topic-v1/create.sh demo
bash topic-v1/create-configured.sh demo-configured
bash topic-v1/list.sh
bash topic-v1/get.sh demo
bash topic-v1/get-configs.sh demo
bash topic-v1/update.sh demo
bash topic-v1/delete.sh demo
```

Edit the JSON directly in the scripts to change configurations. Delete is irreversible and prompts for confirmation. Never commit your credentials. Examples are not tested against a live cluster.
