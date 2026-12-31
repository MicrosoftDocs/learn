In this exercise, you scaffold a Fabric app in your own tenant, add Fabric single sign-on (SSO) sign-in and sign-out controls, and write owner-only data permissions. You then test the permissions against a record that belongs to another user, and confirm that the server denies a request without a session.

You accomplish the following tasks:

- Scaffold a Fabric app, enable its data service, and confirm that sign-in works.
- Add sign-in and sign-out controls that surface errors, and scope allowed redirect origins.
- Write owner-only permissions for a lab entity and test them against a cross-owner record.
- Inspect hosting and anonymous access controls, and verify that a signed-out request is denied.

To complete the exercise, you need a Microsoft Fabric tenant where an administrator enabled the **Fabric Apps** tenant setting, a workspace on a Fabric trial or paid capacity where you have the Contributor, Member, or Admin role, and Node.js 24 installed locally. The exercise takes approximately 27 minutes.

The exercise is self-contained. It creates everything it needs and doesn't depend on other exercises or modules. The instructions are in a GitHub lab repository, so you follow them in a separate browser tab.

> [!div class="nextstepaction"]
> [Launch the exercise](https://microsoftlearning.github.io/mslearn-fabric-apps/Instructions/Labs/03-secure-app-sso-permissions.html)
