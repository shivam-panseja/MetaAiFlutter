import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mymeta_ai_app/features/approvals/domain/approval_item.dart';
import 'package:mymeta_ai_app/features/approvals/domain/approval_repository.dart';
import 'package:mymeta_ai_app/features/approvals/presentation/approval_providers.dart';
import 'package:mymeta_ai_app/features/approvals/presentation/approvals_screen.dart';
import 'package:mymeta_ai_app/features/auth/domain/app_user.dart';
import 'package:mymeta_ai_app/features/auth/domain/auth_repository.dart';
import 'package:mymeta_ai_app/features/auth/presentation/auth_providers.dart';
import 'package:mymeta_ai_app/features/auth/presentation/login_screen.dart';
import 'package:mymeta_ai_app/features/instagram/domain/instagram_account.dart';
import 'package:mymeta_ai_app/features/instagram/domain/instagram_repository.dart';
import 'package:mymeta_ai_app/features/instagram/presentation/instagram_connect_screen.dart';
import 'package:mymeta_ai_app/features/instagram/presentation/instagram_providers.dart';
import 'package:mymeta_ai_app/main.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockApprovalRepository extends Mock implements ApprovalRepository {}

class MockInstagramRepository extends Mock implements InstagramRepository {}

void main() {
  testWidgets('LoginScreen validates empty form and submits credentials',
      (tester) async {
    final mockAuth = MockAuthRepository();
    when(() => mockAuth.isConfigured).thenReturn(true);
    when(() => mockAuth.authStateChanges()).thenAnswer((_) => Stream.value(null));
    when(
      () => mockAuth.signInWithEmail(
        email: 'test@brand.com',
        password: 'password123',
      ),
    ).thenAnswer(
      (_) async => const AppUser(uid: 'u1', email: 'test@brand.com'),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRepositoryProvider.overrideWithValue(mockAuth),
        ],
        child: const MaterialApp(home: LoginScreen()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Sign in'));
    await tester.pump();
    expect(find.text('Enter a valid email address'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Work email'),
      'test@brand.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'password123',
    );
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    verify(
      () => mockAuth.signInWithEmail(
        email: 'test@brand.com',
        password: 'password123',
      ),
    ).called(1);
  });

  testWidgets('ApprovalsScreen displays pending item and confirmation dialog',
      (tester) async {
    final mockApprovals = MockApprovalRepository();
    when(() => mockApprovals.fetchApprovals()).thenAnswer(
      (_) async => [
        ApprovalItem(
          id: '1',
          actionType: 'REEL',
          title: 'Morning Coffee Reel',
          summary: 'Showcase espresso pour',
          aiRationale: 'High engagement on Reels',
          status: ApprovalStatus.pending,
          createdAt: DateTime(2026, 2, 1),
        ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          approvalRepositoryProvider.overrideWithValue(mockApprovals),
        ],
        child: const MaterialApp(home: ApprovalsScreen()),
      ),
    );

    await tester.pumpAndSettle();
    expect(find.text('Morning Coffee Reel'), findsOneWidget);
    expect(find.text('Approve'), findsOneWidget);

    await tester.tap(find.text('Approve'));
    await tester.pumpAndSettle();
    expect(find.text('Approve AI Recommendation?'), findsOneWidget);
  });

  testWidgets(
      'InstagramConnectScreen warns when personal Instagram account is connected',
      (tester) async {
    final mockIg = MockInstagramRepository();
    when(() => mockIg.fetchConnectedAccounts()).thenAnswer(
      (_) async => const [
        InstagramAccount(
          id: 'ig-1',
          username: 'personal_acct',
          accountType: InstagramAccountType.personal,
          connectionStatus: InstagramConnectionStatus.connected,
        ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          instagramRepositoryProvider.overrideWithValue(mockIg),
        ],
        child: const MaterialApp(home: InstagramConnectScreen()),
      ),
    );

    await tester.pumpAndSettle();
    expect(find.text('@personal_acct'), findsOneWidget);
    expect(
      find.textContaining('Personal Instagram accounts are not supported'),
      findsOneWidget,
    );
  });

  testWidgets('MyMetaAiApp boots to LoginScreen without CircularDependencyError',
      (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MyMetaAiApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
  });
}
