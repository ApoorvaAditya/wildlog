/// Authentication that does not depend on a backend: validated credentials,
/// a closed auth state and failure set, and the `AuthService` interface that
/// an adapter (Supabase, Firebase, your own server, ...) implements.
library;

export 'src/auth_adapters.dart';
export 'src/auth_service.dart';
export 'src/auth_state.dart';
export 'src/auth_types.dart';
