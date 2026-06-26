# Flutter Setting
```bash
# https://velog.io/@okxooxoo/Flutter-Mac%EC%97%90-%EA%B0%9C%EB%B0%9C-%ED%99%98%EA%B2%BD-%EC%84%B8%ED%8C%85%ED%95%98%EA%B8%B0
# https://brew.sh/ko/
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew --version

# flutter install
brew install --cask flutter
flutter doctor

# cocoapods
brew install cocoapods
```

# Flutter Start
```bash
flutter create ProjectName
cd ProjectName
flutter run
```

# Optional
```bash
# 특정 플랫폼만 생성
flutter create --platforms=ios,android my_app

# 조직명(패키지명 생성)
flutter create --org com.example my_app

# 예시
flutter create \
--org com.indextrown \
--platforms=ios,android \
my_app
```

## Study
```bash
https://docs.flutter.dev
https://dart.dev/docs
https://k-in.tistory.com/4
```