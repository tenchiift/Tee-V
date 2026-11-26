package com.huawei.openalliance.ad.activity;

import android.app.ActivityManager;
import android.content.ClipData;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.constant.w;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;

/* JADX INFO: loaded from: classes3.dex */
public class PPSLauncherActivity extends c {
    public static final String Code = "69";
    private static final String V = "PPSLauncherActivity";

    private void Code() {
        com.huawei.openalliance.ad.download.app.c.Code(this, "69", (AdContentData) null, (RemoteCallResultCallback) null, (Class) null);
    }

    public boolean Code(Context context) {
        for (ActivityManager.RunningTaskInfo runningTaskInfo : ((ActivityManager) context.getSystemService("activity")).getRunningTasks(10)) {
            if (runningTaskInfo.topActivity.getClassName().equalsIgnoreCase(PPSLauncherActivity.class.getName()) && runningTaskInfo.numActivities < 2) {
                return false;
            }
            if (runningTaskInfo.topActivity.getPackageName().equals(context.getPackageName())) {
                return true;
            }
        }
        return false;
    }

    @Override // com.huawei.openalliance.ad.activity.c, android.app.Activity
    public void onCreate(Bundle bundle) {
        Intent launchIntentForPackage;
        ClipData clipData;
        try {
            try {
                super.onCreate(bundle);
                if (Code(this)) {
                    ex.V(V, "app is active.");
                    launchIntentForPackage = new Intent();
                    launchIntentForPackage.setComponent(new ComponentName(getPackageName(), PPSBridgeActivity.class.getName()));
                    launchIntentForPackage.setFlags(268435456);
                    clipData = w.cH;
                } else {
                    ex.V(V, " app is not active. start launch app");
                    launchIntentForPackage = getPackageManager().getLaunchIntentForPackage(getPackageName());
                    clipData = w.cH;
                }
                launchIntentForPackage.setClipData(clipData);
                startActivity(launchIntentForPackage);
                Code();
                finish();
            } catch (Throwable th2) {
                try {
                    ex.V(V, "intent is not supported:".concat(th2.getClass().getName()));
                    finish();
                } catch (Throwable th3) {
                    try {
                        finish();
                    } catch (Throwable th4) {
                        ex.V(V, "finish activity error:".concat(th4.getClass().getName()));
                    }
                    throw th3;
                }
            }
        } catch (Throwable th5) {
            ex.V(V, "finish activity error:".concat(th5.getClass().getName()));
        }
    }
}
