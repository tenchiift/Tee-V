package zb;

/* JADX INFO: loaded from: classes3.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f37443a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f37444b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f37445c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f37446d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final f f37447e;

    public e(boolean z10, int i10, int i11, int i12, f fVar) {
        this.f37443a = z10;
        this.f37444b = i10;
        this.f37445c = i11;
        this.f37446d = i12;
        this.f37447e = fVar;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof e)) {
            return false;
        }
        e eVar = (e) obj;
        return this.f37443a == eVar.f37443a && this.f37444b == eVar.f37444b && this.f37445c == eVar.f37445c && this.f37446d == eVar.f37446d && kotlin.jvm.internal.l.a(this.f37447e, eVar.f37447e);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v1, types: [int] */
    /* JADX WARN: Type inference failed for: r0v10 */
    /* JADX WARN: Type inference failed for: r0v9 */
    public final int hashCode() {
        boolean z10 = this.f37443a;
        ?? r10 = z10;
        if (z10) {
            r10 = 1;
        }
        return this.f37447e.hashCode() + (((((((r10 * 31) + this.f37444b) * 31) + this.f37445c) * 31) + this.f37446d) * 31);
    }

    public final String toString() {
        return "QRCodeSquare(dark=" + this.f37443a + ", row=" + this.f37444b + ", col=" + this.f37445c + ", moduleSize=" + this.f37446d + ", squareInfo=" + this.f37447e + ')';
    }
}
