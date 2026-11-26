package com.google.android.gms.common.api.internal;

import com.google.android.gms.common.Feature;
import com.google.android.gms.tasks.TaskCompletionSource;

/* JADX INFO: loaded from: classes.dex */
public abstract class m<A, ResultT> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Feature[] f10760a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f10761b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f10762c;

    public static class a<A, ResultT> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public l<A, TaskCompletionSource<ResultT>> f10763a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f10764b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Feature[] f10765c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f10766d;

        public final r0 a() {
            if (this.f10763a != null) {
                return new r0(this, this.f10765c, this.f10764b, this.f10766d);
            }
            throw new IllegalArgumentException("execute parameter required");
        }
    }

    public m(Feature[] featureArr, boolean z10, int i10) {
        this.f10760a = featureArr;
        boolean z11 = false;
        if (featureArr != null && z10) {
            z11 = true;
        }
        this.f10761b = z11;
        this.f10762c = i10;
    }

    public static <A, ResultT> a<A, ResultT> a() {
        a<A, ResultT> aVar = new a<>();
        aVar.f10764b = true;
        aVar.f10766d = 0;
        return aVar;
    }
}
