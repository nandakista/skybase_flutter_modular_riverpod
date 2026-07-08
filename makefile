module:
	sh ./scripts/generate_module.sh

cleanup:
	sh ./scripts/cleanup_space.sh

delete_module:
	sh ./scripts/delete_module.sh

locales:
	sh ./scripts/generate_locales.sh

build_dev:
	melos exec -c 1 --scope="app" -- sh build_pub_ipa_adhoc.sh dev
	melos exec -c 1 --scope="app" -- sh build_pub_apk.sh dev

build_staging:
	melos exec -c 1 --scope="app" -- sh build_pub_ipa_adhoc.sh staging
	melos exec -c 1 --scope="app" -- sh build_pub_apk.sh staging

build_prod:
	melos exec -c 1 --scope="app" -- sh build_pub_ipa_adhoc.sh prod
	melos exec -c 1 --scope="app" -- sh build_pub_apk.sh prod

build_release_ios:
	melos exec -c 1 --scope="app" -- sh build_pub_ios.sh prod

build_release_android:
	melos exec -c 1 --scope="app" -- sh build_pub_aab.sh prod

build_release:
	melos exec -c 1 --scope="app" -- sh build_pub_ios.sh prod
	melos exec -c 1 --scope="app" -- sh build_pub_aab.sh prod

build_release_obfuscate:
	melos exec -c 1 --scope="app" -- sh build_pub_aab.sh prod --obfuscate
	melos exec -c 1 --scope="app" -- sh build_pub_ios.sh prod --obfuscate
