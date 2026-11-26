package com.google.android.gms.common.api.internal;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f10676a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final r7.a<O> f10677b;

    /* JADX INFO: Incorrect field signature: TO; */
    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final r7.a.c f10678c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f10679d;

    /* JADX WARN: Incorrect types in method signature: (Lr7/a<TO;>;TO;Ljava/lang/String;)V */
    public a(r7.a aVar, r7.a.c cVar, String str) {
        this.f10677b = aVar;
        this.f10678c = cVar;
        this.f10679d = str;
        this.f10676a = Arrays.hashCode(new Object[]{aVar, cVar, str});
    }

    public final boolean equals(Object obj) {
        if (obj == null) {
            return false;
        }
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof a)) {
            return false;
        }
        a aVar = (a) obj;
        return t7.f.a(this.f10677b, aVar.f10677b) && t7.f.a(this.f10678c, aVar.f10678c) && t7.f.a(this.f10679d, aVar.f10679d);
    }

    public final int hashCode() {
        return this.f10676a;
    }
}
