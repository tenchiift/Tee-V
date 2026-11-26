package j$.util.stream;

import j$.util.function.BiFunction$CC;
import java.util.function.BiConsumer;
import java.util.function.BiFunction;
import java.util.function.BinaryOperator;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.IntFunction;
import java.util.function.LongBinaryOperator;
import java.util.function.LongFunction;
import java.util.function.ObjLongConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class c1 implements ObjLongConsumer, BiConsumer, LongBinaryOperator, Consumer, IntFunction, LongFunction, BinaryOperator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25065a;

    public /* synthetic */ c1(int i10) {
        this.f25065a = i10;
    }

    private final void accept$j$$util$stream$Node$$ExternalSyntheticLambda0(Object obj) {
    }

    private final void accept$j$$util$stream$StreamSpliterators$SliceSpliterator$OfRef$$ExternalSyntheticLambda0(Object obj) {
    }

    private final void accept$j$$util$stream$StreamSpliterators$SliceSpliterator$OfRef$$ExternalSyntheticLambda1(Object obj) {
    }

    @Override // java.util.function.Consumer
    /* JADX INFO: renamed from: accept */
    public void n(Object obj) {
        int i10 = this.f25065a;
    }

    @Override // java.util.function.ObjLongConsumer
    public void accept(Object obj, long j) {
        long[] jArr = (long[]) obj;
        jArr[0] = jArr[0] + 1;
        jArr[1] = jArr[1] + j;
    }

    @Override // java.util.function.BiConsumer
    public void accept(Object obj, Object obj2) {
        long[] jArr = (long[]) obj;
        long[] jArr2 = (long[]) obj2;
        jArr[0] = jArr[0] + jArr2[0];
        jArr[1] = jArr[1] + jArr2[1];
    }

    public /* synthetic */ BiConsumer andThen(BiConsumer biConsumer) {
        return j$.com.android.tools.r8.a.b(this, biConsumer);
    }

    public /* synthetic */ BiFunction andThen(Function function) {
        switch (this.f25065a) {
            case 7:
                break;
            case 9:
                break;
            case 11:
                break;
        }
        return BiFunction$CC.$default$andThen(this, function);
    }

    public /* synthetic */ Consumer andThen(Consumer consumer) {
        switch (this.f25065a) {
            case 4:
                break;
            case 17:
                break;
        }
        return j$.com.android.tools.r8.a.c(this, consumer);
    }

    @Override // java.util.function.IntFunction
    public Object apply(int i10) {
        switch (this.f25065a) {
            case 5:
                return new Object[i10];
            case 6:
            case 7:
            case 8:
            case 9:
            case 10:
            case 11:
            case 12:
            case 17:
            case 18:
            default:
                return new Double[i10];
            case 13:
                return new Object[i10];
            case 14:
                return new Integer[i10];
            case 15:
                return new Long[i10];
            case 16:
                return new Double[i10];
            case 19:
                return new Integer[i10];
            case 20:
                return new Integer[i10];
            case 21:
                return new Long[i10];
            case 22:
                return new Long[i10];
            case 23:
                return new Double[i10];
        }
    }

    @Override // java.util.function.LongFunction
    public Object apply(long j) {
        switch (this.f25065a) {
            case 6:
                return w3.h0(j);
            case 7:
            default:
                return w3.u0(j);
            case 8:
                return w3.s0(j);
        }
    }

    @Override // java.util.function.BiFunction
    public Object apply(Object obj, Object obj2) {
        switch (this.f25065a) {
            case 7:
                return new o2((b2) obj, (b2) obj2);
            case 8:
            case 10:
            default:
                return new s2((h2) obj, (h2) obj2);
            case 9:
                return new p2((d2) obj, (d2) obj2);
            case 11:
                return new q2((f2) obj, (f2) obj2);
        }
    }

    @Override // java.util.function.LongBinaryOperator
    public long applyAsLong(long j, long j10) {
        switch (this.f25065a) {
            case 2:
                return Math.max(j, j10);
            default:
                return j + j10;
        }
    }
}
