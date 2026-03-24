## Usage

Install this plugin, then configure it in your `mise.toml`:

```toml
[env._.gcloud-helpers]
config = "default"
project = "my-gcp-project"
region = "europe-west1"
zone = "europe-west1-b"
credentials = "/home/user/.config/gcloud/service-account.json"
```

Then run `mise env` to verify the variables are exported.

## Environment variables

The plugin sets environment variables only for options you provide.

| `mise.toml` option | Environment variable(s) set |
| --- | --- |
| `config` | `CLOUDSDK_ACTIVE_CONFIG_NAME` |
| `project` | `CLOUDSDK_CORE_PROJECT` |
| `region` | `CLOUDSDK_COMPUTE_REGION` |
| `zone` | `CLOUDSDK_COMPUTE_ZONE` |
| `credentials` | `GOOGLE_CREDENTIALS`, `GOOGLE_APPLICATION_CREDENTIALS`, `CLOUDSDK_AUTH_CREDENTIAL_FILE_OVERRIDE` |
