.PHONY: test test-ios test-android

test: test-ios test-android

test-ios:
	cd example && flutter build ios --simulator --debug --config-only
	@DEST_ID=$$(xcrun simctl list devices available | grep iPhone | tail -1 | grep -oE '[0-9A-F-]{36}'); \
	if [ -z "$$DEST_ID" ]; then echo "No iPhone simulator found"; exit 1; fi; \
	echo "Using Simulator: $$DEST_ID"; \
	xcodebuild -quiet \
		-workspace example/ios/Runner.xcworkspace \
		-scheme Runner \
		-sdk iphonesimulator \
		-destination "platform=iOS Simulator,id=$$DEST_ID" \
		test

test-android:
	cd example && flutter build apk --config-only
	cd example/android && ./gradlew :abrevva:testDebugUnitTest
