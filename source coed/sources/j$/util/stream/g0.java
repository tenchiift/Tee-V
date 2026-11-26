package j$.util.stream;

import java.util.function.DoubleConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class g0 extends k0 implements j5 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final f0 f25114c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final f0 f25115d;

    static {
        a7 a7Var = a7.DOUBLE_VALUE;
        q qVar = new q(3);
        q qVar2 = new q(4);
        j$.util.c0 c0Var = j$.util.c0.f24852c;
        f25114c = new f0(true, a7Var, c0Var, qVar, qVar2);
        f25115d = new f0(false, a7Var, c0Var, new q(3), new q(4));
    }

    @Override // j$.util.stream.k0, j$.util.stream.m5, j$.util.stream.j5, java.util.function.DoubleConsumer
    public final void accept(double d10) {
        n(Double.valueOf(d10));
    }

    public final /* synthetic */ DoubleConsumer andThen(DoubleConsumer doubleConsumer) {
        return j$.com.android.tools.r8.a.d(this, doubleConsumer);
    }

    @Override // java.util.function.Supplier
    public final Object get() {
        if (this.f25166a) {
            return new j$.util.c0(((Double) this.f25167b).doubleValue());
        }
        return null;
    }
}
