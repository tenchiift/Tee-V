package vd;

import java.util.ArrayList;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f35428a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f35429b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final z f35430c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Long f35431d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Long f35432e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Long f35433f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Long f35434g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Map<vc.c<?>, Object> f35435h;

    public /* synthetic */ k(boolean z10, boolean z11, z zVar, Long l10, Long l11, Long l12, Long l13) {
        this(z10, z11, zVar, l10, l11, l12, l13, dc.v.f21756a);
    }

    public k(boolean z10, boolean z11, z zVar, Long l10, Long l11, Long l12, Long l13, Map<vc.c<?>, ? extends Object> map) {
        this.f35428a = z10;
        this.f35429b = z11;
        this.f35430c = zVar;
        this.f35431d = l10;
        this.f35432e = l11;
        this.f35433f = l12;
        this.f35434g = l13;
        this.f35435h = dc.b0.o(map);
    }

    public final String toString() {
        ArrayList arrayList = new ArrayList();
        if (this.f35428a) {
            arrayList.add("isRegularFile");
        }
        if (this.f35429b) {
            arrayList.add("isDirectory");
        }
        Long l10 = this.f35431d;
        if (l10 != null) {
            arrayList.add("byteCount=" + l10);
        }
        Long l11 = this.f35432e;
        if (l11 != null) {
            arrayList.add("createdAt=" + l11);
        }
        Long l12 = this.f35433f;
        if (l12 != null) {
            arrayList.add("lastModifiedAt=" + l12);
        }
        Long l13 = this.f35434g;
        if (l13 != null) {
            arrayList.add("lastAccessedAt=" + l13);
        }
        Map<vc.c<?>, Object> map = this.f35435h;
        if (!map.isEmpty()) {
            arrayList.add("extras=" + map);
        }
        return dc.s.h0(arrayList, ", ", "FileMetadata(", ")", null, 56);
    }
}
