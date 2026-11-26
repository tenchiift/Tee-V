package j$.util.stream;

import java.util.function.DoubleConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class x extends a0 {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final /* synthetic */ int f25365s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final /* synthetic */ Object f25366t;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ x(a aVar, int i10, Object obj, int i11) {
        super(aVar, i10);
        this.f25365s = i11;
        this.f25366t = obj;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x(b0 b0Var, DoubleConsumer doubleConsumer) {
        super(b0Var, 0);
        this.f25365s = 1;
        this.f25366t = doubleConsumer;
    }

    @Override // j$.util.stream.a
    public final m5 Q0(int i10, m5 m5Var) {
        switch (this.f25365s) {
            case 0:
                return new w(this, m5Var);
            case 1:
                return new r(this, m5Var, 5);
            case 2:
                return new n(this, m5Var, 6);
            default:
                return new z4(this, m5Var);
        }
    }
}
