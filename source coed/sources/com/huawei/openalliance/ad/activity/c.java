package com.huawei.openalliance.ad.activity;

import android.app.Activity;
import android.app.assist.AssistContent;
import android.content.ComponentName;
import android.content.Intent;
import android.content.res.Configuration;
import android.net.Uri;
import android.os.Bundle;
import android.os.PersistableBundle;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import androidx.appcompat.widget.x;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.constant.w;
import com.huawei.openalliance.ad.utils.SafeIntent;

/* JADX INFO: loaded from: classes3.dex */
public abstract class c extends Activity {
    private static final String Code = "SafeActivity";

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        try {
            return super.dispatchKeyEvent(keyEvent);
        } catch (Throwable th2) {
            x.g("dispatchKeyEvent Throwable : ", Code, th2);
            return false;
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        try {
            return super.dispatchTouchEvent(motionEvent);
        } catch (Throwable th2) {
            x.g("dispatchTouchEvent Throwable : ", Code, th2);
            return false;
        }
    }

    @Override // android.app.Activity
    public <T extends View> T findViewById(int i10) {
        try {
            return (T) getWindow().findViewById(i10);
        } catch (Throwable th2) {
            x.g("findViewById Throwable : ", Code, th2);
            return null;
        }
    }

    @Override // android.app.Activity
    public void finish() {
        try {
            super.finish();
        } catch (Throwable th2) {
            ex.I(Code, "finish Throwable : ".concat(th2.getClass().getSimpleName()), Boolean.TRUE);
        }
    }

    @Override // android.app.Activity
    public void finishAffinity() {
        try {
            super.finishAffinity();
        } catch (Throwable th2) {
            x.g("finishAffinity: ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public ComponentName getCallingActivity() {
        try {
            return super.getCallingActivity();
        } catch (Throwable th2) {
            x.g("getCallingActivity: ", Code, th2);
            return null;
        }
    }

    @Override // android.app.Activity
    public String getCallingPackage() {
        try {
            return super.getCallingPackage();
        } catch (Throwable th2) {
            x.g("getCallingPackage Throwable : ", Code, th2);
            return null;
        }
    }

    @Override // android.app.Activity
    public Intent getIntent() {
        try {
            return new SafeIntent(super.getIntent());
        } catch (Throwable th2) {
            ex.I(Code, "getIntent: ".concat(th2.getClass().getSimpleName()));
            return new SafeIntent(new Intent());
        }
    }

    @Override // android.app.Activity
    public Uri getReferrer() {
        try {
            return super.getReferrer();
        } catch (Throwable th2) {
            x.g("getReferrer: ", Code, th2);
            return null;
        }
    }

    @Override // android.app.Activity, android.view.ContextThemeWrapper, android.content.ContextWrapper, android.content.Context
    public Object getSystemService(String str) {
        try {
            return super.getSystemService(str);
        } catch (Throwable th2) {
            x.g("finishAffinity: ", Code, th2);
            return null;
        }
    }

    @Override // android.app.Activity
    public void onActivityResult(int i10, int i11, Intent intent) {
        try {
            super.onActivityResult(i10, i11, new SafeIntent(intent));
        } catch (Throwable th2) {
            x.g("onActivityResult Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        try {
            super.onBackPressed();
        } catch (Throwable th2) {
            x.g("onBackPressed Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        try {
            super.onConfigurationChanged(configuration);
        } catch (Throwable th2) {
            x.g("onConfigurationChanged Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        try {
            super.onCreate(bundle);
        } catch (Throwable th2) {
            x.g("onCreate Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle, PersistableBundle persistableBundle) {
        try {
            super.onCreate(bundle, persistableBundle);
        } catch (Throwable th2) {
            x.g("onCreate Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public CharSequence onCreateDescription() {
        try {
            return super.onCreateDescription();
        } catch (Throwable th2) {
            x.g("onCreateDescription Throwable : ", Code, th2);
            return null;
        }
    }

    @Override // android.app.Activity
    public void onDestroy() {
        try {
            super.onDestroy();
        } catch (Throwable th2) {
            x.g("onDestroy Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i10, KeyEvent keyEvent) {
        try {
            return super.onKeyDown(i10, keyEvent);
        } catch (Throwable th2) {
            x.g("onKeyDown Throwable : ", Code, th2);
            return false;
        }
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyLongPress(int i10, KeyEvent keyEvent) {
        try {
            return super.onKeyLongPress(i10, keyEvent);
        } catch (Throwable th2) {
            x.g("onKeyLongPress Throwable : ", Code, th2);
            return false;
        }
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyMultiple(int i10, int i11, KeyEvent keyEvent) {
        try {
            return super.onKeyMultiple(i10, i11, keyEvent);
        } catch (Throwable th2) {
            x.g("onKeyMultiple Throwable : ", Code, th2);
            return false;
        }
    }

    @Override // android.app.Activity
    public boolean onKeyShortcut(int i10, KeyEvent keyEvent) {
        try {
            return super.onKeyShortcut(i10, keyEvent);
        } catch (Throwable th2) {
            x.g("onKeyShortcut Throwable : ", Code, th2);
            return false;
        }
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i10, KeyEvent keyEvent) {
        try {
            return super.onKeyUp(i10, keyEvent);
        } catch (Throwable th2) {
            x.g("onKeyUp Throwable : ", Code, th2);
            return false;
        }
    }

    @Override // android.app.Activity
    public void onMultiWindowModeChanged(boolean z10, Configuration configuration) {
        try {
            super.onMultiWindowModeChanged(z10, configuration);
        } catch (Throwable th2) {
            x.g("onMultiWindowModeChanged Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public void onNewIntent(Intent intent) {
        try {
            super.onNewIntent(intent);
        } catch (Throwable th2) {
            x.g("onNewIntent Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public void onPause() {
        try {
            super.onPause();
        } catch (Throwable th2) {
            x.g("onPause Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public void onPostCreate(Bundle bundle) {
        try {
            super.onPostCreate(bundle);
        } catch (Throwable th2) {
            x.g("onPostCreate Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public void onPostCreate(Bundle bundle, PersistableBundle persistableBundle) {
        try {
            super.onPostCreate(bundle, persistableBundle);
        } catch (Throwable th2) {
            x.g("onPostCreate Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public void onPostResume() {
        try {
            super.onPostResume();
        } catch (Throwable th2) {
            x.g("onPostResume Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public void onProvideAssistContent(AssistContent assistContent) {
        try {
            super.onProvideAssistContent(assistContent);
        } catch (Throwable th2) {
            x.g("onProvideAssistContent Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public void onProvideAssistData(Bundle bundle) {
        try {
            super.onProvideAssistData(bundle);
        } catch (Throwable th2) {
            x.g("onProvideAssistData Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public Uri onProvideReferrer() {
        try {
            return super.onProvideReferrer();
        } catch (Throwable th2) {
            x.g("onProvideReferrer: ", Code, th2);
            return null;
        }
    }

    @Override // android.app.Activity
    public void onRestart() {
        try {
            super.onRestart();
        } catch (Throwable th2) {
            x.g("onRestart Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public void onRestoreInstanceState(Bundle bundle) {
        try {
            super.onRestoreInstanceState(bundle);
        } catch (Throwable th2) {
            x.g("onRestoreInstanceState Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public void onRestoreInstanceState(Bundle bundle, PersistableBundle persistableBundle) {
        try {
            super.onRestoreInstanceState(bundle, persistableBundle);
        } catch (Throwable th2) {
            x.g("onRestoreInstanceState Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public void onResume() {
        try {
            super.onResume();
        } catch (Throwable th2) {
            x.g("onResume Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public void onSaveInstanceState(Bundle bundle) {
        try {
            super.onSaveInstanceState(bundle);
        } catch (Throwable th2) {
            x.g("onSaveInstanceState Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public void onSaveInstanceState(Bundle bundle, PersistableBundle persistableBundle) {
        try {
            super.onSaveInstanceState(bundle, persistableBundle);
        } catch (Throwable th2) {
            x.g("onSaveInstanceState Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public void onStart() {
        try {
            super.onStart();
        } catch (Throwable th2) {
            x.g("onStart Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public void onStateNotSaved() {
        try {
            super.onStateNotSaved();
        } catch (Throwable th2) {
            x.g("onStateNotSaved Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public void onStop() {
        try {
            super.onStop();
        } catch (Throwable th2) {
            x.g("onStop Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public boolean onTouchEvent(MotionEvent motionEvent) {
        try {
            return super.onTouchEvent(motionEvent);
        } catch (Throwable th2) {
            x.g("onKeyShortcut Throwable : ", Code, th2);
            return false;
        }
    }

    @Override // android.app.Activity
    public void onUserLeaveHint() {
        try {
            super.onUserLeaveHint();
        } catch (Throwable th2) {
            x.g("onUserLeaveHint Throwable : ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public void recreate() {
        try {
            super.recreate();
        } catch (Throwable th2) {
            x.g("recreate: ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public void setIntent(Intent intent) {
        try {
            super.setIntent(new SafeIntent(intent));
        } catch (Throwable th2) {
            x.g("setIntent: ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public boolean showAssist(Bundle bundle) {
        try {
            return super.showAssist(bundle);
        } catch (Throwable th2) {
            x.g("showAssist Throwable : ", Code, th2);
            return false;
        }
    }

    @Override // android.app.Activity, android.content.ContextWrapper, android.content.Context
    public void startActivities(Intent[] intentArr) {
        try {
            super.startActivities(intentArr);
        } catch (Throwable th2) {
            x.g("startActivities: ", Code, th2);
        }
    }

    @Override // android.app.Activity, android.content.ContextWrapper, android.content.Context
    public void startActivities(Intent[] intentArr, Bundle bundle) {
        try {
            super.startActivities(intentArr, bundle);
        } catch (Throwable th2) {
            x.g("startActivities: ", Code, th2);
        }
    }

    @Override // android.app.Activity, android.content.ContextWrapper, android.content.Context
    public void startActivity(Intent intent) {
        try {
            intent.setClipData(w.cH);
            super.startActivity(new SafeIntent(intent));
        } catch (Throwable th2) {
            x.g("startActivity: ", Code, th2);
        }
    }

    @Override // android.app.Activity, android.content.ContextWrapper, android.content.Context
    public void startActivity(Intent intent, Bundle bundle) {
        try {
            intent.setClipData(w.cH);
            super.startActivity(new SafeIntent(intent), bundle);
        } catch (Throwable th2) {
            x.g("startActivity: ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public void startActivityForResult(Intent intent, int i10) {
        try {
            intent.setClipData(w.cH);
            super.startActivityForResult(new SafeIntent(intent), i10);
        } catch (Throwable th2) {
            x.g("startActivity: ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public void startActivityForResult(Intent intent, int i10, Bundle bundle) {
        try {
            intent.setClipData(w.cH);
            super.startActivityForResult(new SafeIntent(intent), i10, bundle);
        } catch (Throwable th2) {
            x.g("startActivity: ", Code, th2);
        }
    }

    @Override // android.app.Activity
    public boolean startActivityIfNeeded(Intent intent, int i10) {
        try {
            return super.startActivityIfNeeded(intent, i10);
        } catch (Throwable th2) {
            x.g("startActivityIfNeeded: ", Code, th2);
            return false;
        }
    }

    @Override // android.app.Activity
    public boolean startActivityIfNeeded(Intent intent, int i10, Bundle bundle) {
        try {
            return super.startActivityIfNeeded(intent, i10, bundle);
        } catch (Throwable th2) {
            x.g("startActivityIfNeeded: ", Code, th2);
            return false;
        }
    }

    @Override // android.app.Activity
    public boolean startNextMatchingActivity(Intent intent) {
        try {
            return super.startNextMatchingActivity(intent);
        } catch (Throwable th2) {
            x.g("startNextMatchingActivity: ", Code, th2);
            return false;
        }
    }

    @Override // android.app.Activity
    public boolean startNextMatchingActivity(Intent intent, Bundle bundle) {
        try {
            return super.startNextMatchingActivity(intent, bundle);
        } catch (Throwable th2) {
            x.g("startNextMatchingActivity: ", Code, th2);
            return false;
        }
    }
}
