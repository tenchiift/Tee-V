package com.huawei.openalliance.ad.ppskit.beans.inner;

import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class MgtApkInfo {
    private List<String> certSign;
    private String packageName;

    public String a() {
        return this.packageName;
    }

    public void a(String str) {
        this.packageName = str;
    }

    public void a(List<String> list) {
        this.certSign = new ArrayList(list);
    }

    public List<String> b() {
        return this.certSign;
    }
}
