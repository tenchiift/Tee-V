package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.text.TextUtils;
import android.webkit.JavascriptInterface;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public class bc {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18378a = "com.huawei.openalliance.ad.ppskit.utils.bc";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f18379b = 1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f18380c = 2;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Context f18381d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final AppInfo f18382e;

    public bc(Context context, AppInfo appInfo) {
        this.f18381d = context;
        this.f18382e = appInfo;
    }

    private void a() {
        String str = f18378a;
        lw.b(str, "load privacyUrl start.");
        AppInfo appInfo = this.f18382e;
        if (appInfo == null || TextUtils.isEmpty(appInfo.M())) {
            lw.b(str, "load privacy url is empty.");
        } else {
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.bc.1
                @Override // java.lang.Runnable
                public void run() {
                    ay.a(bc.this.f18381d, bc.this.f18382e.M());
                }
            });
        }
    }

    private void b() {
        String str = f18378a;
        lw.b(str, "load permissionUrl start.");
        AppInfo appInfo = this.f18382e;
        if (appInfo == null || TextUtils.isEmpty(appInfo.N())) {
            lw.b(str, "load permission url is empty.");
        } else {
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.bc.2
                @Override // java.lang.Runnable
                public void run() {
                    ay.a(bc.this.f18381d, bc.this.f18382e.N());
                }
            });
        }
    }

    @JavascriptInterface
    public void showPageDetail(int i10) {
        lw.b(f18378a, "show page details type:" + i10);
        if (i10 == 1) {
            a();
        } else {
            if (i10 != 2) {
                return;
            }
            b();
        }
    }
}
