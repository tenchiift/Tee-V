package zc;

/* JADX INFO: loaded from: classes3.dex */
public final class r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f37549a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final g f37550b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final pc.l<Throwable, cc.r> f37551c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Object f37552d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Throwable f37553e;

    /* JADX WARN: Multi-variable type inference failed */
    public r(Object obj, g gVar, pc.l<? super Throwable, cc.r> lVar, Object obj2, Throwable th2) {
        this.f37549a = obj;
        this.f37550b = gVar;
        this.f37551c = lVar;
        this.f37552d = obj2;
        this.f37553e = th2;
    }

    public /* synthetic */ r(Object obj, g gVar, pc.l lVar, Throwable th2, int i10) {
        this(obj, (i10 & 2) != 0 ? null : gVar, (pc.l<? super Throwable, cc.r>) ((i10 & 4) != 0 ? null : lVar), (Object) null, (i10 & 16) != 0 ? null : th2);
    }

    public static r a(r rVar, g gVar, Throwable th2, int i10) {
        Object obj = rVar.f37549a;
        if ((i10 & 2) != 0) {
            gVar = rVar.f37550b;
        }
        g gVar2 = gVar;
        pc.l<Throwable, cc.r> lVar = rVar.f37551c;
        Object obj2 = rVar.f37552d;
        if ((i10 & 16) != 0) {
            th2 = rVar.f37553e;
        }
        return new r(obj, gVar2, lVar, obj2, th2);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof r)) {
            return false;
        }
        r rVar = (r) obj;
        return kotlin.jvm.internal.l.a(this.f37549a, rVar.f37549a) && kotlin.jvm.internal.l.a(this.f37550b, rVar.f37550b) && kotlin.jvm.internal.l.a(this.f37551c, rVar.f37551c) && kotlin.jvm.internal.l.a(this.f37552d, rVar.f37552d) && kotlin.jvm.internal.l.a(this.f37553e, rVar.f37553e);
    }

    public final int hashCode() {
        Object obj = this.f37549a;
        int iHashCode = (obj == null ? 0 : obj.hashCode()) * 31;
        g gVar = this.f37550b;
        int iHashCode2 = (iHashCode + (gVar == null ? 0 : gVar.hashCode())) * 31;
        pc.l<Throwable, cc.r> lVar = this.f37551c;
        int iHashCode3 = (iHashCode2 + (lVar == null ? 0 : lVar.hashCode())) * 31;
        Object obj2 = this.f37552d;
        int iHashCode4 = (iHashCode3 + (obj2 == null ? 0 : obj2.hashCode())) * 31;
        Throwable th2 = this.f37553e;
        return iHashCode4 + (th2 != null ? th2.hashCode() : 0);
    }

    public final String toString() {
        return "CompletedContinuation(result=" + this.f37549a + ", cancelHandler=" + this.f37550b + ", onCancellation=" + this.f37551c + ", idempotentResume=" + this.f37552d + ", cancelCause=" + this.f37553e + ')';
    }
}
