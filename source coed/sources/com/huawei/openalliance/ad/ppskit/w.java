package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import android.view.View;
import com.huawei.openalliance.ad.ppskit.utils.dh;

/* JADX INFO: loaded from: classes3.dex */
public class w implements aj {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f20017c = "BaseDeviceImpl";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected Context f20018a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected com.huawei.openalliance.ad.ppskit.utils.cp f20019b;

    public w(Context context) {
        Context applicationContext = context.getApplicationContext();
        this.f20018a = applicationContext;
        this.f20019b = com.huawei.openalliance.ad.ppskit.utils.cp.a(applicationContext);
    }

    @Override // com.huawei.openalliance.ad.ppskit.aj
    public int a(View view) {
        return 0;
    }

    @Override // com.huawei.openalliance.ad.ppskit.aj
    public boolean a() {
        return true;
    }

    @Override // com.huawei.openalliance.ad.ppskit.aj
    public boolean a(Context context) {
        return false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.aj
    public boolean a(String str) {
        try {
            Class.forName(str);
            return true;
        } catch (Throwable unused) {
            lw.c(f20017c, "check widget available error");
            return false;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.aj
    public String b() {
        String strA = dh.a("ro.build.huawei.display.id");
        return TextUtils.isEmpty(strA) ? Build.DISPLAY : strA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.aj
    public boolean c() {
        return true;
    }

    @Override // com.huawei.openalliance.ad.ppskit.aj
    public String d() {
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.aj
    public String e() {
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.aj
    public boolean f() {
        return false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.aj
    public Integer g() {
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.aj
    public String h() {
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.aj
    public boolean i() {
        return true;
    }

    @Override // com.huawei.openalliance.ad.ppskit.aj
    public String j() {
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.aj
    public String k() {
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.aj
    public boolean l() {
        return false;
    }
}
