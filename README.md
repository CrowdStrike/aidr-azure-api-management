# Azure API Management policy for AIDR

This Azure API Management policy integrates with CrowdStrike AIDR to protect LLM
inputs and outputs by validating and optionally transforming content before it
reaches the LLM or is returned to the client.

## Prerequisites

1. **AIDR**: You need an active AIDR account with a valid API token.
2. **Named Values**: Configure the following named values in the Azure API Management instance:
   - `ai-guard-url`: AI Guard URL (e.g. `https://api.eu-1.crowdstrike.com/aidr/aiguard`).
   - `ai-guard-token`: AI Guard token.
   - `ai-guard-failure-mode`: What to do when AI Guard is unreachable or
     returns an error (e.g. an invalid token).
     - `closed` (recommended): block the request or response with a `502`.
     - `open`: let traffic through unguarded and log the failure to the trace.

     Any value other than `open` behaves as `closed`.

   All three named values must exist before saving the policy, or Azure API
   Management will reject it. If you are upgrading from an earlier version of
   the policy, create `ai-guard-failure-mode` first.

   To configure named values:
   1. Go to your API Management instance in Azure Portal.
   2. Navigate to **APIs** > **Named values**.
   3. Create new named values with the names above.
3. **Request/Response Format**: The policy expects requests and responses to
  follow the [OpenAI Responses API](https://platform.openai.com/docs/api-reference/responses/create)
  format.

## Installation

1. Copy the contents of `ai-guard-policy.xml`
2. In the Azure API Management instance:
   1. Navigate to your API operation
   2. Select the **Policy code editor** icon next to the **Policies** heading.
   3. Replace the contents with the contents of `ai-guard-policy.xml`, or merge
     them with any existing policies.
   4. Save the policy.
