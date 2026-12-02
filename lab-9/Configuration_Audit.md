# Lab 9: Project Configuration Audit

## Objective
Understand the important configuration settings of an iOS application and document how they affect building and distribution.

## 1. Project and Target

In Xcode:
1. Open the iOS project.
2. Select the project in the Project Navigator.
3. Inspect PROJECT and TARGETS.
4. Select the application target.
5. Open the General and Build Settings tabs.

### Project versus Target
- Project: Contains shared build settings and project-level organization.
- Target: Defines a specific product to build, such as the iOS application.
- Build configuration: Defines settings for a build variant, commonly Debug or Release.

## 2. Configuration audit

Record the actual values from your Xcode project.

| Setting | Purpose | Actual project value |
|---|---|---|
| Product Name | Application product name | Record from Xcode |
| Bundle Identifier | Unique application identifier | Record from Xcode |
| Version | User-facing app version | Record from Xcode |
| Build | Internal build number | Record from Xcode |
| Deployment Target | Minimum supported iOS version | Record from Xcode |
| Team | Signing development team | Record from Xcode |
| Signing Certificate | Certificate used for signing | Record from Xcode |
| Supported Orientations | Supported device orientations | Record from Xcode |
| Device Family | Supported device types | Record from Xcode |

Do not invent project values. Complete the final column after inspecting your own Xcode target.

## 3. Info configuration

The target's Info settings contain application metadata and supported configuration values.

Inspect:
- Display name
- Bundle name
- Supported interface orientations
- Required device capabilities
- Privacy usage descriptions, if applicable

## 4. Privacy and permissions

This lab's sample feature does not request sensitive device permissions.

If a future feature requires camera, location, microphone, or photo-library access:
1. Add only the permission that the feature actually needs.
2. Add a clear purpose description in the target's Info settings.
3. Request access at the appropriate time.
4. Handle denied or restricted access gracefully.
5. Never assume permission will be granted.

## 5. Debug and Release

### Debug
- Used during development.
- Supports debugging and diagnostic information.
- May include additional logging.

### Release
- Used for distribution.
- Should use production configuration.
- Should not expose debug information or secrets.

## 6. Signing and security checklist

- Never commit private signing keys.
- Never commit certificates containing private material.
- Never store passwords or API secrets in source code.
- Use appropriate signing settings for the development environment.
- Review entitlements before distribution.

## 7. Audit evidence

Capture screenshots from Xcode showing:
1. Project and target list.
2. General tab with bundle identifier and version.
3. Deployment target.
4. Signing and capabilities.
5. Supported orientations or Info settings.

## 8. Final audit result

Complete this section after inspecting the actual project:

- Project opened successfully: Pending
- Application target identified: Pending
- Bundle identifier recorded: Pending
- Version and build recorded: Pending
- Deployment target recorded: Pending
- Signing settings inspected: Pending
- Orientation settings inspected: Pending
- Privacy settings reviewed: Pending

## Conclusion
Project configuration controls how an iOS application is identified, built, signed, and distributed. Correct configuration helps prevent build and deployment problems.
