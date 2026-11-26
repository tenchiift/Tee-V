package h3;

import android.graphics.drawable.Drawable;
import coil.memory.MemoryCache;

/* JADX INFO: loaded from: classes.dex */
public final class p extends h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Drawable f23806a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final g f23807b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final z2.d f23808c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final MemoryCache.Key f23809d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f23810e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f23811f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f23812g;

    public p(Drawable drawable, g gVar, z2.d dVar, MemoryCache.Key key, String str, boolean z10, boolean z11) {
        this.f23806a = drawable;
        this.f23807b = gVar;
        this.f23808c = dVar;
        this.f23809d = key;
        this.f23810e = str;
        this.f23811f = z10;
        this.f23812g = z11;
    }

    @Override // h3.h
    public final Drawable a() {
        return this.f23806a;
    }

    @Override // h3.h
    public final g b() {
        return this.f23807b;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof p)) {
            return false;
        }
        p pVar = (p) obj;
        return kotlin.jvm.internal.l.a(this.f23806a, pVar.f23806a) && kotlin.jvm.internal.l.a(this.f23807b, pVar.f23807b) && this.f23808c == pVar.f23808c && kotlin.jvm.internal.l.a(this.f23809d, pVar.f23809d) && kotlin.jvm.internal.l.a(this.f23810e, pVar.f23810e) && this.f23811f == pVar.f23811f && this.f23812g == pVar.f23812g;
    }

    public final int hashCode() {
        int iHashCode = (this.f23808c.hashCode() + ((this.f23807b.hashCode() + (this.f23806a.hashCode() * 31)) * 31)) * 31;
        MemoryCache.Key key = this.f23809d;
        int iHashCode2 = (iHashCode + (key != null ? key.hashCode() : 0)) * 31;
        String str = this.f23810e;
        return ((((iHashCode2 + (str != null ? str.hashCode() : 0)) * 31) + (this.f23811f ? 1231 : 1237)) * 31) + (this.f23812g ? 1231 : 1237);
    }
}
