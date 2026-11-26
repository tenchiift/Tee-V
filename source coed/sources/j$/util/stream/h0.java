package j$.util.stream;

import j$.util.function.IntConsumer$CC;
import java.util.function.IntConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class h0 extends k0 implements k5 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final f0 f25125c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final f0 f25126d;

    static {
        a7 a7Var = a7.INT_VALUE;
        q qVar = new q(5);
        q qVar2 = new q(6);
        j$.util.d0 d0Var = j$.util.d0.f24930c;
        f25125c = new f0(true, a7Var, d0Var, qVar, qVar2);
        f25126d = new f0(false, a7Var, d0Var, new q(5), new q(6));
    }

    @Override // j$.util.stream.k0, j$.util.stream.m5
    public final void accept(int i10) {
        n(Integer.valueOf(i10));
    }

    public final /* synthetic */ IntConsumer andThen(IntConsumer intConsumer) {
        return IntConsumer$CC.$default$andThen(this, intConsumer);
    }

    @Override // java.util.function.Supplier
    public final Object get() {
        if (this.f25166a) {
            return new j$.util.d0(((Integer) this.f25167b).intValue());
        }
        return null;
    }
}
