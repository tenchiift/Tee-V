package j$.util.stream;

import j$.util.Objects;
import j$.util.Spliterator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;
import java.util.function.Consumer;
import java.util.function.DoubleConsumer;
import java.util.function.Function;
import java.util.function.IntConsumer;
import java.util.function.IntFunction;
import java.util.function.LongConsumer;
import java.util.function.Predicate;

/* JADX INFO: loaded from: classes2.dex */
public abstract class w3 implements g8 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final z2 f25348a = new z2();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final x2 f25349b = new x2();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final y2 f25350c = new y2();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final w2 f25351d = new w2();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final int[] f25352e = new int[0];

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final long[] f25353f = new long[0];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final double[] f25354g = new double[0];

    public static s5 A0(k1 k1Var, long j, long j10) {
        if (j >= 0) {
            return new s5(k1Var, l0(j10), j, j10);
        }
        throw new IllegalArgumentException("Skip must be non-negative: " + j);
    }

    public static void C() {
        throw new IllegalStateException("called wrong accept method");
    }

    public static j$.util.concurrent.t C0(u1 u1Var, Predicate predicate) {
        Objects.requireNonNull(predicate);
        Objects.requireNonNull(u1Var);
        return new j$.util.concurrent.t(a7.REFERENCE, u1Var, new j$.util.concurrent.t(5, u1Var, predicate));
    }

    public static void D(j5 j5Var, Double d10) {
        if (i8.f25147a) {
            i8.a(j5Var.getClass(), "{0} calling Sink.OfDouble.accept(Double)");
            throw null;
        }
        j5Var.accept(d10.doubleValue());
    }

    public static o5 D0(e5 e5Var, long j, long j10) {
        if (j >= 0) {
            return new o5(e5Var, l0(j10), j, j10);
        }
        throw new IllegalArgumentException("Skip must be non-negative: " + j);
    }

    public static void F(k5 k5Var, Integer num) {
        if (i8.f25147a) {
            i8.a(k5Var.getClass(), "{0} calling Sink.OfInt.accept(Integer)");
            throw null;
        }
        k5Var.accept(num.intValue());
    }

    public static void H(l5 l5Var, Long l10) {
        if (i8.f25147a) {
            i8.a(l5Var.getClass(), "{0} calling Sink.OfLong.accept(Long)");
            throw null;
        }
        l5Var.accept(l10.longValue());
    }

    public static void J() {
        throw new IllegalStateException("called wrong accept method");
    }

    public static void K() {
        throw new IllegalStateException("called wrong accept method");
    }

    public static Object[] L(g2 g2Var, IntFunction intFunction) {
        if (i8.f25147a) {
            i8.a(g2Var.getClass(), "{0} calling Node.OfPrimitive.asArray");
            throw null;
        }
        if (g2Var.count() >= 2147483639) {
            throw new IllegalArgumentException("Stream size exceeds max array size");
        }
        Object[] objArr = (Object[]) intFunction.apply((int) g2Var.count());
        g2Var.k(objArr, 0);
        return objArr;
    }

    public static void M(b2 b2Var, Double[] dArr, int i10) {
        if (i8.f25147a) {
            i8.a(b2Var.getClass(), "{0} calling Node.OfDouble.copyInto(Double[], int)");
            throw null;
        }
        double[] dArr2 = (double[]) b2Var.b();
        for (int i11 = 0; i11 < dArr2.length; i11++) {
            dArr[i10 + i11] = Double.valueOf(dArr2[i11]);
        }
    }

    public static void N(d2 d2Var, Integer[] numArr, int i10) {
        if (i8.f25147a) {
            i8.a(d2Var.getClass(), "{0} calling Node.OfInt.copyInto(Integer[], int)");
            throw null;
        }
        int[] iArr = (int[]) d2Var.b();
        for (int i11 = 0; i11 < iArr.length; i11++) {
            numArr[i10 + i11] = Integer.valueOf(iArr[i11]);
        }
    }

    public static void O(f2 f2Var, Long[] lArr, int i10) {
        if (i8.f25147a) {
            i8.a(f2Var.getClass(), "{0} calling Node.OfInt.copyInto(Long[], int)");
            throw null;
        }
        long[] jArr = (long[]) f2Var.b();
        for (int i11 = 0; i11 < jArr.length; i11++) {
            lArr[i10 + i11] = Long.valueOf(jArr[i11]);
        }
    }

    public static void P(b2 b2Var, Consumer consumer) {
        if (consumer instanceof DoubleConsumer) {
            b2Var.g((DoubleConsumer) consumer);
        } else {
            if (i8.f25147a) {
                i8.a(b2Var.getClass(), "{0} calling Node.OfLong.forEachRemaining(Consumer)");
                throw null;
            }
            ((j$.util.v0) b2Var.spliterator()).forEachRemaining(consumer);
        }
    }

    public static void Q(d2 d2Var, Consumer consumer) {
        if (consumer instanceof IntConsumer) {
            d2Var.g((IntConsumer) consumer);
        } else {
            if (i8.f25147a) {
                i8.a(d2Var.getClass(), "{0} calling Node.OfInt.forEachRemaining(Consumer)");
                throw null;
            }
            ((j$.util.y0) d2Var.spliterator()).forEachRemaining(consumer);
        }
    }

    public static void R(f2 f2Var, Consumer consumer) {
        if (consumer instanceof LongConsumer) {
            f2Var.g((LongConsumer) consumer);
        } else {
            if (i8.f25147a) {
                i8.a(f2Var.getClass(), "{0} calling Node.OfLong.forEachRemaining(Consumer)");
                throw null;
            }
            ((j$.util.b1) f2Var.spliterator()).forEachRemaining(consumer);
        }
    }

    public static b2 S(b2 b2Var, long j, long j10) {
        if (j == 0 && j10 == b2Var.count()) {
            return b2Var;
        }
        long j11 = j10 - j;
        j$.util.v0 v0Var = (j$.util.v0) b2Var.spliterator();
        w1 w1VarH0 = h0(j11);
        w1VarH0.c(j11);
        for (int i10 = 0; i10 < j && v0Var.tryAdvance((DoubleConsumer) new a2(0)); i10++) {
        }
        if (j10 == b2Var.count()) {
            v0Var.forEachRemaining((DoubleConsumer) w1VarH0);
        } else {
            for (int i11 = 0; i11 < j11 && v0Var.tryAdvance((DoubleConsumer) w1VarH0); i11++) {
            }
        }
        w1VarH0.end();
        return w1VarH0.build();
    }

    public static d2 T(d2 d2Var, long j, long j10) {
        if (j == 0 && j10 == d2Var.count()) {
            return d2Var;
        }
        long j11 = j10 - j;
        j$.util.y0 y0Var = (j$.util.y0) d2Var.spliterator();
        x1 x1VarS0 = s0(j11);
        x1VarS0.c(j11);
        for (int i10 = 0; i10 < j && y0Var.tryAdvance((IntConsumer) new c2(0)); i10++) {
        }
        if (j10 == d2Var.count()) {
            y0Var.forEachRemaining((IntConsumer) x1VarS0);
        } else {
            for (int i11 = 0; i11 < j11 && y0Var.tryAdvance((IntConsumer) x1VarS0); i11++) {
            }
        }
        x1VarS0.end();
        return x1VarS0.build();
    }

    public static f2 U(f2 f2Var, long j, long j10) {
        if (j == 0 && j10 == f2Var.count()) {
            return f2Var;
        }
        long j11 = j10 - j;
        j$.util.b1 b1Var = (j$.util.b1) f2Var.spliterator();
        y1 y1VarU0 = u0(j11);
        y1VarU0.c(j11);
        for (int i10 = 0; i10 < j && b1Var.tryAdvance((LongConsumer) new e2(0)); i10++) {
        }
        if (j10 == f2Var.count()) {
            b1Var.forEachRemaining((LongConsumer) y1VarU0);
        } else {
            for (int i11 = 0; i11 < j11 && b1Var.tryAdvance((LongConsumer) y1VarU0); i11++) {
            }
        }
        y1VarU0.end();
        return y1VarU0.build();
    }

    public static h2 V(h2 h2Var, long j, long j10, IntFunction intFunction) {
        if (j == 0 && j10 == h2Var.count()) {
            return h2Var;
        }
        Spliterator spliterator = h2Var.spliterator();
        long j11 = j10 - j;
        z1 z1VarY = Y(j11, intFunction);
        z1VarY.c(j11);
        for (int i10 = 0; i10 < j && spliterator.tryAdvance(new c1(4)); i10++) {
        }
        if (j10 == h2Var.count()) {
            spliterator.forEachRemaining(z1VarY);
        } else {
            for (int i11 = 0; i11 < j11 && spliterator.tryAdvance(z1VarY); i11++) {
            }
        }
        z1VarY.end();
        return z1VarY.build();
    }

    public static long W(long j, long j10, long j11) {
        if (j >= 0) {
            return Math.max(-1L, Math.min(j - j10, j11));
        }
        return -1L;
    }

    public static Spliterator X(a7 a7Var, Spliterator spliterator, long j, long j10) {
        long jZ = Z(j, j10);
        int i10 = v5.f25338a[a7Var.ordinal()];
        if (i10 == 1) {
            return new t7(spliterator, j, jZ);
        }
        if (i10 == 2) {
            return new q7((j$.util.y0) spliterator, j, jZ);
        }
        if (i10 == 3) {
            return new r7((j$.util.b1) spliterator, j, jZ);
        }
        if (i10 == 4) {
            return new p7((j$.util.v0) spliterator, j, jZ);
        }
        throw new IllegalStateException("Unknown shape " + a7Var);
    }

    public static z1 Y(long j, IntFunction intFunction) {
        return (j < 0 || j >= 2147483639) ? new t3() : new b3(j, intFunction);
    }

    public static long Z(long j, long j10) {
        long j11 = j10 >= 0 ? j + j10 : Long.MAX_VALUE;
        if (j11 >= 0) {
            return j11;
        }
        return Long.MAX_VALUE;
    }

    public static h2 a0(w3 w3Var, Spliterator spliterator, boolean z10, IntFunction intFunction) {
        long jK0 = w3Var.k0(spliterator);
        if (jK0 < 0 || !spliterator.hasCharacteristics(16384)) {
            m0 m0Var = new m0();
            m0Var.f25205a = intFunction;
            h2 h2Var = (h2) new m2(w3Var, spliterator, m0Var, new c1(12), 3).invoke();
            return z10 ? m0(h2Var, intFunction) : h2Var;
        }
        if (jK0 >= 2147483639) {
            throw new IllegalArgumentException("Stream size exceeds max array size");
        }
        Object[] objArr = (Object[]) intFunction.apply((int) jK0);
        new r3(spliterator, w3Var, objArr).invoke();
        return new k2(objArr);
    }

    public static b2 b0(w3 w3Var, Spliterator spliterator, boolean z10) {
        long jK0 = w3Var.k0(spliterator);
        if (jK0 < 0 || !spliterator.hasCharacteristics(16384)) {
            b2 b2Var = (b2) new m2(w3Var, spliterator, new c1(6), new c1(7), 0).invoke();
            return z10 ? n0(b2Var) : b2Var;
        }
        if (jK0 >= 2147483639) {
            throw new IllegalArgumentException("Stream size exceeds max array size");
        }
        double[] dArr = new double[(int) jK0];
        new o3(spliterator, w3Var, dArr).invoke();
        return new t2(dArr);
    }

    public static d2 c0(w3 w3Var, Spliterator spliterator, boolean z10) {
        long jK0 = w3Var.k0(spliterator);
        if (jK0 < 0 || !spliterator.hasCharacteristics(16384)) {
            d2 d2Var = (d2) new m2(w3Var, spliterator, new c1(8), new c1(9), 1).invoke();
            return z10 ? o0(d2Var) : d2Var;
        }
        if (jK0 >= 2147483639) {
            throw new IllegalArgumentException("Stream size exceeds max array size");
        }
        int[] iArr = new int[(int) jK0];
        new p3(spliterator, w3Var, iArr).invoke();
        return new c3(iArr);
    }

    public static f2 d0(w3 w3Var, Spliterator spliterator, boolean z10) {
        long jK0 = w3Var.k0(spliterator);
        if (jK0 < 0 || !spliterator.hasCharacteristics(16384)) {
            f2 f2Var = (f2) new m2(w3Var, spliterator, new c1(10), new c1(11), 2).invoke();
            return z10 ? p0(f2Var) : f2Var;
        }
        if (jK0 >= 2147483639) {
            throw new IllegalArgumentException("Stream size exceeds max array size");
        }
        long[] jArr = new long[(int) jK0];
        new q3(spliterator, w3Var, jArr).invoke();
        return new l3(jArr);
    }

    public static j2 e0(a7 a7Var, h2 h2Var, h2 h2Var2) {
        int i10 = i2.f25137a[a7Var.ordinal()];
        if (i10 == 1) {
            return new s2(h2Var, h2Var2);
        }
        if (i10 == 2) {
            return new p2((d2) h2Var, (d2) h2Var2);
        }
        if (i10 == 3) {
            return new q2((f2) h2Var, (f2) h2Var2);
        }
        if (i10 == 4) {
            return new o2((b2) h2Var, (b2) h2Var2);
        }
        throw new IllegalStateException("Unknown shape " + a7Var);
    }

    public static w1 h0(long j) {
        return (j < 0 || j >= 2147483639) ? new v2() : new u2(j);
    }

    public static a3 i0(a7 a7Var) {
        int i10 = i2.f25137a[a7Var.ordinal()];
        if (i10 == 1) {
            return f25348a;
        }
        if (i10 == 2) {
            return f25349b;
        }
        if (i10 == 3) {
            return f25350c;
        }
        if (i10 == 4) {
            return f25351d;
        }
        throw new IllegalStateException("Unknown shape " + a7Var);
    }

    public static int l0(long j) {
        return (j != -1 ? z6.u : 0) | z6.f25407t;
    }

    public static h2 m0(h2 h2Var, IntFunction intFunction) {
        if (h2Var.o() <= 0) {
            return h2Var;
        }
        long jCount = h2Var.count();
        if (jCount >= 2147483639) {
            throw new IllegalArgumentException("Stream size exceeds max array size");
        }
        Object[] objArr = (Object[]) intFunction.apply((int) jCount);
        new v3(h2Var, objArr, 1).invoke();
        return new k2(objArr);
    }

    public static b2 n0(b2 b2Var) {
        if (b2Var.o() <= 0) {
            return b2Var;
        }
        long jCount = b2Var.count();
        if (jCount >= 2147483639) {
            throw new IllegalArgumentException("Stream size exceeds max array size");
        }
        double[] dArr = new double[(int) jCount];
        new u3(b2Var, dArr, 0).invoke();
        return new t2(dArr);
    }

    public static d2 o0(d2 d2Var) {
        if (d2Var.o() <= 0) {
            return d2Var;
        }
        long jCount = d2Var.count();
        if (jCount >= 2147483639) {
            throw new IllegalArgumentException("Stream size exceeds max array size");
        }
        int[] iArr = new int[(int) jCount];
        new u3(d2Var, iArr, 0).invoke();
        return new c3(iArr);
    }

    public static f2 p0(f2 f2Var) {
        if (f2Var.o() <= 0) {
            return f2Var;
        }
        long jCount = f2Var.count();
        if (jCount >= 2147483639) {
            throw new IllegalArgumentException("Stream size exceeds max array size");
        }
        long[] jArr = new long[(int) jCount];
        new u3(f2Var, jArr, 0).invoke();
        return new l3(jArr);
    }

    public static Set q0(Set set) {
        h hVar;
        java.util.stream.Collector.Characteristics characteristics;
        if (set == null || set.isEmpty()) {
            return set;
        }
        HashSet hashSet = new HashSet();
        Object next = set.iterator().next();
        if (next instanceof h) {
            Iterator it = set.iterator();
            while (it.hasNext()) {
                try {
                    h hVar2 = (h) it.next();
                    if (hVar2 == null) {
                        characteristics = null;
                    } else if (hVar2 == h.CONCURRENT) {
                        characteristics = java.util.stream.Collector.Characteristics.CONCURRENT;
                    } else {
                        characteristics = hVar2 == h.UNORDERED ? java.util.stream.Collector.Characteristics.UNORDERED : java.util.stream.Collector.Characteristics.IDENTITY_FINISH;
                    }
                    hashSet.add(characteristics);
                } catch (ClassCastException e10) {
                    j$.util.g.a(e10, "java.util.stream.Collector.Characteristics");
                    throw null;
                }
            }
        } else {
            if (!(next instanceof java.util.stream.Collector.Characteristics)) {
                j$.util.g.a(next.getClass(), "java.util.stream.Collector.Characteristics");
                throw null;
            }
            Iterator it2 = set.iterator();
            while (it2.hasNext()) {
                try {
                    java.util.stream.Collector.Characteristics characteristics2 = (java.util.stream.Collector.Characteristics) it2.next();
                    if (characteristics2 == null) {
                        hVar = null;
                    } else if (characteristics2 == java.util.stream.Collector.Characteristics.CONCURRENT) {
                        hVar = h.CONCURRENT;
                    } else {
                        hVar = characteristics2 == java.util.stream.Collector.Characteristics.UNORDERED ? h.UNORDERED : h.IDENTITY_FINISH;
                    }
                    hashSet.add(hVar);
                } catch (ClassCastException e11) {
                    j$.util.g.a(e11, "java.util.stream.Collector.Characteristics");
                    throw null;
                }
            }
        }
        return hashSet;
    }

    public static j$.util.q r0(Function function) {
        j$.util.q qVar = new j$.util.q(6);
        qVar.f24999b = function;
        return qVar;
    }

    public static x1 s0(long j) {
        return (j < 0 || j >= 2147483639) ? new e3() : new d3(j);
    }

    public static y0 t0(j$.util.y0 y0Var) {
        return new y0(y0Var, z6.k(y0Var), false);
    }

    public static y1 u0(long j) {
        return (j < 0 || j >= 2147483639) ? new n3() : new m3(j);
    }

    public static j$.util.concurrent.t v0(u1 u1Var) {
        Objects.requireNonNull(null);
        Objects.requireNonNull(u1Var);
        return new j$.util.concurrent.t(a7.DOUBLE_VALUE, u1Var, new o1(u1Var, 2));
    }

    public static u5 w0(b0 b0Var, long j, long j10) {
        if (j >= 0) {
            return new u5(b0Var, l0(j10), j, j10);
        }
        throw new IllegalArgumentException("Skip must be non-negative: " + j);
    }

    public static j$.util.concurrent.t x0(u1 u1Var) {
        Objects.requireNonNull(null);
        Objects.requireNonNull(u1Var);
        return new j$.util.concurrent.t(a7.INT_VALUE, u1Var, new o1(u1Var, 1));
    }

    public static q5 y0(b1 b1Var, long j, long j10) {
        if (j >= 0) {
            return new q5(b1Var, l0(j10), j, j10);
        }
        throw new IllegalArgumentException("Skip must be non-negative: " + j);
    }

    public static j$.util.concurrent.t z0(u1 u1Var) {
        Objects.requireNonNull(null);
        Objects.requireNonNull(u1Var);
        return new j$.util.concurrent.t(a7.LONG_VALUE, u1Var, new o1(u1Var, 0));
    }

    public abstract z1 B0(long j, IntFunction intFunction);

    public abstract r4 E0();

    public abstract m5 F0(Spliterator spliterator, m5 m5Var);

    public abstract m5 G0(m5 m5Var);

    public abstract Spliterator H0(Spliterator spliterator);

    @Override // j$.util.stream.g8
    public Object f(a aVar, Spliterator spliterator) {
        r4 r4VarE0 = E0();
        aVar.F0(spliterator, r4VarE0);
        return r4VarE0.get();
    }

    public abstract void f0(Spliterator spliterator, m5 m5Var);

    public abstract boolean g0(Spliterator spliterator, m5 m5Var);

    @Override // j$.util.stream.g8
    public Object i(w3 w3Var, Spliterator spliterator) {
        return ((r4) new y4(this, w3Var, spliterator).invoke()).get();
    }

    public abstract h2 j0(Spliterator spliterator, boolean z10, IntFunction intFunction);

    public abstract long k0(Spliterator spliterator);

    @Override // j$.util.stream.g8
    public /* synthetic */ int v() {
        return 0;
    }
}
