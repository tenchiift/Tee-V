package j$.util.stream;

import java.util.function.IntConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class v0 extends a1 {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final /* synthetic */ int f25332s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final /* synthetic */ Object f25333t;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ v0(a aVar, int i10, Object obj, int i11) {
        super(aVar, i10);
        this.f25332s = i11;
        this.f25333t = obj;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v0(b1 b1Var, IntConsumer intConsumer) {
        super(b1Var, 0);
        this.f25332s = 0;
        this.f25333t = intConsumer;
    }

    @Override // j$.util.stream.a
    public final m5 Q0(int i10, m5 m5Var) {
        switch (this.f25332s) {
            case 0:
                return new u0(this, m5Var, 1);
            case 1:
                return new x0(this, m5Var);
            case 2:
                return new n(this, m5Var, 4);
            default:
                return new z4(this, m5Var);
        }
    }
}
