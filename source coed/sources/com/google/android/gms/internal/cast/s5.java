package com.google.android.gms.internal.cast;

import android.content.Context;
import com.google.android.gms.cast.framework.CastOptions;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class s5 extends j7.i {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final CastOptions f11168d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final g f11169e;

    /* JADX WARN: Illegal instructions before constructor call */
    public s5(Context context, CastOptions castOptions, g gVar) {
        String strA;
        ArrayList arrayList = castOptions.f10515b;
        String str = castOptions.f10514a;
        if (!DesugarCollections.unmodifiableList(arrayList).isEmpty()) {
            List listUnmodifiableList = DesugarCollections.unmodifiableList(castOptions.f10515b);
            if (str == null) {
                throw new IllegalArgumentException("applicationId cannot be null");
            }
            if (listUnmodifiableList == null) {
                throw new IllegalArgumentException("namespaces cannot be null");
            }
            strA = i7.b.a(str, listUnmodifiableList);
        } else {
            if (str == null) {
                throw new IllegalArgumentException("applicationId cannot be null");
            }
            strA = i7.b.a(str, null);
        }
        super(context, strA);
        this.f11168d = castOptions;
        this.f11169e = gVar;
    }

    @Override // j7.i
    public final j7.c a(String str) {
        return new j7.c(this.f25604a, this.f25605b, str, this.f11168d, new l7.i(this.f25604a, this.f11168d, this.f11169e));
    }

    @Override // j7.i
    public final boolean b() {
        return this.f11168d.f10518e;
    }
}
