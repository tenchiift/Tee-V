package com.huawei.openalliance.ad.ppskit.activity;

import android.annotation.TargetApi;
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
import androidx.appcompat.widget.q;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public abstract class SafeActivity extends Activity {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f13822a = "SafeActivity";

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        try {
            return super.dispatchKeyEvent(keyEvent);
        } catch (Throwable th2) {
            q.e("dispatchKeyEvent Throwable : ", f13822a, th2);
            return false;
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        try {
            return super.dispatchTouchEvent(motionEvent);
        } catch (Throwable th2) {
            q.e("dispatchTouchEvent Throwable : ", f13822a, th2);
            return false;
        }
    }

    @Override // android.app.Activity
    public <T extends View> T findViewById(int i10) {
        try {
            return (T) getWindow().findViewById(i10);
        } catch (Throwable th2) {
            q.e("findViewById Throwable : ", f13822a, th2);
            return null;
        }
    }

    @Override // android.app.Activity
    public void finish() {
        try {
            super.finish();
        } catch (Throwable th2) {
            lw.c(f13822a, "finish Throwable : ".concat(th2.getClass().getSimpleName()), Boolean.TRUE);
        }
    }

    @Override // android.app.Activity
    public void finishAffinity() {
        try {
            super.finishAffinity();
        } catch (Throwable th2) {
            q.e("finishAffinity: ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    @TargetApi(21)
    public void finishAndRemoveTask() {
        try {
            super.finishAndRemoveTask();
        } catch (Throwable th2) {
            lw.c(f13822a, "finishAndRemoveTask Throwable : ".concat(th2.getClass().getSimpleName()), Boolean.TRUE);
        }
    }

    @Override // android.app.Activity
    public ComponentName getCallingActivity() {
        try {
            return super.getCallingActivity();
        } catch (Throwable th2) {
            q.e("getCallingActivity: ", f13822a, th2);
            return null;
        }
    }

    @Override // android.app.Activity
    public String getCallingPackage() {
        try {
            return super.getCallingPackage();
        } catch (Throwable th2) {
            q.e("getCallingPackage Throwable : ", f13822a, th2);
            return null;
        }
    }

    @Override // android.app.Activity
    public Intent getIntent() {
        try {
            return new SafeIntent(super.getIntent());
        } catch (Throwable th2) {
            lw.c(f13822a, "getIntent: ".concat(th2.getClass().getSimpleName()));
            return new SafeIntent(new Intent());
        }
    }

    @Override // android.app.Activity
    public Uri getReferrer() {
        try {
            return super.getReferrer();
        } catch (Throwable th2) {
            q.e("getReferrer: ", f13822a, th2);
            return null;
        }
    }

    @Override // android.app.Activity, android.view.ContextThemeWrapper, android.content.ContextWrapper, android.content.Context
    public Object getSystemService(String str) {
        try {
            return super.getSystemService(str);
        } catch (Throwable th2) {
            q.e("finishAffinity: ", f13822a, th2);
            return null;
        }
    }

    @Override // android.app.Activity
    public void onActivityResult(int i10, int i11, Intent intent) {
        try {
            super.onActivityResult(i10, i11, new SafeIntent(intent));
        } catch (Throwable th2) {
            q.e("onActivityResult Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        try {
            super.onBackPressed();
        } catch (Throwable th2) {
            q.e("onBackPressed Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        try {
            super.onConfigurationChanged(configuration);
        } catch (Throwable th2) {
            q.e("onConfigurationChanged Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        try {
            super.onCreate(bundle);
        } catch (Throwable th2) {
            q.e("onCreate Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle, PersistableBundle persistableBundle) {
        try {
            super.onCreate(bundle, persistableBundle);
        } catch (Throwable th2) {
            q.e("onCreate Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public CharSequence onCreateDescription() {
        try {
            return super.onCreateDescription();
        } catch (Throwable th2) {
            q.e("onCreateDescription Throwable : ", f13822a, th2);
            return null;
        }
    }

    @Override // android.app.Activity
    public void onDestroy() {
        try {
            super.onDestroy();
        } catch (Throwable th2) {
            q.e("onDestroy Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i10, KeyEvent keyEvent) {
        try {
            return super.onKeyDown(i10, keyEvent);
        } catch (Throwable th2) {
            q.e("onKeyDown Throwable : ", f13822a, th2);
            return false;
        }
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyLongPress(int i10, KeyEvent keyEvent) {
        try {
            return super.onKeyLongPress(i10, keyEvent);
        } catch (Throwable th2) {
            q.e("onKeyLongPress Throwable : ", f13822a, th2);
            return false;
        }
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyMultiple(int i10, int i11, KeyEvent keyEvent) {
        try {
            return super.onKeyMultiple(i10, i11, keyEvent);
        } catch (Throwable th2) {
            q.e("onKeyMultiple Throwable : ", f13822a, th2);
            return false;
        }
    }

    @Override // android.app.Activity
    public boolean onKeyShortcut(int i10, KeyEvent keyEvent) {
        try {
            return super.onKeyShortcut(i10, keyEvent);
        } catch (Throwable th2) {
            q.e("onKeyShortcut Throwable : ", f13822a, th2);
            return false;
        }
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i10, KeyEvent keyEvent) {
        try {
            return super.onKeyUp(i10, keyEvent);
        } catch (Throwable th2) {
            q.e("onKeyUp Throwable : ", f13822a, th2);
            return false;
        }
    }

    @Override // android.app.Activity
    public void onMultiWindowModeChanged(boolean z10, Configuration configuration) {
        try {
            super.onMultiWindowModeChanged(z10, configuration);
        } catch (Throwable th2) {
            q.e("onMultiWindowModeChanged Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public void onNewIntent(Intent intent) {
        try {
            super.onNewIntent(intent);
        } catch (Throwable th2) {
            q.e("onNewIntent Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public void onPause() {
        try {
            super.onPause();
        } catch (Throwable th2) {
            q.e("onPause Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public void onPostCreate(Bundle bundle) {
        try {
            super.onPostCreate(bundle);
        } catch (Throwable th2) {
            q.e("onPostCreate Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public void onPostCreate(Bundle bundle, PersistableBundle persistableBundle) {
        try {
            super.onPostCreate(bundle, persistableBundle);
        } catch (Throwable th2) {
            q.e("onPostCreate Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public void onPostResume() {
        try {
            super.onPostResume();
        } catch (Throwable th2) {
            q.e("onPostResume Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public void onProvideAssistContent(AssistContent assistContent) {
        try {
            super.onProvideAssistContent(assistContent);
        } catch (Throwable th2) {
            q.e("onProvideAssistContent Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public void onProvideAssistData(Bundle bundle) {
        try {
            super.onProvideAssistData(bundle);
        } catch (Throwable th2) {
            q.e("onProvideAssistData Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public Uri onProvideReferrer() {
        try {
            return super.onProvideReferrer();
        } catch (Throwable th2) {
            q.e("onProvideReferrer: ", f13822a, th2);
            return null;
        }
    }

    @Override // android.app.Activity
    public void onRestart() {
        try {
            super.onRestart();
        } catch (Throwable th2) {
            q.e("onRestart Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public void onRestoreInstanceState(Bundle bundle) {
        try {
            super.onRestoreInstanceState(bundle);
        } catch (Throwable th2) {
            q.e("onRestoreInstanceState Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public void onRestoreInstanceState(Bundle bundle, PersistableBundle persistableBundle) {
        try {
            super.onRestoreInstanceState(bundle, persistableBundle);
        } catch (Throwable th2) {
            q.e("onRestoreInstanceState Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public void onResume() {
        try {
            super.onResume();
        } catch (Throwable th2) {
            q.e("onResume Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public void onSaveInstanceState(Bundle bundle) {
        try {
            super.onSaveInstanceState(bundle);
        } catch (Throwable th2) {
            q.e("onSaveInstanceState Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public void onSaveInstanceState(Bundle bundle, PersistableBundle persistableBundle) {
        try {
            super.onSaveInstanceState(bundle, persistableBundle);
        } catch (Throwable th2) {
            q.e("onSaveInstanceState Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public void onStart() {
        try {
            super.onStart();
        } catch (Throwable th2) {
            q.e("onStart Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public void onStateNotSaved() {
        try {
            super.onStateNotSaved();
        } catch (Throwable th2) {
            q.e("onStateNotSaved Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public void onStop() {
        try {
            super.onStop();
        } catch (Throwable th2) {
            q.e("onStop Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public boolean onTouchEvent(MotionEvent motionEvent) {
        try {
            return super.onTouchEvent(motionEvent);
        } catch (Throwable th2) {
            q.e("onKeyShortcut Throwable : ", f13822a, th2);
            return false;
        }
    }

    @Override // android.app.Activity
    public void onUserLeaveHint() {
        try {
            super.onUserLeaveHint();
        } catch (Throwable th2) {
            q.e("onUserLeaveHint Throwable : ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public void recreate() {
        try {
            super.recreate();
        } catch (Throwable th2) {
            q.e("recreate: ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public void setIntent(Intent intent) {
        try {
            super.setIntent(new SafeIntent(intent));
        } catch (Throwable th2) {
            q.e("setIntent: ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public boolean showAssist(Bundle bundle) {
        try {
            return super.showAssist(bundle);
        } catch (Throwable th2) {
            q.e("showAssist Throwable : ", f13822a, th2);
            return false;
        }
    }

    @Override // android.app.Activity, android.content.ContextWrapper, android.content.Context
    public void startActivities(Intent[] intentArr) {
        try {
            super.startActivities(intentArr);
        } catch (Throwable th2) {
            q.e("startActivities: ", f13822a, th2);
        }
    }

    @Override // android.app.Activity, android.content.ContextWrapper, android.content.Context
    public void startActivities(Intent[] intentArr, Bundle bundle) {
        try {
            super.startActivities(intentArr, bundle);
        } catch (Throwable th2) {
            q.e("startActivities: ", f13822a, th2);
        }
    }

    @Override // android.app.Activity, android.content.ContextWrapper, android.content.Context
    public void startActivity(Intent intent) {
        try {
            intent.setClipData(aw.ko);
            super.startActivity(new SafeIntent(intent));
        } catch (Throwable th2) {
            q.e("startActivity: ", f13822a, th2);
        }
    }

    @Override // android.app.Activity, android.content.ContextWrapper, android.content.Context
    public void startActivity(Intent intent, Bundle bundle) {
        try {
            intent.setClipData(aw.ko);
            super.startActivity(new SafeIntent(intent), bundle);
        } catch (Throwable th2) {
            q.e("startActivity: ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public void startActivityForResult(Intent intent, int i10) {
        try {
            intent.setClipData(aw.ko);
            super.startActivityForResult(new SafeIntent(intent), i10);
        } catch (Throwable th2) {
            q.e("startActivity: ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public void startActivityForResult(Intent intent, int i10, Bundle bundle) {
        try {
            intent.setClipData(aw.ko);
            super.startActivityForResult(new SafeIntent(intent), i10, bundle);
        } catch (Throwable th2) {
            q.e("startActivity: ", f13822a, th2);
        }
    }

    @Override // android.app.Activity
    public boolean startActivityIfNeeded(Intent intent, int i10) {
        try {
            return super.startActivityIfNeeded(intent, i10);
        } catch (Throwable th2) {
            q.e("startActivityIfNeeded: ", f13822a, th2);
            return false;
        }
    }

    @Override // android.app.Activity
    public boolean startActivityIfNeeded(Intent intent, int i10, Bundle bundle) {
        try {
            return super.startActivityIfNeeded(intent, i10, bundle);
        } catch (Throwable th2) {
            q.e("startActivityIfNeeded: ", f13822a, th2);
            return false;
        }
    }

    @Override // android.app.Activity
    public boolean startNextMatchingActivity(Intent intent) {
        try {
            return super.startNextMatchingActivity(intent);
        } catch (Throwable th2) {
            q.e("startNextMatchingActivity: ", f13822a, th2);
            return false;
        }
    }

    @Override // android.app.Activity
    public boolean startNextMatchingActivity(Intent intent, Bundle bundle) {
        try {
            return super.startNextMatchingActivity(intent, bundle);
        } catch (Throwable th2) {
            q.e("startNextMatchingActivity: ", f13822a, th2);
            return false;
        }
    }
}
