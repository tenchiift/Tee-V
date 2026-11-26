package j$.util.stream;

import java.util.function.DoubleBinaryOperator;

/* JADX INFO: loaded from: classes2.dex */
public final class f4 extends w3 {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ DoubleBinaryOperator f25106h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ double f25107i;

    public f4(a7 a7Var, DoubleBinaryOperator doubleBinaryOperator, double d10) {
        this.f25106h = doubleBinaryOperator;
        this.f25107i = d10;
    }

    @Override // j$.util.stream.w3
    public final r4 E0() {
        return new a4(this.f25107i, this.f25106h);
    }
}
