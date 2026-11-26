package j$.util.stream;

import java.util.function.LongConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class g1 extends j1 {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final /* synthetic */ int f25116s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final /* synthetic */ Object f25117t;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ g1(a aVar, int i10, Object obj, int i11) {
        super(aVar, i10);
        this.f25116s = i11;
        this.f25117t = obj;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g1(k1 k1Var, LongConsumer longConsumer) {
        super(k1Var, 0);
        this.f25116s = 1;
        this.f25117t = longConsumer;
    }

    @Override // j$.util.stream.a
    public final m5 Q0(int i10, m5 m5Var) {
        switch (this.f25116s) {
            case 0:
                return new f1(this, m5Var);
            case 1:
                return new d1(this, m5Var, 5);
            case 2:
                return new z4(this, m5Var);
            default:
                return new n(this, m5Var, 5);
        }
    }
}
