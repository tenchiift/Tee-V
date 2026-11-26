package com.huawei.openalliance.ad.ppskit.beans.metadata;

import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class DeviceExt {
    private List<String> aVideoCodec;
    private String bootMark;
    private String updateMark;

    public List<String> a() {
        return this.aVideoCodec;
    }

    public void a(String str) {
        this.bootMark = str;
    }

    public void a(List<String> list) {
        this.aVideoCodec = list;
    }

    public String b() {
        return this.bootMark;
    }

    public void b(String str) {
        this.updateMark = str;
    }

    public String c() {
        return this.updateMark;
    }
}
