package h3;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final i3.h f23729a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final i3.f f23730b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final l3.c.a f23731c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Boolean f23732d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Boolean f23733e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f23734f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f23735g;

    public c(i3.h hVar, i3.f fVar, l3.c.a aVar, Boolean bool, Boolean bool2, int i10, int i11) {
        this.f23729a = hVar;
        this.f23730b = fVar;
        this.f23731c = aVar;
        this.f23732d = bool;
        this.f23733e = bool2;
        this.f23734f = i10;
        this.f23735g = i11;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof c)) {
            return false;
        }
        c cVar = (c) obj;
        return kotlin.jvm.internal.l.a(this.f23729a, cVar.f23729a) && this.f23730b == cVar.f23730b && kotlin.jvm.internal.l.a(this.f23731c, cVar.f23731c) && kotlin.jvm.internal.l.a(this.f23732d, cVar.f23732d) && kotlin.jvm.internal.l.a(this.f23733e, cVar.f23733e) && this.f23734f == cVar.f23734f && this.f23735g == cVar.f23735g;
    }

    public final int hashCode() {
        i3.h hVar = this.f23729a;
        int iHashCode = (hVar != null ? hVar.hashCode() : 0) * 31;
        i3.f fVar = this.f23730b;
        int iHashCode2 = (iHashCode + (fVar != null ? fVar.hashCode() : 0)) * 28629151;
        l3.c.a aVar = this.f23731c;
        int iHashCode3 = (iHashCode2 + (aVar != null ? aVar.hashCode() : 0)) * 29791;
        Boolean bool = this.f23732d;
        int iHashCode4 = (iHashCode3 + (bool != null ? bool.hashCode() : 0)) * 31;
        Boolean bool2 = this.f23733e;
        int iHashCode5 = (iHashCode4 + (bool2 != null ? bool2.hashCode() : 0)) * 31;
        int i10 = this.f23734f;
        int iA = (iHashCode5 + (i10 != 0 ? t1.d.a(i10) : 0)) * 31;
        int i11 = this.f23735g;
        return (iA + (i11 != 0 ? t1.d.a(i11) : 0)) * 31;
    }
}
