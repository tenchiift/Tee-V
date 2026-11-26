package com.huawei.openalliance.ad.ppskit.beans.metadata;

import android.text.TextUtils;

/* JADX INFO: loaded from: classes3.dex */
public class InnerPackageInfo {
    private String packageName;
    private String versionName;

    public InnerPackageInfo() {
    }

    public InnerPackageInfo(String str, String str2) {
        this.packageName = str;
        this.versionName = str2;
    }

    public String a() {
        return this.packageName;
    }

    public void a(String str) {
        this.packageName = str;
    }

    public String b() {
        return this.versionName;
    }

    public void b(String str) {
        this.versionName = str;
    }

    public boolean equals(Object obj) {
        if (obj instanceof InnerPackageInfo) {
            InnerPackageInfo innerPackageInfo = (InnerPackageInfo) obj;
            if (!TextUtils.isEmpty(this.packageName) && this.packageName.equals(innerPackageInfo.packageName)) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        String str = this.packageName;
        if (str != null) {
            return str.hashCode();
        }
        return -1;
    }
}
