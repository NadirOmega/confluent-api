# Topic CRUD v2 — formatted output

Requires Bash, curl >= 7.76 and jq. Optional: column (util-linux) for aligned tables.

From repository root, reuse the existing .env.example:

```bash
cp .env.example .env # only if you do not already have .env
# Edit .env locally
source .env
cd topic-v2
bash create.sh demo 3
bash create-configured.sh demo-configured 6
bash list.sh
bash get.sh demo
bash get-configs.sh demo
bash get-configs.sh demo --overrides
bash update.sh demo retention.ms 259200000
bash partitions.sh demo 12
bash delete.sh demo
```

List follows pagination and prints topic name, partitions, replication factor and internal status. Configs show name, value, source and read-only status; --overrides filters to dynamic topic configs. Tables are TSV if column is absent. Create and get return compact selected JSON fields. Update and partitions read the resource back after successful mutation. Delete prompts for confirmation and reports acceptance, not completion.

All calls use the Kafka REST endpoint over HTTPS with the Kafka API key/secret. Do not commit credentials. Sample settings are not production sizing. Lowering retention can delete data. Increasing partitions cannot be reversed. No live cluster test performed.

Reference: https://docs.confluent.io/cloud/current/api.html
