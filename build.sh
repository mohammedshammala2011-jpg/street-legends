#!/bin/bash
set -e
mkdir -p app/www && cp index.html three.min.js app/www/ && cd app
echo '{"name":"street-legends","version":"1.0.0","private":true}' > package.json
echo '{"appId":"com.streetlegends.game","appName":"STREET LEGENDS","webDir":"www"}' > capacitor.config.json
npm install @capacitor/core@6 @capacitor/cli@6 @capacitor/android@6
npx cap add android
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
