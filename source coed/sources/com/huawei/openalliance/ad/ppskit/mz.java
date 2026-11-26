package com.huawei.openalliance.ad.ppskit;

import com.huawei.hms.app.CoreApplication;
import com.huawei.openalliance.ad.ppskit.utils.de;

/* JADX INFO: loaded from: classes3.dex */
public class mz {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17038a = "mz";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private String f17039b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private ml f17040c;

    public mz(String str, ml mlVar) {
        this.f17039b = str;
        this.f17040c = mlVar;
    }

    public boolean a(String str, String str2) {
        if (de.a(this.f17039b) || com.huawei.openalliance.ad.ppskit.utils.dr.a(CoreApplication.getCoreBaseContext(), str2, this.f17039b)) {
            return true;
        }
        lw.b(f17038a, "check sha256 failed! file path is : " + str2);
        this.f17040c.c(str);
        return false;
    }
}
