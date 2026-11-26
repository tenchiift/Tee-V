package j$.util.stream;

import java.util.function.IntBinaryOperator;

/* JADX INFO: loaded from: classes2.dex */
public final class m4 extends w3 {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ IntBinaryOperator f25208h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f25209i;

    public m4(a7 a7Var, IntBinaryOperator intBinaryOperator, int i10) {
        this.f25208h = intBinaryOperator;
        this.f25209i = i10;
    }

    @Override // j$.util.stream.w3
    public final r4 E0() {
        return new l4(this.f25209i, this.f25208h);
    }
}
