package com.google.android.gms.common.api.internal;

import com.google.android.gms.common.Feature;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class b0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a<?> f10698a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Feature f10699b;

    public /* synthetic */ b0(a aVar, Feature feature) {
        this.f10698a = aVar;
        this.f10699b = feature;
    }

    public final boolean equals(Object obj) {
        if (obj != null && (obj instanceof b0)) {
            b0 b0Var = (b0) obj;
            if (t7.f.a(this.f10698a, b0Var.f10698a) && t7.f.a(this.f10699b, b0Var.f10699b)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f10698a, this.f10699b});
    }

    public final String toString() {
        t7.f.a aVar = new t7.f.a(this);
        aVar.a(this.f10698a, "key");
        aVar.a(this.f10699b, "feature");
        return aVar.toString();
    }
}
