# eBay API Playbook

> This is an example playbook showing the recommended format for service integrations.
> Replace with your own service details or delete if not needed.

## Authentication

Credentials stored in `~/.secrets/ebay`:
```bash
source ~/.secrets/ebay
# Exports: EBAY_APP_ID, EBAY_DEV_ID, EBAY_CLIENT_SECRET, EBAY_USER_TOKEN, EBAY_USER, EBAY_POSTCODE
```

## API Overview

eBay uses OAuth 2.0 for authentication. The user token is required for making API calls on behalf of a user.

### Get Access Token

```bash
source ~/.secrets/ebay
curl -X POST 'https://api.ebay.com/identity/v1/oauth2/token' \
  -H 'Content-Type: application/x-www-form-urlencoded' \
  -H "Authorization: Basic $(echo -n "$EBAY_APP_ID:$EBAY_CLIENT_SECRET" | base64)" \
  -d 'grant_type=client_credentials&scope=https://api.ebay.com/oauth/api_scope'
```

### Browse API - Search Items

```bash
source ~/.secrets/ebay
ACCESS_TOKEN="your-access-token"
curl -X GET 'https://api.ebay.com/buy/browse/v1/item_summary/search?q=laptop&limit=10' \
  -H "Authorization: Bearer $ACCESS_TOKEN" \
  -H 'X-EBAY-C-MARKETPLACE-ID: EBAY_GB'
```

### Sell API - Get Inventory Items

```bash
source ~/.secrets/ebay
curl -X GET 'https://api.ebay.com/sell/inventory/v1/inventory_item' \
  -H "Authorization: Bearer $EBAY_USER_TOKEN" \
  -H 'Content-Type: application/json'
```

## Common Use Cases

### Searching for Items to Buy
Use the Browse API for searching listings and getting item details.

### Managing Listings
Use the Sell APIs (Inventory, Account, Marketing) for selling.

## Playbook Format Guide

When creating your own playbooks, follow this structure:

1. **Authentication** - How to load credentials from `~/.secrets/`
2. **API Overview** - Key endpoints with curl examples
3. **Common Use Cases** - Brief descriptions of typical operations
4. **Notes** - Account details, marketplace IDs, gotchas

## Notes

- User token (`EBAY_USER_TOKEN`) expires periodically and may need refresh
- Account: `{YOUR_EBAY_USERNAME}`
- Marketplace: Set `X-EBAY-C-MARKETPLACE-ID` to your local marketplace (e.g., EBAY_US, EBAY_GB, EBAY_DE)
- Docs: https://developer.ebay.com/develop/apis
