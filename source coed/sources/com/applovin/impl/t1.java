package com.applovin.impl;

import j$.util.Objects;
import java.util.Map;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public class t1 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final String f8594b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Map f8595c;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final String f8593a = UUID.randomUUID().toString();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final long f8596d = System.currentTimeMillis();

    public t1(String str, Map map) {
        this.f8594b = str;
        this.f8595c = map;
    }

    public long a() {
        return this.f8596d;
    }

    public String b() {
        return this.f8593a;
    }

    public String c() {
        return this.f8594b;
    }

    public Map d() {
        return this.f8595c;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        t1 t1Var = (t1) obj;
        if (this.f8596d == t1Var.f8596d && Objects.equals(this.f8594b, t1Var.f8594b) && Objects.equals(this.f8595c, t1Var.f8595c)) {
            return Objects.equals(this.f8593a, t1Var.f8593a);
        }
        return false;
    }

    public int hashCode() {
        String str = this.f8594b;
        int iHashCode = (str != null ? str.hashCode() : 0) * 31;
        Map map = this.f8595c;
        int iHashCode2 = (iHashCode + (map != null ? map.hashCode() : 0)) * 31;
        long j = this.f8596d;
        int i10 = (iHashCode2 + ((int) (j ^ (j >>> 32)))) * 31;
        String str2 = this.f8593a;
        return i10 + (str2 != null ? str2.hashCode() : 0);
    }

    public String toString() {
        return "Event{name='" + this.f8594b + "', id='" + this.f8593a + "', creationTimestampMillis=" + this.f8596d + ", parameters=" + this.f8595c + '}';
    }
}
