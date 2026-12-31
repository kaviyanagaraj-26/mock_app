# CHARIVA C++ Backend

Simple C++ helper library for CHARIVA (traditional story characters app).

## Functions
- `chariva_score(query, blob)` -> relevance score 0-100
- `chariva_version()` -> version string

## Build (example)
```bash
g++ -shared -o chariva_backend.dll chariva_backend.cpp   # Windows
g++ -shared -fPIC -o libchariva_backend.so chariva_backend.cpp  # Linux/Android toolchain
```

The Flutter app includes this backend as the native logic component; the mobile UI uses Dart services for portability.
