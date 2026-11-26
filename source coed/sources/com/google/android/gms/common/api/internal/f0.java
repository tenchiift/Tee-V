package com.google.android.gms.common.api.internal;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import com.huawei.openalliance.ad.ppskit.constant.aw;

/* JADX INFO: loaded from: classes.dex */
public final class f0 extends BroadcastReceiver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Context f10730a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final cd.b0 f10731b;

    public f0(cd.b0 b0Var) {
        this.f10731b = b0Var;
    }

    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        Uri data = intent.getData();
        if (aw.gJ.equals(data != null ? data.getSchemeSpecificPart() : null)) {
            Object obj = this.f10731b.f5620b;
            throw null;
        }
    }
}
