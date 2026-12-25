/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:pulseboard_client/src/protocol/greetings/greeting.dart'
    as _iakduiuj;
import 'package:pulseboard_client/src/protocol/incident/models/action_task.dart'
    as _i1jx4hdj;
import 'package:pulseboard_client/src/protocol/incident/models/claim_task_result.dart'
    as _ioqtp12e;
import 'package:pulseboard_client/src/protocol/incident/models/incident_room.dart'
    as _io0hg8g5;
import 'package:pulseboard_client/src/protocol/incident/models/playbook_template.dart'
    as _imd7qh5s;
import 'package:pulseboard_client/src/protocol/incident/models/post_mortem_summary.dart'
    as _imyo2wol;
import 'package:pulseboard_client/src/protocol/incident/models/presence_status.dart'
    as _ismgbdym;
import 'package:pulseboard_client/src/protocol/incident/models/responder.dart'
    as _ijvpm047;
import 'package:pulseboard_client/src/protocol/incident/models/room_event.dart'
    as _i3qe8g85;
import 'package:pulseboard_client/src/protocol/incident/models/room_snapshot.dart'
    as _iyg50slc;
import 'package:pulseboard_client/src/protocol/incident/models/severity_level.dart'
    as _imch0js8;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_iakduiuj.Greeting> hello(String name) =>
      caller.callServerEndpoint<_iakduiuj.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// Endpoint powering PulseBoard real-time incident war-rooms.
///
/// Uses PostgreSQL for durable state + append-only audit logging, atomic
/// conditional SQL UPDATEs for task mutex locking / handoffs / stale-lock
/// recovery, and typed Serverpod Streams over per-room channels
/// (`room:<INC-XXXX>`).
/// {@category Endpoint}
class EndpointIncident extends _isc.EndpointRef {
  EndpointIncident(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'incident';

  /// Creates a new war-room with a unique 4-digit `INC-XXXX` code and seeds
  /// 4 tasks from the selected [playbook] template.
  _ida.Future<_iyg50slc.RoomSnapshot> createRoom(
    String displayName, {
    String? title,
    _imd7qh5s.PlaybookTemplate? playbook,
  }) => caller.callServerEndpoint<_iyg50slc.RoomSnapshot>(
    'incident',
    'createRoom',
    {
      'displayName': displayName,
      'title': title,
      'playbook': playbook,
    },
  );

  /// Joins an existing war-room using either `4021` or `INC-4021`.
  /// Reuses the existing responder record when rejoining with the same name.
  _ida.Future<_iyg50slc.RoomSnapshot> joinRoom(
    String roomCode,
    String displayName,
  ) => caller.callServerEndpoint<_iyg50slc.RoomSnapshot>(
    'incident',
    'joinRoom',
    {
      'roomCode': roomCode,
      'displayName': displayName,
    },
  );

  /// Fetches the authoritative full room snapshot (useful after stream reconnects).
  _ida.Future<_iyg50slc.RoomSnapshot> getRoomSnapshot(
    String roomCode,
    int responderId,
  ) => caller.callServerEndpoint<_iyg50slc.RoomSnapshot>(
    'incident',
    'getRoomSnapshot',
    {
      'roomCode': roomCode,
      'responderId': responderId,
    },
  );

  /// Lightweight heartbeat called periodically by active war-room clients to
  /// keep `lastSeenAt` fresh and prevent stale-lock recovery.
  _ida.Future<_ijvpm047.Responder> heartbeat(
    String roomCode,
    int responderId,
  ) => caller.callServerEndpoint<_ijvpm047.Responder>(
    'incident',
    'heartbeat',
    {
      'roomCode': roomCode,
      'responderId': responderId,
    },
  );

  /// Live typed Serverpod Stream for all real-time updates in a room.
  _ida.Stream<_i3qe8g85.RoomEvent> watchRoom(String roomCode) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_i3qe8g85.RoomEvent>,
        _i3qe8g85.RoomEvent
      >(
        'incident',
        'watchRoom',
        {'roomCode': roomCode},
        {},
      );

  /// Updates the room severity (SEV-3 to SEV-1) and appends an immutable audit event.
  _ida.Future<_io0hg8g5.IncidentRoom> updateSeverity(
    String roomCode,
    int responderId,
    _imch0js8.SeverityLevel newSeverity,
  ) => caller.callServerEndpoint<_io0hg8g5.IncidentRoom>(
    'incident',
    'updateSeverity',
    {
      'roomCode': roomCode,
      'responderId': responderId,
      'newSeverity': newSeverity,
    },
  );

  /// Adds a new open action task to the room queue.
  _ida.Future<_i1jx4hdj.ActionTask> addTask(
    String roomCode,
    int responderId,
    String title,
  ) => caller.callServerEndpoint<_i1jx4hdj.ActionTask>(
    'incident',
    'addTask',
    {
      'roomCode': roomCode,
      'responderId': responderId,
      'title': title,
    },
  );

  /// Atomically claims an open task using a conditional PostgreSQL UPDATE mutex.
  _ida.Future<_ioqtp12e.ClaimTaskResult> claimTask(
    String roomCode,
    int responderId,
    int taskId,
  ) => caller.callServerEndpoint<_ioqtp12e.ClaimTaskResult>(
    'incident',
    'claimTask',
    {
      'roomCode': roomCode,
      'responderId': responderId,
      'taskId': taskId,
    },
  );

  /// Releases a task lock back to open. Only the current holder can release it.
  _ida.Future<_i1jx4hdj.ActionTask> releaseTask(
    String roomCode,
    int responderId,
    int taskId,
  ) => caller.callServerEndpoint<_i1jx4hdj.ActionTask>(
    'incident',
    'releaseTask',
    {
      'roomCode': roomCode,
      'responderId': responderId,
      'taskId': taskId,
    },
  );

  /// Marks a claimed task completed. Only the current holder can complete it.
  _ida.Future<_i1jx4hdj.ActionTask> completeTask(
    String roomCode,
    int responderId,
    int taskId,
  ) => caller.callServerEndpoint<_i1jx4hdj.ActionTask>(
    'incident',
    'completeTask',
    {
      'roomCode': roomCode,
      'responderId': responderId,
      'taskId': taskId,
    },
  );

  /// Flags a claimed task so teammates see a pulsing backup alert and can take over.
  _ida.Future<_i1jx4hdj.ActionTask> requestBackup(
    String roomCode,
    int responderId,
    int taskId,
  ) => caller.callServerEndpoint<_i1jx4hdj.ActionTask>(
    'incident',
    'requestBackup',
    {
      'roomCode': roomCode,
      'responderId': responderId,
      'taskId': taskId,
    },
  );

  /// Atomically transfers ownership of a task whose holder requested backup.
  _ida.Future<_i1jx4hdj.ActionTask> takeOverTask(
    String roomCode,
    int responderId,
    int taskId,
  ) => caller.callServerEndpoint<_i1jx4hdj.ActionTask>(
    'incident',
    'takeOverTask',
    {
      'roomCode': roomCode,
      'responderId': responderId,
      'taskId': taskId,
    },
  );

  /// Atomically reclaims a task held by a responder whose `lastSeenAt` is older
  /// than 15 seconds (disconnected).
  _ida.Future<_i1jx4hdj.ActionTask> reclaimStaleTask(
    String roomCode,
    int responderId,
    int taskId,
  ) => caller.callServerEndpoint<_i1jx4hdj.ActionTask>(
    'incident',
    'reclaimStaleTask',
    {
      'roomCode': roomCode,
      'responderId': responderId,
      'taskId': taskId,
    },
  );

  /// Updates a responder's live presence status and broadcasts it to the room.
  _ida.Future<_ijvpm047.Responder> updatePresence(
    String roomCode,
    int responderId,
    _ismgbdym.PresenceStatus presence,
  ) => caller.callServerEndpoint<_ijvpm047.Responder>(
    'incident',
    'updatePresence',
    {
      'roomCode': roomCode,
      'responderId': responderId,
      'presence': presence,
    },
  );

  /// Marks the incident All Clear atomically (idempotent), appends the final
  /// immutable audit event, generates the post-mortem summary, and broadcasts
  /// `incidentResolved` so all connected devices transition together.
  _ida.Future<_imyo2wol.PostMortemSummary> triggerAllClear(
    String roomCode,
    int responderId,
  ) => caller.callServerEndpoint<_imyo2wol.PostMortemSummary>(
    'incident',
    'triggerAllClear',
    {
      'roomCode': roomCode,
      'responderId': responderId,
    },
  );

  /// Returns the post-mortem summary for a room (typically once resolved).
  _ida.Future<_imyo2wol.PostMortemSummary> getPostMortem(String roomCode) =>
      caller.callServerEndpoint<_imyo2wol.PostMortemSummary>(
        'incident',
        'getPostMortem',
        {'roomCode': roomCode},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final EndpointIncident incident = EndpointIncident(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'greeting': greeting,
    'incident': incident,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
