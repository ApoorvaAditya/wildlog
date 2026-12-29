/// Supabase adapters for the template's backend-independent interfaces:
/// authentication (`app_auth`), with the session kept in secure storage.
library;

export 'src/di/supabase_module.dart';
export 'src/di/supabase_module.module.dart';
export 'src/secure_session_storage.dart';
export 'src/supabase_auth_service.dart';
export 'src/supabase_config.dart';
export 'src/supabase_push_token_registrar.dart';
