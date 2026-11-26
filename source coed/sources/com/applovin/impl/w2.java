package com.applovin.impl;

import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class w2 implements Comparable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final String f8804a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final String f8805b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final boolean f8806c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final g3 f8807d;

    public w2(String str, String str2, boolean z10, g3 g3Var) {
        this.f8804a = str;
        this.f8805b = str2;
        this.f8806c = z10;
        this.f8807d = g3Var;
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(w2 w2Var) {
        return this.f8805b.compareToIgnoreCase(w2Var.f8805b);
    }

    public String a() {
        return this.f8805b;
    }

    public List b() {
        List listL = this.f8807d.l();
        return (listL == null || listL.isEmpty()) ? Collections.singletonList(this.f8804a) : listL;
    }

    public String c() {
        return this.f8804a;
    }

    public g3 d() {
        return this.f8807d;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            w2 w2Var = (w2) obj;
            String str = this.f8804a;
            if (str == null ? w2Var.f8804a != null : !str.equals(w2Var.f8804a)) {
                return false;
            }
            String str2 = this.f8805b;
            if (str2 == null ? w2Var.f8805b != null : !str2.equals(w2Var.f8805b)) {
                return false;
            }
            if (this.f8806c == w2Var.f8806c) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        String str = this.f8804a;
        int iHashCode = (str != null ? str.hashCode() : 0) * 31;
        String str2 = this.f8805b;
        return ((iHashCode + (str2 != null ? str2.hashCode() : 0)) * 31) + (this.f8806c ? 1 : 0);
    }
}
