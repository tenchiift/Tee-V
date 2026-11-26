package com.google.android.gms.common.api.internal;

/* JADX INFO: loaded from: classes.dex */
public final class h<L> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public volatile a<L> f10736a;

    public static final class a<L> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final L f10737a;

        /* JADX WARN: Multi-variable type inference failed */
        public a(Object obj) {
            this.f10737a = obj;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof a) && this.f10737a == ((a) obj).f10737a;
        }

        public final int hashCode() {
            return (System.identityHashCode(this.f10737a) * 31) + 1520230490;
        }
    }
}
