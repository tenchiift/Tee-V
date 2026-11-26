package j$.util.stream;

import j$.util.function.Predicate$CC;
import java.util.function.BiConsumer;
import java.util.function.DoubleBinaryOperator;
import java.util.function.IntBinaryOperator;
import java.util.function.IntFunction;
import java.util.function.LongBinaryOperator;
import java.util.function.LongFunction;
import java.util.function.ObjDoubleConsumer;
import java.util.function.ObjIntConsumer;
import java.util.function.ObjLongConsumer;
import java.util.function.Predicate;
import java.util.function.Supplier;
import java.util.function.ToIntFunction;
import java.util.function.ToLongFunction;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class q implements DoubleBinaryOperator, Supplier, ObjDoubleConsumer, Predicate, IntFunction, ToIntFunction, IntBinaryOperator, ObjIntConsumer, BiConsumer, ObjLongConsumer, LongBinaryOperator, ToLongFunction, LongFunction {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25255a;

    @Override // java.util.function.ObjDoubleConsumer
    public void accept(Object obj, double d10) {
        double[] dArr = (double[]) obj;
        Collectors.a(dArr, d10);
        dArr[2] = dArr[2] + d10;
    }

    @Override // java.util.function.ObjIntConsumer
    public void accept(Object obj, int i10) {
        switch (this.f25255a) {
            case 16:
                ((j$.util.y) obj).accept(i10);
                break;
            default:
                long[] jArr = (long[]) obj;
                jArr[0] = jArr[0] + 1;
                jArr[1] = jArr[1] + ((long) i10);
                break;
        }
    }

    @Override // java.util.function.ObjLongConsumer
    public void accept(Object obj, long j) {
        ((j$.util.a0) obj).accept(j);
    }

    @Override // java.util.function.BiConsumer
    public void accept(Object obj, Object obj2) {
        switch (this.f25255a) {
            case 17:
                ((j$.util.y) obj).a((j$.util.y) obj2);
                break;
            case 22:
                long[] jArr = (long[]) obj;
                long[] jArr2 = (long[]) obj2;
                jArr[0] = jArr[0] + jArr2[0];
                jArr[1] = jArr[1] + jArr2[1];
                break;
            default:
                ((j$.util.a0) obj).a((j$.util.a0) obj2);
                break;
        }
    }

    public /* synthetic */ Predicate and(Predicate predicate) {
        switch (this.f25255a) {
            case 3:
                break;
            case 5:
                break;
            case 7:
                break;
        }
        return Predicate$CC.$default$and(this, predicate);
    }

    public /* synthetic */ BiConsumer andThen(BiConsumer biConsumer) {
        switch (this.f25255a) {
            case 17:
                break;
            case 22:
                break;
        }
        return j$.com.android.tools.r8.a.b(this, biConsumer);
    }

    @Override // java.util.function.IntFunction
    public Object apply(int i10) {
        switch (this.f25255a) {
            case 11:
                return new Object[i10];
            case 12:
                return new Integer[i10];
            case 13:
            default:
                return new Long[i10];
            case 14:
                return Integer.valueOf(i10);
        }
    }

    @Override // java.util.function.LongFunction
    public Object apply(long j) {
        return Long.valueOf(j);
    }

    @Override // java.util.function.DoubleBinaryOperator
    public double applyAsDouble(double d10, double d11) {
        return Math.max(d10, d11);
    }

    @Override // java.util.function.IntBinaryOperator
    public int applyAsInt(int i10, int i11) {
        switch (this.f25255a) {
            case 15:
                return Math.min(i10, i11);
            case 18:
                return i10 + i11;
            default:
                return Math.max(i10, i11);
        }
    }

    @Override // java.util.function.ToIntFunction
    public int applyAsInt(Object obj) {
        return ((Integer) obj).intValue();
    }

    @Override // java.util.function.LongBinaryOperator
    public long applyAsLong(long j, long j10) {
        return Math.min(j, j10);
    }

    @Override // java.util.function.ToLongFunction
    public long applyAsLong(Object obj) {
        return ((Long) obj).longValue();
    }

    @Override // java.util.function.Supplier
    public Object get() {
        switch (this.f25255a) {
            case 1:
                return new double[3];
            case 4:
                return new g0();
            case 6:
                return new h0();
            case 8:
                return new i0();
            case 10:
                return new j0();
            case 20:
                return new long[2];
            default:
                return new long[2];
        }
    }

    public /* synthetic */ Predicate negate() {
        switch (this.f25255a) {
            case 3:
                break;
            case 5:
                break;
            case 7:
                break;
        }
        return Predicate$CC.$default$negate(this);
    }

    public /* synthetic */ Predicate or(Predicate predicate) {
        switch (this.f25255a) {
            case 3:
                break;
            case 5:
                break;
            case 7:
                break;
        }
        return Predicate$CC.$default$or(this, predicate);
    }

    @Override // java.util.function.Predicate
    public boolean test(Object obj) {
        switch (this.f25255a) {
            case 3:
                return ((j$.util.c0) obj).f24853a;
            case 4:
            case 6:
            default:
                return ((j$.util.b0) obj).f24849a != null;
            case 5:
                return ((j$.util.d0) obj).f24931a;
            case 7:
                return ((j$.util.e0) obj).f24935a;
        }
    }
}
