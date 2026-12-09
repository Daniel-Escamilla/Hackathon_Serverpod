import 'package:hackathon_serverpod_server/src/auth/account_endpoint.dart';
import 'package:hackathon_serverpod_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given the account endpoint', (sessionBuilder, endpoints) {
    final session = sessionBuilder.build();

    TestSessionBuilder sessionOf(UuidValue authUserId) =>
        sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            authUserId.uuid,
            {},
          ),
        );

    group('when an admin with a home deletes their account', () {
      late UuidValue alice;
      late UuidValue bob;
      late Group home;
      late GroupMember aliceMember;
      late GroupMember bobMember;

      setUp(() async {
        alice = (await AuthUser.db.insertRow(
          session,
          AuthUser(scopeNames: {}),
        )).id!;
        bob = (await AuthUser.db.insertRow(
          session,
          AuthUser(scopeNames: {}),
        )).id!;
        await EmailAccount.db.insertRow(
          session,
          EmailAccount(
            authUserId: alice,
            email: 'alice@example.com',
            passwordHash: 'unused',
          ),
        );
        home = await endpoints.group.createGroup(
          sessionOf(alice),
          'Piso',
          GroupType.sharedFlat,
          displayName: 'Alice',
        );
        bobMember = await endpoints.group.joinGroup(
          sessionOf(bob),
          home.inviteCode,
          displayName: 'Bob',
        );
        aliceMember = (await GroupMember.db.findFirstRow(
          session,
          where: (t) => t.authUserId.equals(alice),
        ))!;
      });

      test('then the auth user and its email account are gone', () async {
        await endpoints.account.deleteAccount(sessionOf(alice));

        expect(await AuthUser.db.findById(session, alice), isNull);
        expect(
          await EmailAccount.db.findFirstRow(
            session,
            where: (t) => t.email.equals('alice@example.com'),
          ),
          isNull,
        );
      });

      test('then the membership stays, left and nameless', () async {
        await endpoints.account.deleteAccount(sessionOf(alice));

        final row = await GroupMember.db.findById(session, aliceMember.id!);
        expect(row, isNotNull);
        expect(row!.leftAt, isNotNull);
        expect(row.displayName, deletedMemberName);
        expect(row.avatarEmoji, isNull);
        expect(row.authUserId, isNot(alice));
      });

      test('then the admin role passes to the next member', () async {
        await endpoints.account.deleteAccount(sessionOf(alice));

        final next = await GroupMember.db.findById(session, bobMember.id!);
        expect(next!.role, GroupMemberRole.admin);
      });
    });

    test('then a user without a home can delete their account too', () async {
      final carol = (await AuthUser.db.insertRow(
        session,
        AuthUser(scopeNames: {}),
      )).id!;

      await endpoints.account.deleteAccount(sessionOf(carol));

      expect(await AuthUser.db.findById(session, carol), isNull);
    });
  });
}
