package com.huawei.openalliance.ad.ppskit.beans.metadata;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.utils.n;

/* JADX INFO: loaded from: classes3.dex */
public class AdditionalInfo {
    private String appPkg;
    private String channelInfo;
    private String versionCode;

    public AdditionalInfo() {
    }

    public AdditionalInfo(Context context, String str, String str2) {
        this.appPkg = str;
        this.versionCode = n.f(context, str);
        this.channelInfo = str2;
    }

    public String a() {
        return this.appPkg;
    }

    public void a(String str) {
        this.appPkg = str;
    }

    public String b() {
        return this.versionCode;
    }

    public void b(String str) {
        this.versionCode = str;
    }

    public String c() {
        return this.channelInfo;
    }

    public void c(String str) {
        this.channelInfo = str;
    }
}
