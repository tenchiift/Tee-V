package j$.util.stream;

import j$.util.Spliterator;
import java.util.function.IntFunction;

/* JADX INFO: loaded from: classes2.dex */
public final class o5 extends c5 {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final /* synthetic */ long f25239s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final /* synthetic */ long f25240t;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o5(e5 e5Var, int i10, long j, long j10) {
        super(e5Var, i10);
        this.f25239s = j;
        this.f25240t = j10;
    }

    @Override // j$.util.stream.a
    public final h2 N0(w3 w3Var, Spliterator spliterator, IntFunction intFunction) {
        long jMin;
        long j;
        long jK0 = w3Var.k0(spliterator);
        if (jK0 > 0 && spliterator.hasCharacteristics(16384)) {
            a aVar = (a) w3Var;
            while (aVar.f25023l > 0) {
                aVar = aVar.f25021i;
            }
            return w3.a0(w3Var, w3.X(aVar.M0(), spliterator, this.f25239s, this.f25240t), true, intFunction);
        }
        if (z6.ORDERED.l(((a) w3Var).f25024m)) {
            return (h2) new w5(this, w3Var, spliterator, intFunction, this.f25239s, this.f25240t).invoke();
        }
        Spliterator spliteratorH0 = w3Var.H0(spliterator);
        long j10 = this.f25239s;
        long j11 = this.f25240t;
        if (j10 <= jK0) {
            long j12 = jK0 - j10;
            jMin = j11 >= 0 ? Math.min(j11, j12) : j12;
            j = 0;
        } else {
            jMin = j11;
            j = j10;
        }
        return w3.a0(this, new z7(spliteratorH0, j, jMin), true, intFunction);
    }

    @Override // j$.util.stream.a
    public final Spliterator O0(a aVar, Spliterator spliterator) {
        long jK0 = aVar.k0(spliterator);
        if (jK0 > 0 && spliterator.hasCharacteristics(16384)) {
            Spliterator spliteratorH0 = aVar.H0(spliterator);
            long j = this.f25239s;
            return new t7(spliteratorH0, j, w3.Z(j, this.f25240t));
        }
        if (z6.ORDERED.l(aVar.f25024m)) {
            return ((h2) new w5(this, aVar, spliterator, new c1(5), this.f25239s, this.f25240t).invoke()).spliterator();
        }
        Spliterator spliteratorH1 = aVar.H0(spliterator);
        long j10 = this.f25239s;
        long j11 = this.f25240t;
        if (j10 <= jK0) {
            long jMin = jK0 - j10;
            if (j11 >= 0) {
                jMin = Math.min(j11, jMin);
            }
            j11 = jMin;
            j10 = 0;
        }
        return new z7(spliteratorH1, j10, j11);
    }

    @Override // j$.util.stream.a
    public final m5 Q0(int i10, m5 m5Var) {
        return new n5(this, m5Var);
    }
}
