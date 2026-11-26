package j$.util.stream;

/* JADX INFO: loaded from: classes2.dex */
public final class j0 extends k0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final f0 f25149c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final f0 f25150d;

    static {
        a7 a7Var = a7.REFERENCE;
        q qVar = new q(9);
        q qVar2 = new q(10);
        j$.util.b0 b0Var = j$.util.b0.f24848b;
        f25149c = new f0(true, a7Var, b0Var, qVar, qVar2);
        f25150d = new f0(false, a7Var, b0Var, new q(9), new q(10));
    }

    @Override // java.util.function.Supplier
    public final Object get() {
        if (this.f25166a) {
            return new j$.util.b0(this.f25167b);
        }
        return null;
    }
}
