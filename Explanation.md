# Bug Explanation

## What was the bug?

The HttpClient only checked if the token was an instance of OAuth2Token.
If a plain object token was present, the code did not refresh it.

## Why did it happen?

The instanceof check ignored plain object tokens.

## Why does the fix solve it?

The fix refreshes the token whenever the token is missing,
expired, or not an OAuth2Token instance.

## Edge case not covered

If a plain object token is valid but not an OAuth2Token instance,
the client will still refresh it.