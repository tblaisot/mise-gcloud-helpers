function PLUGIN:MiseEnv(ctx)
    local function isempty(s) return s == nil or s == '' end

    local gcloud_env = {}
    if not isempty(ctx.options.config) then
        table.insert(gcloud_env, {
            key = "CLOUDSDK_ACTIVE_CONFIG_NAME",
            value = ctx.options.config
        })
    end
    if not isempty(ctx.options.project) then
        table.insert(gcloud_env, {
            key = "CLOUDSDK_CORE_PROJECT",
            value = ctx.options.project
        })
    end
    if not isempty(ctx.options.region) then
        table.insert(gcloud_env, {
            key = "CLOUDSDK_COMPUTE_REGION",	
            value = ctx.options.region
        })
    end
    if not isempty(ctx.options.zone) then
        table.insert(gcloud_env, {
            key = "CLOUDSDK_COMPUTE_ZONE", --
            value = ctx.options.zone
        })
    end
    if not isempty(ctx.options.credentials) then
        table.insert(gcloud_env, {
            key = "GOOGLE_CREDENTIALS",
            value = ctx.options.credentials
        })
        table.insert(gcloud_env, {
            key = "GOOGLE_APPLICATION_CREDENTIALS",
            value = ctx.options.credentials
        })
        table.insert(gcloud_env, {
            key = "CLOUDSDK_AUTH_CREDENTIAL_FILE_OVERRIDE",
            value = ctx.options.credentials
        })
    end

    return gcloud_env
end
