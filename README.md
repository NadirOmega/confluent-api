# Confluent Cloud Kafka REST API — Topic CRUD

Linux / Bash, curl >= 7.76, jq. No Confluent CLI required.

```bash
cp .env.example .env
# Edit .env locally (never commit credentials)
source .env
bash topics/create.sh demo.events 6
bash topics/create-configured.sh demo.configured 6 --dry-run
bash topics/create-configured.sh demo.configured 6
bash topics/list.sh
bash topics/get.sh demo.configured
bash topics/get-configs.sh demo.configured
bash topics/update-config.sh demo.configured retention.ms 259200000
bash topics/update-partitions.sh demo.configured 12
bash topics/delete.sh demo.configured --confirm
```

Use the Kafka REST endpoint (HTTPS 443), cluster ID lkc-..., and a Kafka resource API key with appropriate permissions. Private clusters require network access. Scripts use HTTP Basic authentication with API key and secret; TLS verification stays enabled. Keep credentials out of Git and logs.

Configured example: 6 partitions, 7-day retention, delete cleanup, unlimited retention bytes per partition, max message size 2097164 bytes. Replication factor left to Confluent Cloud. These are sample settings, not production sizing. Limits depend on cluster type. Reducing retention may delete data; increasing partitions cannot be reversed and can change key distribution.

References:
- https://docs.confluent.io/cloud/current/kafka-rest/krest-qs.html
- https://docs.confluent.io/cloud/current/topics/manage.html
- https://docs.confluent.io/cloud/current/ccloud/update-partition-count-kafka-topic/

No live cluster operations performed.
