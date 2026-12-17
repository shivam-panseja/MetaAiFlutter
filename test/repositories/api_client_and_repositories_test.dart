import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mymeta_ai_app/core/api/api_client.dart';
import 'package:mymeta_ai_app/core/config/app_config.dart';
import 'package:mymeta_ai_app/core/errors/app_exception.dart';
import 'package:mymeta_ai_app/features/approvals/data/approval_repository_impl.dart';
import 'package:mymeta_ai_app/features/approvals/domain/approval_item.dart';
import 'package:mymeta_ai_app/features/instagram/data/instagram_repository_impl.dart';
import 'package:mymeta_ai_app/features/instagram/domain/instagram_account.dart';
import 'package:mymeta_ai_app/features/onboarding/data/business_profile_repository_impl.dart';

class MockApiClient extends Mock implements ApiClient {}

class MockDio extends Mock implements Dio {}

void main() {
  group('AppException mapping', () {
    test('maps 401 DioException to UnauthorizedException', () {
      final err = DioException(
        requestOptions: RequestOptions(path: '/test'),
        type: DioExceptionType.badResponse,
        response: Response(
          requestOptions: RequestOptions(path: '/test'),
          statusCode: 401,
          data: {'message': 'Token expired'},
        ),
      );
      final mapped = mapDioException(err);
      expect(mapped, isA<UnauthorizedException>());
      expect(mapped.message, 'Token expired');
    });

    test('maps connectionTimeout to TimeoutException', () {
      final err = DioException(
        requestOptions: RequestOptions(path: '/test'),
        type: DioExceptionType.connectionTimeout,
      );
      expect(mapDioException(err), isA<TimeoutException>());
    });
  });

  group('BusinessProfileRepositoryImpl', () {
    late MockApiClient apiClient;
    late BusinessProfileRepositoryImpl repository;

    setUp(() {
      apiClient = MockApiClient();
      repository = BusinessProfileRepositoryImpl(apiClient);
    });

    test('returns null when backend returns 404 NotFoundException', () async {
      when(
        () => apiClient.get<dynamic>(
          any(),
          parser: any(named: 'parser'),
        ),
      ).thenThrow(const NotFoundException());

      final result = await repository.fetchBusinessProfile();
      expect(result, isNull);
    });
  });

  group('InstagramAccount MVP rules', () {
    test('personal account is marked unsupported for MVP', () {
      const personal = InstagramAccount(
        id: '1',
        username: 'personal_user',
        accountType: InstagramAccountType.personal,
        connectionStatus: InstagramConnectionStatus.connected,
      );
      const business = InstagramAccount(
        id: '2',
        username: 'brand_biz',
        accountType: InstagramAccountType.business,
        connectionStatus: InstagramConnectionStatus.connected,
      );

      expect(personal.isSupportedForMvp, isFalse);
      expect(business.isSupportedForMvp, isTrue);
    });
  });

  group('InstagramRepositoryImpl', () {
    late MockApiClient apiClient;
    late InstagramRepositoryImpl repository;

    setUp(() {
      apiClient = MockApiClient();
      repository = InstagramRepositoryImpl(apiClient);
    });

    test('initiateMetaOAuth calls backend connect endpoint', () async {
      const expected = OAuthInitiationResult(
        authorizationUrl: 'https://www.facebook.com/dialog/oauth',
        state: 'abc123',
      );
      when(
        () => apiClient.get<OAuthInitiationResult>(
          '/integrations/instagram/connect',
          queryParameters: any(named: 'queryParameters'),
          parser: any(named: 'parser'),
        ),
      ).thenAnswer((_) async => expected);

      final result = await repository.initiateMetaOAuth(
        redirectUri: 'mymetaai://oauth/instagram',
      );
      expect(result.authorizationUrl, expected.authorizationUrl);
      expect(result.state, 'abc123');
    });
  });

  group('ApprovalRepositoryImpl', () {
    late MockApiClient apiClient;
    late ApprovalRepositoryImpl repository;

    setUp(() {
      apiClient = MockApiClient();
      repository = ApprovalRepositoryImpl(apiClient);
    });

    test('approve sends POST and returns approved item', () async {
      final approved = ApprovalItem(
        id: 'app-1',
        actionType: 'REEL_PUBLISH_DRAFT',
        title: 'Behind the scenes Reel',
        summary: 'Short kitchen demo',
        aiRationale: 'Matches trending format',
        status: ApprovalStatus.approved,
        createdAt: DateTime(2026, 1, 1),
      );
      when(
        () => apiClient.post<ApprovalItem>(
          '/content-recommendations/app-1/approve',
          parser: any(named: 'parser'),
        ),
      ).thenAnswer((_) async => approved);

      final result = await repository.approve('app-1');
      expect(result.status, ApprovalStatus.approved);
    });
  });

  group('AppConfig', () {
    test('defaults to development environment', () {
      final config = AppConfig.fromDartDefines();
      expect(config.environment, AppEnvironment.development);
      expect(config.apiBaseUrl, contains('/api/v1'));
    });
  });
}
