package j$.util.stream;

/* JADX INFO: loaded from: classes2.dex */
public abstract class j2 implements h2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final h2 f25151a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h2 f25152b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f25153c;

    public j2(h2 h2Var, h2 h2Var2) {
        this.f25151a = h2Var;
        this.f25152b = h2Var2;
        this.f25153c = h2Var2.count() + h2Var.count();
    }

    @Override // j$.util.stream.h2
    public /* bridge */ /* synthetic */ g2 a(int i10) {
        return (g2) a(i10);
    }

    @Override // j$.util.stream.h2
    public final h2 a(int i10) {
        if (i10 == 0) {
            return this.f25151a;
        }
        if (i10 == 1) {
            return this.f25152b;
        }
        throw new IndexOutOfBoundsException();
    }

    @Override // j$.util.stream.h2
    public final long count() {
        return this.f25153c;
    }

    @Override // j$.util.stream.h2
    public final int o() {
        return 2;
    }
}
