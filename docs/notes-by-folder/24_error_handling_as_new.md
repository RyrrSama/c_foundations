# Error Handling

Folder: `24_error_handling_as_new`

## 52_custom_error_handling_new.c
Source: [52_custom_error_handling_new.c](../code/24_error_handling_as_new/52_custom_error_handling_new.c.md)

- Custom error handling pattern: - Use error codes and a single cleanup path. - Return non-zero on failure.
- Key takeaways: - C uses explicit error codes, not exceptions. - Keep cleanup in one place when possible. Try it: - Add a cleanup label and use goto for cleanup. - Extend ErrorCode with a new error.

