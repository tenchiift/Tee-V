package com.huawei.openalliance.ad.ppskit.db.bean;

import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class MgtCertRecord extends a {
    public static final String APP_PACKAGE_NAME = "appPkgName";
    public static final String CERT_SIGN = "certSign";
    private String appPkgName;
    private List<String> certSign;

    public MgtCertRecord() {
    }

    public MgtCertRecord(String str, List<String> list) {
        this.appPkgName = str;
        this.certSign = list;
    }

    public String a() {
        return this.appPkgName;
    }

    public void a(String str) {
        this.appPkgName = str;
    }

    public void a(List<String> list) {
        this.certSign = list;
    }

    public List<String> b() {
        return this.certSign;
    }

    public String toString() {
        return "MgtCertRecord{appPkgName='" + this.appPkgName + "', certSign='" + Arrays.toString(this.certSign.toArray()) + "'}";
    }
}
