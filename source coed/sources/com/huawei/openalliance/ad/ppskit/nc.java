package com.huawei.openalliance.ad.ppskit;

import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class nc {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Map<String, String> f17046a = new HashMap();

    private String c(String str) {
        return str.toLowerCase(Locale.ENGLISH);
    }

    public Iterable<? extends String> a() {
        return this.f17046a.keySet();
    }

    public String a(String str) {
        if (str != null) {
            return this.f17046a.get(c(str));
        }
        return null;
    }

    public void a(String str, String str2) {
        if (str == null || str2 == null) {
            return;
        }
        this.f17046a.put(c(str), str2);
    }

    public void b(String str) {
        if (str != null) {
            this.f17046a.remove(c(str));
        }
    }
}
