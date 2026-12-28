#!/bin/bash
set -e
# fixed signing key so updates install over the old app
mkdir -p ~/.android && echo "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" | base64 -d > ~/.android/debug.keystore
mkdir -p app/www && cp index.html three.min.js app/www/ && cd app
echo '{"name":"street-legends","version":"1.0.0","private":true}' > package.json
echo '{"appId":"com.streetlegends.game","appName":"STREET LEGENDS","webDir":"www"}' > capacitor.config.json
npm install @capacitor/core@6 @capacitor/cli@6 @capacitor/android@6
npx cap add android
cp ~/.android/debug.keystore android/app/fixed.keystore
echo "android { signingConfigs { debug { storeFile file('fixed.keystore'); storePassword 'android'; keyAlias 'androiddebugkey'; keyPassword 'android' } } }" >> android/app/build.gradle
R=android/app/src/main/res
M=android/app/src/main/AndroidManifest.xml
sed -i 's|<activity|<activity android:screenOrientation="sensorLandscape"|' $M
sed -i 's|android:icon="[^"]*"|android:icon="@drawable/ic_app"|;s|android:roundIcon="[^"]*"|android:roundIcon="@drawable/ic_app"|' $M
mkdir -p $R/drawable
cat > $R/drawable/ic_app.xml <<'X'
<vector xmlns:android="http://schemas.android.com/apk/res/android" android:width="108dp" android:height="108dp" android:viewportWidth="108" android:viewportHeight="108">
 <path android:fillColor="#17233B" android:pathData="M0,0h108v108H0z"/>
 <path android:fillColor="#E8412C" android:pathData="M18,64 L26,52 L42,50 L52,40 L72,40 L82,52 L92,56 L92,66 L18,68 Z"/>
 <path android:fillColor="#FFD23F" android:pathData="M28,66a9,9 0,1 0,18 0a9,9 0,1 0,-18 0 M66,66a9,9 0,1 0,18 0a9,9 0,1 0,-18 0"/>
</vector>
X
find $R -name splash.png -delete
cat > $R/drawable/splash.xml <<'X'
<layer-list xmlns:android="http://schemas.android.com/apk/res/android">
 <item><color android:color="#17233B"/></item>
 <item android:gravity="center" android:width="160dp" android:height="160dp" android:drawable="@drawable/ic_app"/>
</layer-list>
X
cat > android/app/src/main/java/com/streetlegends/game/MainActivity.java <<'X'
package com.streetlegends.game;
import android.os.Bundle;
import android.view.View;
import android.view.WindowManager;
import com.getcapacitor.BridgeActivity;
public class MainActivity extends BridgeActivity {
  @Override public void onCreate(Bundle b) {
    super.onCreate(b);
    getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
  }
  @Override public void onWindowFocusChanged(boolean f) {
    super.onWindowFocusChanged(f);
    if (f) getWindow().getDecorView().setSystemUiVisibility(View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY
      | View.SYSTEM_UI_FLAG_FULLSCREEN | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
      | View.SYSTEM_UI_FLAG_LAYOUT_STABLE | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION);
  }
  @Override public void onBackPressed() { moveTaskToBack(true); }
}
X
