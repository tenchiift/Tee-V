package j$.util.stream;

import java.util.function.LongBinaryOperator;

/* JADX INFO: loaded from: classes2.dex */
public final class x3 extends w3 {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ LongBinaryOperator f25370h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ long f25371i;

    public x3(a7 a7Var, LongBinaryOperator longBinaryOperator, long j) {
        this.f25370h = longBinaryOperator;
        this.f25371i = j;
    }

    @Override // j$.util.stream.w3
    public final r4 E0() {
        return new p4(this.f25371i, this.f25370h);
    }
}
