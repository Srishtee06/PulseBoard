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
import 'package:pulseboard_server/src/generated/incident/models/playbook_template.dart'
    as _ia8h2ubu;
import 'package:pulseboard_server/src/generated/incident/models/presence_status.dart'
    as _ie2ioz9b;
import 'package:pulseboard_server/src/generated/incident/models/severity_level.dart'
    as _ib1mnjzo;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
import '../incident/incident_endpoint.dart' as _ie35anmp;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'incident': _ie35anmp.IncidentEndpoint()
        ..initialize(
          server,
          'incident',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
    connectors['incident'] = _is.EndpointConnector(
      name: 'incident',
      endpoint: endpoints['incident']!,
      methodConnectors: {
        'createRoom': _is.MethodConnector(
          name: 'createRoom',
          params: {
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'playbook': _is.ParameterDescription(
              name: 'playbook',
              type: _is.getType<_ia8h2ubu.PlaybookTemplate?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['incident'] as _ie35anmp.IncidentEndpoint)
                  .createRoom(
                    session,
                    params['displayName'],
                    title: params['title'],
                    playbook: params['playbook'],
                  ),
        ),
        'joinRoom': _is.MethodConnector(
          name: 'joinRoom',
          params: {
            'roomCode': _is.ParameterDescription(
              name: 'roomCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['incident'] as _ie35anmp.IncidentEndpoint)
                  .joinRoom(
                    session,
                    params['roomCode'],
                    params['displayName'],
                  ),
        ),
        'getRoomSnapshot': _is.MethodConnector(
          name: 'getRoomSnapshot',
          params: {
            'roomCode': _is.ParameterDescription(
              name: 'roomCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'responderId': _is.ParameterDescription(
              name: 'responderId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['incident'] as _ie35anmp.IncidentEndpoint)
                  .getRoomSnapshot(
                    session,
                    params['roomCode'],
                    params['responderId'],
                  ),
        ),
        'heartbeat': _is.MethodConnector(
          name: 'heartbeat',
          params: {
            'roomCode': _is.ParameterDescription(
              name: 'roomCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'responderId': _is.ParameterDescription(
              name: 'responderId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['incident'] as _ie35anmp.IncidentEndpoint)
                  .heartbeat(
                    session,
                    params['roomCode'],
                    params['responderId'],
                  ),
        ),
        'updateSeverity': _is.MethodConnector(
          name: 'updateSeverity',
          params: {
            'roomCode': _is.ParameterDescription(
              name: 'roomCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'responderId': _is.ParameterDescription(
              name: 'responderId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'newSeverity': _is.ParameterDescription(
              name: 'newSeverity',
              type: _is.getType<_ib1mnjzo.SeverityLevel>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['incident'] as _ie35anmp.IncidentEndpoint)
                  .updateSeverity(
                    session,
                    params['roomCode'],
                    params['responderId'],
                    params['newSeverity'],
                  ),
        ),
        'addTask': _is.MethodConnector(
          name: 'addTask',
          params: {
            'roomCode': _is.ParameterDescription(
              name: 'roomCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'responderId': _is.ParameterDescription(
              name: 'responderId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['incident'] as _ie35anmp.IncidentEndpoint).addTask(
                    session,
                    params['roomCode'],
                    params['responderId'],
                    params['title'],
                  ),
        ),
        'claimTask': _is.MethodConnector(
          name: 'claimTask',
          params: {
            'roomCode': _is.ParameterDescription(
              name: 'roomCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'responderId': _is.ParameterDescription(
              name: 'responderId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'taskId': _is.ParameterDescription(
              name: 'taskId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['incident'] as _ie35anmp.IncidentEndpoint)
                  .claimTask(
                    session,
                    params['roomCode'],
                    params['responderId'],
                    params['taskId'],
                  ),
        ),
        'releaseTask': _is.MethodConnector(
          name: 'releaseTask',
          params: {
            'roomCode': _is.ParameterDescription(
              name: 'roomCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'responderId': _is.ParameterDescription(
              name: 'responderId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'taskId': _is.ParameterDescription(
              name: 'taskId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['incident'] as _ie35anmp.IncidentEndpoint)
                  .releaseTask(
                    session,
                    params['roomCode'],
                    params['responderId'],
                    params['taskId'],
                  ),
        ),
        'completeTask': _is.MethodConnector(
          name: 'completeTask',
          params: {
            'roomCode': _is.ParameterDescription(
              name: 'roomCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'responderId': _is.ParameterDescription(
              name: 'responderId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'taskId': _is.ParameterDescription(
              name: 'taskId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['incident'] as _ie35anmp.IncidentEndpoint)
                  .completeTask(
                    session,
                    params['roomCode'],
                    params['responderId'],
                    params['taskId'],
                  ),
        ),
        'requestBackup': _is.MethodConnector(
          name: 'requestBackup',
          params: {
            'roomCode': _is.ParameterDescription(
              name: 'roomCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'responderId': _is.ParameterDescription(
              name: 'responderId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'taskId': _is.ParameterDescription(
              name: 'taskId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['incident'] as _ie35anmp.IncidentEndpoint)
                  .requestBackup(
                    session,
                    params['roomCode'],
                    params['responderId'],
                    params['taskId'],
                  ),
        ),
        'takeOverTask': _is.MethodConnector(
          name: 'takeOverTask',
          params: {
            'roomCode': _is.ParameterDescription(
              name: 'roomCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'responderId': _is.ParameterDescription(
              name: 'responderId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'taskId': _is.ParameterDescription(
              name: 'taskId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['incident'] as _ie35anmp.IncidentEndpoint)
                  .takeOverTask(
                    session,
                    params['roomCode'],
                    params['responderId'],
                    params['taskId'],
                  ),
        ),
        'reclaimStaleTask': _is.MethodConnector(
          name: 'reclaimStaleTask',
          params: {
            'roomCode': _is.ParameterDescription(
              name: 'roomCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'responderId': _is.ParameterDescription(
              name: 'responderId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'taskId': _is.ParameterDescription(
              name: 'taskId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['incident'] as _ie35anmp.IncidentEndpoint)
                  .reclaimStaleTask(
                    session,
                    params['roomCode'],
                    params['responderId'],
                    params['taskId'],
                  ),
        ),
        'updatePresence': _is.MethodConnector(
          name: 'updatePresence',
          params: {
            'roomCode': _is.ParameterDescription(
              name: 'roomCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'responderId': _is.ParameterDescription(
              name: 'responderId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'presence': _is.ParameterDescription(
              name: 'presence',
              type: _is.getType<_ie2ioz9b.PresenceStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['incident'] as _ie35anmp.IncidentEndpoint)
                  .updatePresence(
                    session,
                    params['roomCode'],
                    params['responderId'],
                    params['presence'],
                  ),
        ),
        'triggerAllClear': _is.MethodConnector(
          name: 'triggerAllClear',
          params: {
            'roomCode': _is.ParameterDescription(
              name: 'roomCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'responderId': _is.ParameterDescription(
              name: 'responderId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['incident'] as _ie35anmp.IncidentEndpoint)
                  .triggerAllClear(
                    session,
                    params['roomCode'],
                    params['responderId'],
                  ),
        ),
        'getPostMortem': _is.MethodConnector(
          name: 'getPostMortem',
          params: {
            'roomCode': _is.ParameterDescription(
              name: 'roomCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['incident'] as _ie35anmp.IncidentEndpoint)
                  .getPostMortem(
                    session,
                    params['roomCode'],
                  ),
        ),
        'watchRoom': _is.MethodStreamConnector(
          name: 'watchRoom',
          params: {
            'roomCode': _is.ParameterDescription(
              name: 'roomCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['incident'] as _ie35anmp.IncidentEndpoint)
                  .watchRoom(
                    session,
                    params['roomCode'],
                  ),
        ),
      },
    );
  }
}
