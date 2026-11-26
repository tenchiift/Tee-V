package com.huawei.hms.framework.common.hianalytics;

import java.util.LinkedHashMap;

/* JADX INFO: loaded from: classes3.dex */
public class LinkedHashMapPack {
    private LinkedHashMap<String, String> map = new LinkedHashMap<>();

    public LinkedHashMap<String, String> getAll() {
        return this.map;
    }

    public LinkedHashMapPack put(String str, long j) {
        if (str != null) {
            this.map.put(str, "" + j);
        }
        return this;
    }

    public LinkedHashMapPack put(String str, String str2) {
        if (str != null && str2 != null) {
            this.map.put(str, str2);
        }
        return this;
    }

    public LinkedHashMapPack put(String str, boolean z10) {
        if (str != null) {
            if (z10) {
                this.map.put(str, "1");
                return this;
            }
            this.map.put(str, "0");
        }
        return this;
    }

    public LinkedHashMapPack putIfNotDefault(String str, long j, long j10) {
        return j == j10 ? this : put(str, j);
    }
}
