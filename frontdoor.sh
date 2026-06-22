az afd profile create -g "$AZURE_RG" --profile-name cst8921-afd --sku Standard_AzureFrontDoor
az afd endpoint create -g "$AZURE_RG" --profile-name cst8921-afd --endpoint-name cst8921lab6site
az afd origin-group create -g "$AZURE_RG" --profile-name cst8921-afd \
    --origin-group-name og --probe-request-type GET --probe-protocol Https \
    --probe-interval-in-seconds 120 --probe-path / \
    --sample-size 4 --successful-samples-required 3 --additional-latency-in-milliseconds 50
az afd origin create -g "$AZURE_RG" --profile-name cst8921-afd \
    --origin-group-name og --origin-name cst8921storage-web \
    --host-name "$WEB_HOST" --origin-host-header "$WEB_HOST" \
    --https-port 443 --priority 1 --weight 1000 --enabled-state Enabled
az afd route create -g "$AZURE_RG" --profile-name cst8921-afd \
    --endpoint-name lab6site --route-name default \
    --origin-group og --supported-protocols Https --https-redirect Enabled \
    --forwarding-protocol HttpsOnly --link-to-default-domain Enabled