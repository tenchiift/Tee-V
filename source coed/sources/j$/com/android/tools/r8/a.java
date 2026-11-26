package j$.com.android.tools.r8;

import j$.time.chrono.b;
import j$.time.chrono.b0;
import j$.time.chrono.h0;
import j$.time.chrono.i;
import j$.time.chrono.j;
import j$.time.chrono.m;
import j$.time.chrono.n;
import j$.time.chrono.p;
import j$.time.chrono.t;
import j$.time.chrono.w;
import j$.time.temporal.q;
import j$.time.temporal.r;
import j$.time.x;
import j$.util.Objects;
import j$.util.concurrent.ConcurrentHashMap;
import j$.util.concurrent.l;
import j$.util.function.e;
import java.util.AbstractMap;
import java.util.Arrays;
import java.util.Iterator;
import java.util.Map;
import java.util.ServiceConfigurationError;
import java.util.ServiceLoader;
import java.util.concurrent.ConcurrentMap;
import java.util.function.BiConsumer;
import java.util.function.Consumer;
import java.util.function.DoubleConsumer;
import java.util.function.LongConsumer;
import sun.misc.Unsafe;

/* JADX INFO: loaded from: classes2.dex */
public abstract /* synthetic */ class a {
    public static /* synthetic */ long A(long j, long j10) {
        long j11 = j / j10;
        return (j - (j10 * j11) != 0 && (((j ^ j10) >> 63) | 1) < 0) ? j11 - 1 : j11;
    }

    public static /* synthetic */ long B(long j, long j10) {
        long j11 = j - j10;
        if (((j10 ^ j) >= 0) || ((j ^ j11) >= 0)) {
            return j11;
        }
        throw new ArithmeticException();
    }

    public static String C(Object obj, Object obj2) {
        String string;
        String string2;
        String str = "null";
        if (obj == null || (string = obj.toString()) == null) {
            string = "null";
        }
        int length = string.length();
        if (obj2 != null && (string2 = obj2.toString()) != null) {
            str = string2;
        }
        int length2 = str.length();
        char[] cArr = new char[length + length2 + 1];
        string.getChars(0, length, cArr, 0);
        cArr[length] = '=';
        str.getChars(0, length2, cArr, length + 1);
        return new String(cArr);
    }

    public static m D(String str) {
        ConcurrentHashMap concurrentHashMap = j$.time.chrono.a.f24608a;
        Objects.requireNonNull(str, "id");
        while (true) {
            ConcurrentHashMap concurrentHashMap2 = j$.time.chrono.a.f24608a;
            m mVar = (m) concurrentHashMap2.get(str);
            if (mVar == null) {
                mVar = (m) j$.time.chrono.a.f24609b.get(str);
            }
            if (mVar != null) {
                return mVar;
            }
            if (concurrentHashMap2.get("ISO") == null) {
                p pVar = p.f24637l;
                pVar.getClass();
                j$.time.chrono.a.i(pVar, "Hijrah-umalqura");
                w wVar = w.f24655c;
                wVar.getClass();
                j$.time.chrono.a.i(wVar, "Japanese");
                b0 b0Var = b0.f24611c;
                b0Var.getClass();
                j$.time.chrono.a.i(b0Var, "Minguo");
                h0 h0Var = h0.f24627c;
                h0Var.getClass();
                j$.time.chrono.a.i(h0Var, "ThaiBuddhist");
                try {
                    for (j$.time.chrono.a aVar : Arrays.asList(new j$.time.chrono.a[0])) {
                        if (!aVar.h().equals("ISO")) {
                            j$.time.chrono.a.i(aVar, aVar.h());
                        }
                    }
                    t tVar = t.f24652c;
                    tVar.getClass();
                    j$.time.chrono.a.i(tVar, "ISO");
                } catch (Throwable th2) {
                    throw new ServiceConfigurationError(th2.getMessage(), th2);
                }
            } else {
                Iterator it = ServiceLoader.load(m.class).iterator();
                while (true) {
                    if (!it.hasNext()) {
                        throw new j$.time.a("Unknown chronology: " + str);
                    }
                    m mVar2 = (m) it.next();
                    if (str.equals(mVar2.h()) || str.equals(mVar2.n())) {
                        return mVar2;
                    }
                }
            }
        }
    }

    public static j$.time.temporal.m a(b bVar, j$.time.temporal.m mVar) {
        return mVar.c(bVar.x(), j$.time.temporal.a.EPOCH_DAY);
    }

    public static j$.util.concurrent.t b(BiConsumer biConsumer, BiConsumer biConsumer2) {
        Objects.requireNonNull(biConsumer2);
        return new j$.util.concurrent.t(1, biConsumer, biConsumer2);
    }

    public static j$.util.concurrent.t c(Consumer consumer, Consumer consumer2) {
        Objects.requireNonNull(consumer2);
        return new j$.util.concurrent.t(3, consumer, consumer2);
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [j$.util.function.b] */
    public static j$.util.function.b d(final DoubleConsumer doubleConsumer, final DoubleConsumer doubleConsumer2) {
        Objects.requireNonNull(doubleConsumer2);
        return new DoubleConsumer() { // from class: j$.util.function.b
            @Override // java.util.function.DoubleConsumer
            public final void accept(double d10) {
                doubleConsumer.accept(d10);
                doubleConsumer2.accept(d10);
            }

            public final /* synthetic */ DoubleConsumer andThen(DoubleConsumer doubleConsumer3) {
                return j$.com.android.tools.r8.a.d(this, doubleConsumer3);
            }
        };
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [j$.util.function.e] */
    public static e e(final LongConsumer longConsumer, final LongConsumer longConsumer2) {
        Objects.requireNonNull(longConsumer2);
        return new LongConsumer() { // from class: j$.util.function.e
            @Override // java.util.function.LongConsumer
            public final void accept(long j) {
                longConsumer.accept(j);
                longConsumer2.accept(j);
            }

            public final /* synthetic */ LongConsumer andThen(LongConsumer longConsumer3) {
                return j$.com.android.tools.r8.a.e(this, longConsumer3);
            }
        };
    }

    public static int f(b bVar, b bVar2) {
        int iCompare = Long.compare(bVar.x(), bVar2.x());
        if (iCompare != 0) {
            return iCompare;
        }
        return ((j$.time.chrono.a) bVar.a()).h().compareTo(bVar2.a().h());
    }

    public static int g(j$.time.chrono.e eVar, j$.time.chrono.e eVar2) {
        int iA = eVar.f().compareTo(eVar2.f());
        return (iA == 0 && (iA = eVar.b().compareTo(eVar2.b())) == 0) ? ((j$.time.chrono.a) eVar.a()).h().compareTo(eVar2.a().h()) : iA;
    }

    public static int h(j jVar, j jVar2) {
        int iCompare = Long.compare(jVar.B(), jVar2.B());
        return (iCompare == 0 && (iCompare = jVar.b().f24738d - jVar2.b().f24738d) == 0 && (iCompare = jVar.p().compareTo(jVar2.p())) == 0 && (iCompare = jVar.v().h().compareTo(jVar2.v().h())) == 0) ? ((j$.time.chrono.a) jVar.a()).h().compareTo(jVar2.a().h()) : iCompare;
    }

    public static void i(ConcurrentMap concurrentMap, BiConsumer biConsumer) {
        Objects.requireNonNull(biConsumer);
        for (Map.Entry entry : concurrentMap.entrySet()) {
            try {
                biConsumer.accept(entry.getKey(), entry.getValue());
            } catch (IllegalStateException unused) {
            }
        }
    }

    public static int j(j jVar, q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return r.a(jVar, qVar);
        }
        int i10 = i.f24628a[((j$.time.temporal.a) qVar).ordinal()];
        if (i10 != 1) {
            return i10 != 2 ? jVar.p().i(qVar) : jVar.g().f24804b;
        }
        throw new j$.time.temporal.t("Invalid field 'InstantSeconds' for get() method, use getLong() instead");
    }

    public static int k(n nVar, q qVar) {
        return qVar == j$.time.temporal.a.ERA ? nVar.getValue() : r.a(nVar, qVar);
    }

    public static long l(n nVar, q qVar) {
        if (qVar == j$.time.temporal.a.ERA) {
            return nVar.getValue();
        }
        if (qVar instanceof j$.time.temporal.a) {
            throw new j$.time.temporal.t(j$.time.b.a("Unsupported field: ", qVar));
        }
        return qVar.l(nVar);
    }

    public static boolean m(b bVar, q qVar) {
        if (qVar instanceof j$.time.temporal.a) {
            return ((j$.time.temporal.a) qVar).isDateBased();
        }
        return qVar != null && qVar.i(bVar);
    }

    public static boolean n(n nVar, q qVar) {
        if (qVar instanceof j$.time.temporal.a) {
            return qVar == j$.time.temporal.a.ERA;
        }
        return qVar != null && qVar.i(nVar);
    }

    public static Object o(b bVar, j$.time.format.b bVar2) {
        if (bVar2 == r.f24781a || bVar2 == r.f24785e || bVar2 == r.f24784d || bVar2 == r.f24787g) {
            return null;
        }
        if (bVar2 == r.f24782b) {
            return bVar.a();
        }
        return bVar2 == r.f24783c ? j$.time.temporal.b.DAYS : bVar2.a(bVar);
    }

    public static Object p(j$.time.chrono.e eVar, j$.time.format.b bVar) {
        if (bVar == r.f24781a || bVar == r.f24785e || bVar == r.f24784d) {
            return null;
        }
        if (bVar == r.f24787g) {
            return eVar.b();
        }
        if (bVar == r.f24782b) {
            return eVar.a();
        }
        return bVar == r.f24783c ? j$.time.temporal.b.NANOS : bVar.a(eVar);
    }

    public static Object q(j jVar, j$.time.format.b bVar) {
        if (bVar == r.f24785e || bVar == r.f24781a) {
            return jVar.v();
        }
        if (bVar == r.f24784d) {
            return jVar.g();
        }
        if (bVar == r.f24787g) {
            return jVar.b();
        }
        if (bVar == r.f24782b) {
            return jVar.a();
        }
        return bVar == r.f24783c ? j$.time.temporal.b.NANOS : bVar.a(jVar);
    }

    public static Object r(n nVar, j$.time.format.b bVar) {
        return bVar == r.f24783c ? j$.time.temporal.b.ERAS : r.c(nVar, bVar);
    }

    public static long s(j$.time.chrono.e eVar, x xVar) {
        Objects.requireNonNull(xVar, "offset");
        return ((eVar.f().x() * 86400) + ((long) eVar.b().O())) - ((long) xVar.f24804b);
    }

    public static long t(j jVar) {
        return ((jVar.f().x() * 86400) + ((long) jVar.b().O())) - ((long) jVar.g().f24804b);
    }

    public static m u(j$.time.temporal.n nVar) {
        Objects.requireNonNull(nVar, "temporal");
        Object objRequireNonNull = (m) nVar.l(r.f24782b);
        t tVar = t.f24652c;
        if (objRequireNonNull == null) {
            objRequireNonNull = Objects.requireNonNull(tVar, "defaultObj");
        }
        return (m) objRequireNonNull;
    }

    public static /* synthetic */ long v(long j, int i10) {
        long j10 = i10;
        int iNumberOfLeadingZeros = Long.numberOfLeadingZeros(~j10) + Long.numberOfLeadingZeros(j10) + Long.numberOfLeadingZeros(~j) + Long.numberOfLeadingZeros(j);
        if (iNumberOfLeadingZeros > 65) {
            return j * j10;
        }
        if (iNumberOfLeadingZeros >= 64) {
            if ((j10 != Long.MIN_VALUE) | (j >= 0)) {
                long j11 = j * j10;
                if (j == 0 || j11 / j == j10) {
                    return j11;
                }
            }
        }
        throw new ArithmeticException();
    }

    public static /* synthetic */ long w(long j, long j10) {
        long j11 = j + j10;
        if (((j10 ^ j) < 0) || ((j ^ j11) >= 0)) {
            return j11;
        }
        throw new ArithmeticException();
    }

    public static /* synthetic */ Map.Entry x(Object obj, Object obj2) {
        return new AbstractMap.SimpleImmutableEntry(Objects.requireNonNull(obj), Objects.requireNonNull(obj2));
    }

    public static /* synthetic */ boolean y(Unsafe unsafe, Object obj, long j, l lVar) {
        while (true) {
            Unsafe unsafe2 = unsafe;
            Object obj2 = obj;
            long j10 = j;
            l lVar2 = lVar;
            if (unsafe2.compareAndSwapObject(obj2, j10, (Object) null, lVar2)) {
                return true;
            }
            if (unsafe2.getObject(obj2, j10) != null) {
                return false;
            }
            unsafe = unsafe2;
            obj = obj2;
            j = j10;
            lVar = lVar2;
        }
    }

    public static /* synthetic */ long z(long j, long j10) {
        long j11 = j % j10;
        if (j11 == 0) {
            return 0L;
        }
        return (((j ^ j10) >> 63) | 1) > 0 ? j11 : j11 + j10;
    }
}
