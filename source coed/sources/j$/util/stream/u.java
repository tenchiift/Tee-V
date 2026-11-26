package j$.util.stream;

/* JADX INFO: loaded from: classes2.dex */
public final class u extends a1 {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final /* synthetic */ int f25307s;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ u(a aVar, int i10, int i11) {
        super(aVar, i10);
        this.f25307s = i11;
    }

    @Override // j$.util.stream.a
    public final m5 Q0(int i10, m5 m5Var) {
        switch (this.f25307s) {
            case 0:
                return new r(this, m5Var, 2);
            case 1:
                return new u0(this, m5Var, 2);
            case 2:
                return m5Var;
            case 3:
                return new u0(this, m5Var, 5);
            default:
                return new d1(this, m5Var, 2);
        }
    }
}
