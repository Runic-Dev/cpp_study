# `std::string_view` vs `std::string`

## What each type represents
- `std::string` owns its characters. It manages dynamic storage, copies data on assignment, and guarantees a contiguous buffer that stays valid as long as the string object lives.
- `std::string_view` is a non-owning window into an existing character sequence. It stores only a pointer and a length, and never allocates or frees memory itself.

## Lifetime and safety
- A `std::string` keeps its data alive, so references to its buffer remain valid until the string is destroyed or modified.
- A `std::string_view` becomes dangling the moment the underlying data is destroyed or changed. This often happens when viewing temporary strings, local buffers, or data that is about to be reallocated, so treat views like borrowed references.

## Mutability
- `std::string` provides non-const access to its characters, letting you push, pop, and mutate as needed.
- `std::string_view` is read-only by design. It provides no mutating operations and cannot grow or shrink itself.

## Performance considerations
- `std::string` may allocate on construction or resize, and copying a string typically copies all characters.
- `std::string_view` is lightweight: copying a view copies just the pointer and size. That makes it ideal for APIs that need to accept string-like parameters without forcing an allocation.

## Interoperability tips
- Constructing a `std::string_view` from a `std::string` (or `const char*`) is cheap. Going the other direction requires copying into a new `std::string`, because the string must take ownership.
- Prefer taking `std::string_view` parameters in read-only APIs when you only need to examine characters, and return `std::string` when you need to produce owned data that lives beyond the call site.

## Quick example
```cpp
void log_line(std::string_view message);

std::string owned = "Hello";
log_line(owned);             // view into `owned`
log_line("Hi there");        // view into a string literal
log_line(std::string("x"));  // BUG: view dangles; temporary string dies
```

Keep `std::string_view` instances tied to the lifetime of the data they reference. When in doubt, make a `std::string` copy to extend the lifetime safely.

## FAQ
- **Why does the view dangle in the last example?** The temporary `std::string("x")` is destroyed at the end of the full expression (after the call finishes). `log_line` receives a `std::string_view` that points into the temporary’s buffer, so once the temporary is cleaned up the view’s pointer refers to freed storage. Any later use of that view has undefined behavior because it no longer refers to live data.
- **Would storing the temporary in a variable help?** Yes. Assigning `auto tmp = std::string("x");` keeps the owned string alive for the scope of `tmp`, so passing `tmp` to `log_line` is safe. Alternatively, you can bind the temporary to a `const std::string&` that outlives the view, because that extends the temporary’s lifetime to match the reference.
