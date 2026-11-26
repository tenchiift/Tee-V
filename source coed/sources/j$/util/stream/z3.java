package j$.util.stream;

import java.util.function.BinaryOperator;
import java.util.function.DoubleBinaryOperator;
import java.util.function.IntBinaryOperator;
import java.util.function.LongBinaryOperator;

/* JADX INFO: loaded from: classes2.dex */
public final class z3 extends w3 {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f25387h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f25388i;

    public /* synthetic */ z3(a7 a7Var, Object obj, int i10) {
        this.f25387h = i10;
        this.f25388i = obj;
    }

    @Override // j$.util.stream.w3
    public final r4 E0() {
        switch (this.f25387h) {
            case 0:
                return new q4((LongBinaryOperator) this.f25388i);
            case 1:
                return new c4((DoubleBinaryOperator) this.f25388i);
            case 2:
                return new h4((BinaryOperator) this.f25388i);
            default:
                return new n4((IntBinaryOperator) this.f25388i);
        }
    }
}
