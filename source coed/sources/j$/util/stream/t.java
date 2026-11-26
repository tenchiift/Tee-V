package j$.util.stream;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends a0 {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final /* synthetic */ int f25291s;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ t(a aVar, int i10, int i11) {
        super(aVar, i10);
        this.f25291s = i11;
    }

    @Override // j$.util.stream.a
    public final m5 Q0(int i10, m5 m5Var) {
        switch (this.f25291s) {
            case 0:
                return new r(this, m5Var, 1);
            case 1:
                return m5Var;
            case 2:
                return new r(this, m5Var, 4);
            case 3:
                return new w0(1, m5Var);
            case 4:
                return new u0(this, m5Var, 4);
            case 5:
                return new e1(m5Var);
            default:
                return new d1(this, m5Var, 3);
        }
    }
}
