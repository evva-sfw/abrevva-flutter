test:
	$(MAKE) test-ios
	$(MAKE) test-android

test-ios:
    cd example && flutter build ios --simulator --debug --config-only; \
	DEST_ID=$$(xcrun simctl list devices available | grep iPhone | tail -1 | grep -oE '[0-9A-F-]{36}'); \
	echo "Using Simulator: $$DEST_ID"; \
	xcodebuild -quiet \
        -workspace example/ios/Runner.xcworkspace \
        -scheme Runner \
        -sdk iphonesimulator \
        -destination "platform=iOS Simulator,id=$$DEST_ID" \
        test || exit 1;

test-android:
	cd example/android; \
	./gradlew :abrevva:testDebugUnitTest || exit 1;
