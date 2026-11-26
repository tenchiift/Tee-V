package com.huawei.openalliance.ad.ppskit;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.activity.SafeIntent;
import com.huawei.openalliance.ad.ppskit.constant.a;

/* JADX INFO: loaded from: classes3.dex */
public class wf extends BroadcastReceiver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20048a = "HwAccountReceiver";

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        if (intent == null) {
            return;
        }
        try {
            SafeIntent safeIntent = new SafeIntent(intent);
            String action = safeIntent.getAction();
            lw.b(f20048a, "onReceive action: %s", action);
            if (!TextUtils.isEmpty(safeIntent.getPackage())) {
                lw.b(f20048a, "duplicate broadcast to: %s", safeIntent.getPackage());
                return;
            }
            if (!a.f14085a.equalsIgnoreCase(action) && !a.f14086b.equalsIgnoreCase(action)) {
                return;
            }
            xo.b(context.getApplicationContext());
        } catch (Throwable th2) {
            lw.c(f20048a, "onReceive Exception: %s", th2.getClass().getSimpleName());
        }
    }
}
