package j$.util.stream;

import j$.util.Spliterator;
import java.util.concurrent.CountedCompleter;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public abstract class s3 extends CountedCompleter implements m5 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Spliterator f25280a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final w3 f25281b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f25282c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f25283d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f25284e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f25285f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f25286g;

    public s3(Spliterator spliterator, w3 w3Var, int i10) {
        this.f25280a = spliterator;
        this.f25281b = w3Var;
        this.f25282c = d.e(spliterator.estimateSize());
        this.f25283d = 0L;
        this.f25284e = i10;
    }

    public s3(s3 s3Var, Spliterator spliterator, long j, long j10, int i10) {
        super(s3Var);
        this.f25280a = spliterator;
        this.f25281b = s3Var.f25281b;
        this.f25282c = s3Var.f25282c;
        this.f25283d = j;
        this.f25284e = j10;
        if (j < 0 || j10 < 0 || (j + j10) - 1 >= i10) {
            throw new IllegalArgumentException(String.format("offset and length interval [%d, %d + %d) is not within array size interval [0, %d)", Long.valueOf(j), Long.valueOf(j), Long.valueOf(j10), Integer.valueOf(i10)));
        }
    }

    public abstract s3 a(Spliterator spliterator, long j, long j10);

    public /* synthetic */ void accept(double d10) {
        w3.C();
        throw null;
    }

    public /* synthetic */ void accept(int i10) {
        w3.J();
        throw null;
    }

    public /* synthetic */ void accept(long j) {
        w3.K();
        throw null;
    }

    public final /* synthetic */ Consumer andThen(Consumer consumer) {
        return j$.com.android.tools.r8.a.c(this, consumer);
    }

    @Override // j$.util.stream.m5
    public final void c(long j) {
        long j10 = this.f25284e;
        if (j > j10) {
            throw new IllegalStateException("size passed to Sink.begin exceeds array length");
        }
        int i10 = (int) this.f25283d;
        this.f25285f = i10;
        this.f25286g = i10 + ((int) j10);
    }

    @Override // java.util.concurrent.CountedCompleter
    public final void compute() {
        Spliterator spliteratorTrySplit;
        Spliterator spliterator = this.f25280a;
        s3 s3VarA = this;
        while (spliterator.estimateSize() > s3VarA.f25282c && (spliteratorTrySplit = spliterator.trySplit()) != null) {
            s3VarA.setPendingCount(1);
            long jEstimateSize = spliteratorTrySplit.estimateSize();
            s3 s3Var = s3VarA;
            s3Var.a(spliteratorTrySplit, s3VarA.f25283d, jEstimateSize).fork();
            s3VarA = s3Var.a(spliterator, s3Var.f25283d + jEstimateSize, s3Var.f25284e - jEstimateSize);
        }
        s3 s3Var2 = s3VarA;
        s3Var2.f25281b.F0(spliterator, s3Var2);
        s3Var2.propagateCompletion();
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ boolean e() {
        return false;
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ void end() {
    }
}
