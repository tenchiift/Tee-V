package j$.util.concurrent;

import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.io.ObjectStreamField;
import java.io.Serializable;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.util.AbstractMap;
import java.util.Arrays;
import java.util.Collection;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentMap;
import java.util.function.BiConsumer;
import java.util.function.BiFunction;

/* JADX INFO: loaded from: classes2.dex */
public class ConcurrentHashMap extends AbstractMap implements ConcurrentMap, Serializable, u {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final int f24856g = Runtime.getRuntime().availableProcessors();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final j$.sun.misc.a f24857h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final long f24858i;
    public static final long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final long f24859k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final long f24860l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final long f24861m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final int f24862n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final int f24863o;
    private static final ObjectStreamField[] serialPersistentFields;
    private static final long serialVersionUID = 7249069246763182397L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public volatile transient l[] f24864a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public volatile transient l[] f24865b;
    private volatile transient long baseCount;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public volatile transient c[] f24866c;
    private volatile transient int cellsBusy;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public transient i f24867d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public transient s f24868e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public transient e f24869f;
    private volatile transient int sizeCtl;
    private volatile transient int transferIndex;

    static {
        Class cls = Integer.TYPE;
        serialPersistentFields = new ObjectStreamField[]{new ObjectStreamField("segments", n[].class), new ObjectStreamField("segmentMask", cls), new ObjectStreamField("segmentShift", cls)};
        j$.sun.misc.a aVar = j$.sun.misc.a.f24594b;
        f24857h = aVar;
        f24858i = aVar.h(ConcurrentHashMap.class, "sizeCtl");
        j = aVar.h(ConcurrentHashMap.class, "transferIndex");
        f24859k = aVar.h(ConcurrentHashMap.class, "baseCount");
        f24860l = aVar.h(ConcurrentHashMap.class, "cellsBusy");
        f24861m = aVar.h(c.class, "value");
        f24862n = aVar.a(l[].class);
        int iB = aVar.b(l[].class);
        if (((iB - 1) & iB) != 0) {
            throw new ExceptionInInitializerError("array index scale not a power of two");
        }
        f24863o = 31 - Integer.numberOfLeadingZeros(iB);
    }

    public ConcurrentHashMap() {
    }

    public ConcurrentHashMap(int i10) {
        this(i10, 0.75f, 1);
    }

    public ConcurrentHashMap(int i10, float f10, int i11) {
        if (f10 <= 0.0f || i10 < 0 || i11 <= 0) {
            throw new IllegalArgumentException();
        }
        long j10 = (long) (((double) ((i10 < i11 ? i11 : i10) / f10)) + 1.0d);
        this.sizeCtl = j10 >= aw.cN ? 1073741824 : l((int) j10);
    }

    public ConcurrentHashMap(Map<? extends K, ? extends V> map) {
        this.sizeCtl = 16;
        putAll(map);
    }

    public static final boolean b(l[] lVarArr, int i10, l lVar) {
        j$.sun.misc.a aVar = f24857h;
        return j$.com.android.tools.r8.a.y(aVar.f24595a, lVarArr, (((long) i10) << f24863o) + ((long) f24862n), lVar);
    }

    public static Class c(Object obj) {
        Type[] actualTypeArguments;
        if (!(obj instanceof Comparable)) {
            return null;
        }
        Class<?> cls = obj.getClass();
        if (cls != String.class) {
            Type[] genericInterfaces = cls.getGenericInterfaces();
            if (genericInterfaces == null) {
                return null;
            }
            for (Type type : genericInterfaces) {
                if (type instanceof ParameterizedType) {
                    ParameterizedType parameterizedType = (ParameterizedType) type;
                    if (parameterizedType.getRawType() != Comparable.class || (actualTypeArguments = parameterizedType.getActualTypeArguments()) == null || actualTypeArguments.length != 1 || actualTypeArguments[0] != cls) {
                    }
                }
            }
            return null;
        }
        return cls;
    }

    public static final void h(l[] lVarArr, int i10, l lVar) {
        f24857h.j(lVarArr, (((long) i10) << f24863o) + ((long) f24862n), lVar);
    }

    public static final int i(int i10) {
        return (i10 ^ (i10 >>> 16)) & NetworkUtil.UNAVAILABLE;
    }

    public static final l k(l[] lVarArr, int i10) {
        return (l) f24857h.f(lVarArr, (((long) i10) << f24863o) + ((long) f24862n));
    }

    public static final int l(int i10) {
        int iNumberOfLeadingZeros = (-1) >>> Integer.numberOfLeadingZeros(i10 - 1);
        if (iNumberOfLeadingZeros < 0) {
            return 1;
        }
        if (iNumberOfLeadingZeros >= 1073741824) {
            return 1073741824;
        }
        return iNumberOfLeadingZeros + 1;
    }

    public static l p(r rVar) {
        l lVar = null;
        l lVar2 = null;
        for (l lVar3 = rVar; lVar3 != null; lVar3 = lVar3.f24889d) {
            l lVar4 = new l(lVar3.f24886a, lVar3.f24887b, lVar3.f24888c);
            if (lVar2 == null) {
                lVar = lVar4;
            } else {
                lVar2.f24889d = lVar4;
            }
            lVar2 = lVar4;
        }
        return lVar;
    }

    private void readObject(ObjectInputStream objectInputStream) throws ClassNotFoundException, IOException {
        long j10;
        long j11;
        Object obj;
        this.sizeCtl = -1;
        objectInputStream.defaultReadObject();
        long j12 = 0;
        long j13 = 0;
        l lVar = null;
        while (true) {
            Object object = objectInputStream.readObject();
            Object object2 = objectInputStream.readObject();
            j10 = 1;
            if (object == null || object2 == null) {
                break;
            }
            j13++;
            lVar = new l(i(object.hashCode()), object, object2, lVar);
        }
        if (j13 == 0) {
            this.sizeCtl = 0;
            return;
        }
        long j14 = (long) (((double) (j13 / 0.75f)) + 1.0d);
        int iL = j14 >= aw.cN ? 1073741824 : l((int) j14);
        l[] lVarArr = new l[iL];
        int i10 = iL - 1;
        while (lVar != null) {
            l lVar2 = lVar.f24889d;
            int i11 = lVar.f24886a;
            int i12 = i11 & i10;
            l lVarK = k(lVarArr, i12);
            boolean z10 = true;
            if (lVarK == null) {
                j11 = j10;
            } else {
                Object obj2 = lVar.f24887b;
                if (lVarK.f24886a < 0) {
                    if (((q) lVarK).e(i11, obj2, lVar.f24888c) == null) {
                        j12 += j10;
                    }
                    j11 = j10;
                } else {
                    j11 = j10;
                    int i13 = 0;
                    for (l lVar3 = lVarK; lVar3 != null; lVar3 = lVar3.f24889d) {
                        if (lVar3.f24886a == i11 && ((obj = lVar3.f24887b) == obj2 || (obj != null && obj2.equals(obj)))) {
                            z10 = false;
                            break;
                        }
                        i13++;
                    }
                    if (z10 && i13 >= 8) {
                        j12 += j11;
                        lVar.f24889d = lVarK;
                        l lVar4 = lVar;
                        r rVar = null;
                        r rVar2 = null;
                        while (lVar4 != null) {
                            r rVar3 = new r(lVar4.f24886a, lVar4.f24887b, lVar4.f24888c, null, null);
                            rVar3.f24910h = rVar2;
                            if (rVar2 == null) {
                                rVar = rVar3;
                            } else {
                                rVar2.f24889d = rVar3;
                            }
                            lVar4 = lVar4.f24889d;
                            rVar2 = rVar3;
                        }
                        h(lVarArr, i12, new q(rVar));
                    }
                }
                z10 = false;
            }
            if (z10) {
                j12 += j11;
                lVar.f24889d = lVarK;
                h(lVarArr, i12, lVar);
            }
            lVar = lVar2;
            j10 = j11;
        }
        this.f24864a = lVarArr;
        this.sizeCtl = iL - (iL >>> 2);
        this.baseCount = j12;
    }

    private void writeObject(ObjectOutputStream objectOutputStream) throws IOException {
        int i10 = 1;
        int i11 = 0;
        while (i10 < 16) {
            i11++;
            i10 <<= 1;
        }
        int i12 = 32 - i11;
        int i13 = i10 - 1;
        n[] nVarArr = new n[16];
        for (int i14 = 0; i14 < 16; i14++) {
            nVarArr[i14] = new n();
        }
        ObjectOutputStream.PutField putFieldPutFields = objectOutputStream.putFields();
        putFieldPutFields.put("segments", nVarArr);
        putFieldPutFields.put("segmentShift", i12);
        putFieldPutFields.put("segmentMask", i13);
        objectOutputStream.writeFields();
        l[] lVarArr = this.f24864a;
        if (lVarArr != null) {
            p pVar = new p(lVarArr, lVarArr.length, 0, lVarArr.length);
            while (true) {
                l lVarA = pVar.a();
                if (lVarA == null) {
                    break;
                }
                objectOutputStream.writeObject(lVarA.f24887b);
                objectOutputStream.writeObject(lVarA.f24888c);
            }
        }
        objectOutputStream.writeObject(null);
        objectOutputStream.writeObject(null);
    }

    /* JADX WARN: Code duplicated, block: B:124:0x019c  */
    /* JADX WARN: Code duplicated, block: B:149:0x01aa A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:150:0x014e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:45:0x00a4  */
    /* JADX WARN: Code duplicated, block: B:48:0x00b1  */
    /* JADX WARN: Code duplicated, block: B:6:0x0019  */
    /* JADX WARN: Code duplicated, block: B:73:0x00fc  */
    /* JADX WARN: Code duplicated, block: B:98:0x0141 A[Catch: all -> 0x014c, TRY_LEAVE, TryCatch #2 {all -> 0x014c, blocks: (B:96:0x013d, B:98:0x0141), top: B:132:0x013d }] */
    public final void a(long j10, int i10) {
        boolean zD;
        v vVar;
        int i11;
        c[] cVarArr;
        j$.sun.misc.a aVar;
        long j11;
        long j12;
        boolean z10;
        int length;
        boolean z11;
        int length2;
        int length3;
        c cVar;
        long j13;
        l[] lVarArr;
        int length4;
        l[] lVarArr2;
        ConcurrentHashMap concurrentHashMap = this;
        c[] cVarArr2 = concurrentHashMap.f24866c;
        if (cVarArr2 == null) {
            j$.sun.misc.a aVar2 = f24857h;
            long j14 = f24859k;
            long j15 = concurrentHashMap.baseCount;
            j13 = j15 + j10;
            if (!aVar2.d(concurrentHashMap, j14, j15, j13)) {
                if (cVarArr2 != null || (length3 = cVarArr2.length - 1) < 0 || (cVar = cVarArr2[length3 & ((ThreadLocalRandom) ThreadLocalRandom.f24872f.get()).f24875b]) == null) {
                    zD = true;
                } else {
                    j$.sun.misc.a aVar3 = f24857h;
                    long j16 = f24861m;
                    long j17 = cVar.value;
                    zD = aVar3.d(cVar, j16, j17, j17 + j10);
                    if (zD) {
                        if (i10 <= 1) {
                            return;
                        } else {
                            j13 = concurrentHashMap.j();
                        }
                    }
                }
                vVar = ThreadLocalRandom.f24872f;
                i11 = ((ThreadLocalRandom) vVar.get()).f24875b;
                if (i11 == 0) {
                    ThreadLocalRandom.d();
                    i11 = ((ThreadLocalRandom) vVar.get()).f24875b;
                    zD = true;
                }
                boolean z12 = zD;
                int i12 = i11;
                while (true) {
                    boolean z13 = false;
                    while (true) {
                        cVarArr = concurrentHashMap.f24866c;
                        if (cVarArr != null || (length = cVarArr.length) <= 0) {
                            if (concurrentHashMap.cellsBusy != 0 && concurrentHashMap.f24866c == cVarArr && f24857h.c(concurrentHashMap, f24860l, 0, 1)) {
                                try {
                                    if (concurrentHashMap.f24866c == cVarArr) {
                                        c[] cVarArr3 = new c[2];
                                        cVarArr3[i12 & 1] = new c(j10);
                                        concurrentHashMap.f24866c = cVarArr3;
                                        z10 = true;
                                    } else {
                                        z10 = false;
                                    }
                                    concurrentHashMap.cellsBusy = 0;
                                    if (z10) {
                                        return;
                                    }
                                } catch (Throwable th2) {
                                    concurrentHashMap.cellsBusy = 0;
                                    throw th2;
                                }
                            } else {
                                aVar = f24857h;
                                j11 = f24859k;
                                j12 = concurrentHashMap.baseCount;
                                if (aVar.d(concurrentHashMap, j11, j12, j12 + j10)) {
                                    return;
                                }
                            }
                            concurrentHashMap = this;
                        } else {
                            c cVar2 = cVarArr[(length - 1) & i12];
                            if (cVar2 != null) {
                                if (z12) {
                                    j$.sun.misc.a aVar4 = f24857h;
                                    long j18 = f24861m;
                                    long j19 = cVar2.value;
                                    if (!aVar4.d(cVar2, j18, j19, j19 + j10)) {
                                        if (concurrentHashMap.f24866c == cVarArr && length < f24856g) {
                                            if (!z13) {
                                                z13 = true;
                                            } else if (concurrentHashMap.cellsBusy == 0 && aVar4.c(concurrentHashMap, f24860l, 0, 1)) {
                                                break;
                                            }
                                        }
                                    } else {
                                        return;
                                    }
                                } else {
                                    z12 = true;
                                }
                                int i13 = (i12 << 13) ^ i12;
                                int i14 = i13 ^ (i13 >>> 17);
                                int i15 = i14 ^ (i14 << 5);
                                ((ThreadLocalRandom) ThreadLocalRandom.f24872f.get()).f24875b = i15;
                                i12 = i15;
                                concurrentHashMap = this;
                            } else if (concurrentHashMap.cellsBusy == 0) {
                                c cVar3 = new c(j10);
                                if (concurrentHashMap.cellsBusy == 0 && f24857h.c(concurrentHashMap, f24860l, 0, 1)) {
                                    try {
                                        c[] cVarArr4 = concurrentHashMap.f24866c;
                                        if (cVarArr4 == null || (length2 = cVarArr4.length) <= 0) {
                                            z11 = false;
                                        } else {
                                            int i16 = (length2 - 1) & i12;
                                            if (cVarArr4[i16] == null) {
                                                cVarArr4[i16] = cVar3;
                                                z11 = true;
                                            } else {
                                                z11 = false;
                                            }
                                        }
                                        concurrentHashMap.cellsBusy = 0;
                                        if (z11) {
                                            return;
                                        }
                                    } catch (Throwable th3) {
                                        concurrentHashMap.cellsBusy = 0;
                                        throw th3;
                                    }
                                }
                            }
                            z13 = false;
                            int i17 = (i12 << 13) ^ i12;
                            int i18 = i17 ^ (i17 >>> 17);
                            int i19 = i18 ^ (i18 << 5);
                            ((ThreadLocalRandom) ThreadLocalRandom.f24872f.get()).f24875b = i19;
                            i12 = i19;
                            concurrentHashMap = this;
                        }
                    }
                    try {
                        if (concurrentHashMap.f24866c == cVarArr) {
                            concurrentHashMap.f24866c = (c[]) Arrays.copyOf(cVarArr, length << 1);
                        }
                        concurrentHashMap.cellsBusy = 0;
                    } catch (Throwable th4) {
                        concurrentHashMap.cellsBusy = 0;
                        throw th4;
                    }
                }
            }
        } else {
            if (cVarArr2 != null) {
                zD = true;
            } else {
                zD = true;
            }
            vVar = ThreadLocalRandom.f24872f;
            i11 = ((ThreadLocalRandom) vVar.get()).f24875b;
            if (i11 == 0) {
                ThreadLocalRandom.d();
                i11 = ((ThreadLocalRandom) vVar.get()).f24875b;
                zD = true;
            }
            boolean z14 = zD;
            int i110 = i11;
            while (true) {
                boolean z15 = false;
                while (true) {
                    cVarArr = concurrentHashMap.f24866c;
                    if (cVarArr != null) {
                    }
                    if (concurrentHashMap.cellsBusy != 0) {
                        aVar = f24857h;
                        j11 = f24859k;
                        j12 = concurrentHashMap.baseCount;
                        if (aVar.d(concurrentHashMap, j11, j12, j12 + j10)) {
                            return;
                        }
                    } else {
                        aVar = f24857h;
                        j11 = f24859k;
                        j12 = concurrentHashMap.baseCount;
                        if (aVar.d(concurrentHashMap, j11, j12, j12 + j10)) {
                            return;
                        }
                    }
                    concurrentHashMap = this;
                }
                if (concurrentHashMap.f24866c == cVarArr) {
                    concurrentHashMap.f24866c = (c[]) Arrays.copyOf(cVarArr, length << 1);
                }
                concurrentHashMap.cellsBusy = 0;
            }
        }
        if (i10 < 0) {
            return;
        }
        while (true) {
            int i20 = concurrentHashMap.sizeCtl;
            if (j13 < i20 || (lVarArr = concurrentHashMap.f24864a) == null || (length4 = lVarArr.length) >= 1073741824) {
                return;
            }
            int iNumberOfLeadingZeros = Integer.numberOfLeadingZeros(length4) | 32768;
            if (i20 < 0) {
                if ((i20 >>> 16) != iNumberOfLeadingZeros || i20 == iNumberOfLeadingZeros + 1 || i20 == iNumberOfLeadingZeros + 65535 || (lVarArr2 = concurrentHashMap.f24865b) == null || concurrentHashMap.transferIndex <= 0) {
                    return;
                }
                if (f24857h.c(concurrentHashMap, f24858i, i20, i20 + 1)) {
                    concurrentHashMap.m(lVarArr, lVarArr2);
                }
            } else if (f24857h.c(concurrentHashMap, f24858i, i20, (iNumberOfLeadingZeros << 16) + 2)) {
                concurrentHashMap.m(lVarArr, null);
            }
            j13 = concurrentHashMap.j();
        }
    }

    @Override // java.util.AbstractMap, java.util.Map
    public void clear() {
        l lVarK;
        l lVar;
        l[] lVarArrD = this.f24864a;
        long j10 = 0;
        loop0: while (true) {
            int i10 = 0;
            while (true) {
                if (lVarArrD == null || i10 >= lVarArrD.length) {
                    break loop0;
                }
                lVarK = k(lVarArrD, i10);
                if (lVarK == null) {
                    i10++;
                } else {
                    int i11 = lVarK.f24886a;
                    if (i11 == -1) {
                        break;
                    }
                    synchronized (lVarK) {
                        try {
                            if (k(lVarArrD, i10) == lVarK) {
                                if (i11 >= 0) {
                                    lVar = lVarK;
                                } else {
                                    lVar = lVarK instanceof q ? ((q) lVarK).f24905f : null;
                                }
                                while (lVar != null) {
                                    j10--;
                                    lVar = lVar.f24889d;
                                }
                                h(lVarArrD, i10, null);
                                i10++;
                            }
                        } catch (Throwable th2) {
                            throw th2;
                        }
                    }
                }
            }
            lVarArrD = d(lVarArrD, lVarK);
        }
        if (j10 != 0) {
            a(j10, -1);
        }
    }

    /* JADX WARN: Bottom block not found for handler: all -> 0x0044 */
    @Override // java.util.Map, java.util.concurrent.ConcurrentMap, j$.util.Map
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final java.lang.Object compute(java.lang.Object r14, java.util.function.BiFunction r15) {
        /*
            Method dump skipped, instruction units count: 290
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: j$.util.concurrent.ConcurrentHashMap.compute(java.lang.Object, java.util.function.BiFunction):java.lang.Object");
    }

    /* JADX WARN: Bottom block not found for handler: all -> 0x0043 */
    @Override // java.util.Map, java.util.concurrent.ConcurrentMap, j$.util.Map
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final java.lang.Object computeIfAbsent(java.lang.Object r12, java.util.function.Function r13) {
        /*
            Method dump skipped, instruction units count: 257
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: j$.util.concurrent.ConcurrentHashMap.computeIfAbsent(java.lang.Object, java.util.function.Function):java.lang.Object");
    }

    @Override // java.util.Map, java.util.concurrent.ConcurrentMap, j$.util.Map
    public final Object computeIfPresent(Object obj, BiFunction biFunction) {
        r rVarB;
        Object obj2;
        if (obj == null || biFunction == null) {
            throw null;
        }
        int i10 = i(obj.hashCode());
        l[] lVarArrE = this.f24864a;
        int i11 = 0;
        Object objApply = null;
        int i12 = 0;
        while (true) {
            if (lVarArrE != null) {
                int length = lVarArrE.length;
                if (length != 0) {
                    int i13 = (length - 1) & i10;
                    l lVarK = k(lVarArrE, i13);
                    if (lVarK == null) {
                        break;
                    }
                    int i14 = lVarK.f24886a;
                    if (i14 == -1) {
                        lVarArrE = d(lVarArrE, lVarK);
                    } else {
                        synchronized (lVarK) {
                            try {
                                if (k(lVarArrE, i13) == lVarK) {
                                    if (i14 >= 0) {
                                        i12 = 1;
                                        l lVar = null;
                                        l lVar2 = lVarK;
                                        while (true) {
                                            if (lVar2.f24886a == i10 && ((obj2 = lVar2.f24887b) == obj || (obj2 != null && obj.equals(obj2)))) {
                                                objApply = biFunction.apply(obj, lVar2.f24888c);
                                                if (objApply == null) {
                                                    l lVar3 = lVar2.f24889d;
                                                    if (lVar != null) {
                                                        lVar.f24889d = lVar3;
                                                    } else {
                                                        h(lVarArrE, i13, lVar3);
                                                    }
                                                    i11 = -1;
                                                    break;
                                                }
                                                lVar2.f24888c = objApply;
                                                break;
                                            }
                                            l lVar4 = lVar2.f24889d;
                                            if (lVar4 == null) {
                                                break;
                                            }
                                            i12++;
                                            lVar = lVar2;
                                            lVar2 = lVar4;
                                        }
                                    } else if (lVarK instanceof q) {
                                        q qVar = (q) lVarK;
                                        r rVar = qVar.f24904e;
                                        if (rVar != null && (rVarB = rVar.b(i10, obj, null)) != null) {
                                            objApply = biFunction.apply(obj, rVarB.f24888c);
                                            if (objApply != null) {
                                                rVarB.f24888c = objApply;
                                            } else {
                                                if (qVar.f(rVarB)) {
                                                    h(lVarArrE, i13, p(qVar.f24905f));
                                                }
                                                i11 = -1;
                                            }
                                        }
                                        i12 = 2;
                                    } else if (lVarK instanceof m) {
                                        throw new IllegalStateException("Recursive update");
                                    }
                                }
                            } catch (Throwable th2) {
                                throw th2;
                            }
                        }
                        if (i12 != 0) {
                            break;
                        }
                    }
                }
            }
            lVarArrE = e();
        }
        if (i11 != 0) {
            a(i11, i12);
        }
        return objApply;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public boolean containsKey(Object obj) {
        return get(obj) != null;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final boolean containsValue(Object obj) {
        obj.getClass();
        l[] lVarArr = this.f24864a;
        if (lVarArr != null) {
            p pVar = new p(lVarArr, lVarArr.length, 0, lVarArr.length);
            while (true) {
                l lVarA = pVar.a();
                if (lVarA == null) {
                    break;
                }
                Object obj2 = lVarA.f24888c;
                if (obj2 == obj) {
                    return true;
                }
                if (obj2 != null && obj.equals(obj2)) {
                    return true;
                }
            }
        }
        return false;
    }

    public final l[] d(l[] lVarArr, l lVar) {
        int i10;
        if (!(lVar instanceof g)) {
            return this.f24864a;
        }
        l[] lVarArr2 = ((g) lVar).f24880e;
        int iNumberOfLeadingZeros = Integer.numberOfLeadingZeros(lVarArr.length) | 32768;
        while (lVarArr2 == this.f24865b && this.f24864a == lVarArr && (i10 = this.sizeCtl) < 0 && (i10 >>> 16) == iNumberOfLeadingZeros && i10 != iNumberOfLeadingZeros + 1 && i10 != 65535 + iNumberOfLeadingZeros && this.transferIndex > 0) {
            if (f24857h.c(this, f24858i, i10, i10 + 1)) {
                m(lVarArr, lVarArr2);
                return lVarArr2;
            }
        }
        return lVarArr2;
    }

    public final l[] e() {
        while (true) {
            l[] lVarArr = this.f24864a;
            if (lVarArr != null && lVarArr.length != 0) {
                return lVarArr;
            }
            int i10 = this.sizeCtl;
            if (i10 < 0) {
                Thread.yield();
            } else if (f24857h.c(this, f24858i, i10, -1)) {
                try {
                    l[] lVarArr2 = this.f24864a;
                    if (lVarArr2 == null || lVarArr2.length == 0) {
                        int i11 = i10 > 0 ? i10 : 16;
                        l[] lVarArr3 = new l[i11];
                        this.f24864a = lVarArr3;
                        i10 = i11 - (i11 >>> 2);
                        lVarArr2 = lVarArr3;
                    }
                    return lVarArr2;
                } finally {
                    this.sizeCtl = i10;
                }
            }
        }
    }

    @Override // java.util.AbstractMap, java.util.Map
    public Set<Map.Entry<K, V>> entrySet() {
        e eVar = this.f24869f;
        if (eVar != null) {
            return eVar;
        }
        e eVar2 = new e(this);
        this.f24869f = eVar2;
        return eVar2;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final boolean equals(Object obj) {
        Object value;
        Object obj2;
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof Map)) {
            return false;
        }
        Map map = (Map) obj;
        l[] lVarArr = this.f24864a;
        int length = lVarArr == null ? 0 : lVarArr.length;
        p pVar = new p(lVarArr, length, 0, length);
        while (true) {
            l lVarA = pVar.a();
            if (lVarA == null) {
                for (Map.Entry entry : map.entrySet()) {
                    Object key = entry.getKey();
                    if (key == null || (value = entry.getValue()) == null || (obj2 = get(key)) == null || (value != obj2 && !value.equals(obj2))) {
                        return false;
                    }
                }
                return true;
            }
            Object obj3 = lVarA.f24888c;
            Object obj4 = map.get(lVarA.f24887b);
            if (obj4 == null || (obj4 != obj3 && !obj4.equals(obj3))) {
                break;
            }
        }
        return false;
    }

    public final Object f(Object obj, Object obj2, boolean z10) {
        Object obj3;
        Object obj4;
        Object obj5;
        Object obj6;
        if (obj == null || obj2 == null) {
            throw null;
        }
        int i10 = i(obj.hashCode());
        l[] lVarArrE = this.f24864a;
        int i11 = 0;
        while (true) {
            if (lVarArrE != null) {
                int length = lVarArrE.length;
                if (length != 0) {
                    int i12 = (length - 1) & i10;
                    l lVarK = k(lVarArrE, i12);
                    if (lVarK != null) {
                        int i13 = lVarK.f24886a;
                        if (i13 == -1) {
                            lVarArrE = d(lVarArrE, lVarK);
                        } else {
                            if (z10 && i13 == i10 && (((obj5 = lVarK.f24887b) == obj || (obj5 != null && obj.equals(obj5))) && (obj6 = lVarK.f24888c) != null)) {
                                return obj6;
                            }
                            synchronized (lVarK) {
                                try {
                                    if (k(lVarArrE, i12) != lVarK) {
                                        obj3 = null;
                                    } else if (i13 >= 0) {
                                        i11 = 1;
                                        l lVar = lVarK;
                                        while (true) {
                                            if (lVar.f24886a != i10 || ((obj4 = lVar.f24887b) != obj && (obj4 == null || !obj.equals(obj4)))) {
                                                l lVar2 = lVar.f24889d;
                                                if (lVar2 == null) {
                                                    lVar.f24889d = new l(i10, obj, obj2);
                                                    obj3 = null;
                                                } else {
                                                    i11++;
                                                    lVar = lVar2;
                                                }
                                            } else {
                                                obj3 = lVar.f24888c;
                                                if (!z10) {
                                                    lVar.f24888c = obj2;
                                                }
                                            }
                                        }
                                    } else if (lVarK instanceof q) {
                                        r rVarE = ((q) lVarK).e(i10, obj, obj2);
                                        if (rVarE != null) {
                                            Object obj7 = rVarE.f24888c;
                                            if (!z10) {
                                                rVarE.f24888c = obj2;
                                            }
                                            obj3 = obj7;
                                        } else {
                                            obj3 = null;
                                        }
                                        i11 = 2;
                                    } else {
                                        if (lVarK instanceof m) {
                                            throw new IllegalStateException("Recursive update");
                                        }
                                        obj3 = null;
                                    }
                                } catch (Throwable th2) {
                                    throw th2;
                                }
                            }
                            if (i11 != 0) {
                                if (i11 >= 8) {
                                    n(lVarArrE, i12);
                                }
                                if (obj3 == null) {
                                    break;
                                }
                                return obj3;
                            }
                        }
                    } else if (b(lVarArrE, i12, new l(i10, obj, obj2))) {
                        break;
                    }
                }
            }
            lVarArrE = e();
        }
        a(1L, i11);
        return null;
    }

    @Override // java.util.Map, java.util.concurrent.ConcurrentMap, j$.util.Map
    public final void forEach(BiConsumer biConsumer) {
        biConsumer.getClass();
        l[] lVarArr = this.f24864a;
        if (lVarArr == null) {
            return;
        }
        p pVar = new p(lVarArr, lVarArr.length, 0, lVarArr.length);
        while (true) {
            l lVarA = pVar.a();
            if (lVarA == null) {
                return;
            } else {
                biConsumer.accept(lVarA.f24887b, lVarA.f24888c);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:67:0x00b0 A[PHI: r7
      0x00b0: PHI (r7v3 boolean) = 
      (r7v1 boolean)
      (r7v4 boolean)
      (r7v4 boolean)
      (r7v4 boolean)
      (r7v4 boolean)
      (r7v4 boolean)
      (r7v4 boolean)
      (r7v4 boolean)
     binds: [B:66:0x00af, B:47:0x0077, B:49:0x007d, B:53:0x0085, B:55:0x008b, B:42:0x0069, B:32:0x004b, B:34:0x0051] A[DONT_GENERATE, DONT_INLINE]] */
    public final Object g(Object obj, Object obj2, Object obj3) {
        int length;
        int i10;
        l lVarK;
        boolean z10;
        Object obj4;
        r rVarB;
        Object obj5;
        int i11 = i(obj.hashCode());
        l[] lVarArrD = this.f24864a;
        while (lVarArrD != null && (length = lVarArrD.length) != 0 && (lVarK = k(lVarArrD, (i10 = (length - 1) & i11))) != null) {
            int i12 = lVarK.f24886a;
            if (i12 == -1) {
                lVarArrD = d(lVarArrD, lVarK);
            } else {
                synchronized (lVarK) {
                    try {
                        if (k(lVarArrD, i10) == lVarK) {
                            z10 = true;
                            if (i12 >= 0) {
                                l lVar = null;
                                l lVar2 = lVarK;
                                while (true) {
                                    if (lVar2.f24886a != i11 || ((obj5 = lVar2.f24887b) != obj && (obj5 == null || !obj.equals(obj5)))) {
                                        l lVar3 = lVar2.f24889d;
                                        if (lVar3 != null) {
                                            lVar = lVar2;
                                            lVar2 = lVar3;
                                        }
                                    } else {
                                        obj4 = lVar2.f24888c;
                                        if (obj3 == null || obj3 == obj4 || (obj4 != null && obj3.equals(obj4))) {
                                            if (obj2 != null) {
                                                lVar2.f24888c = obj2;
                                            } else if (lVar != null) {
                                                lVar.f24889d = lVar2.f24889d;
                                            } else {
                                                h(lVarArrD, i10, lVar2.f24889d);
                                            }
                                        }
                                    }
                                    obj4 = null;
                                }
                            } else if (lVarK instanceof q) {
                                q qVar = (q) lVarK;
                                r rVar = qVar.f24904e;
                                if (rVar == null || (rVarB = rVar.b(i11, obj, null)) == null) {
                                    obj4 = null;
                                } else {
                                    obj4 = rVarB.f24888c;
                                    if (obj3 != null && obj3 != obj4 && (obj4 == null || !obj3.equals(obj4))) {
                                        obj4 = null;
                                    } else if (obj2 != null) {
                                        rVarB.f24888c = obj2;
                                    } else if (qVar.f(rVarB)) {
                                        h(lVarArrD, i10, p(qVar.f24905f));
                                    }
                                }
                            } else {
                                if (lVarK instanceof m) {
                                    throw new IllegalStateException("Recursive update");
                                }
                                z10 = false;
                                obj4 = null;
                            }
                        } else {
                            z10 = false;
                            obj4 = null;
                        }
                    } catch (Throwable th2) {
                        throw th2;
                    }
                }
                if (z10) {
                    if (obj4 == null) {
                        break;
                    }
                    if (obj2 == null) {
                        a(-1L, -1);
                    }
                    return obj4;
                }
            }
        }
        return null;
    }

    /* JADX WARN: Type inference failed for: r4v6, types: [V, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r4v8, types: [V, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r4v9, types: [V, java.lang.Object] */
    @Override // java.util.AbstractMap, java.util.Map
    public V get(Object obj) {
        int length;
        l lVarK;
        Object obj2;
        int i10 = i(obj.hashCode());
        l[] lVarArr = this.f24864a;
        if (lVarArr == null || (length = lVarArr.length) <= 0 || (lVarK = k(lVarArr, (length - 1) & i10)) == null) {
            return null;
        }
        int i11 = lVarK.f24886a;
        if (i11 == i10) {
            Object obj3 = lVarK.f24887b;
            if (obj3 == obj || (obj3 != null && obj.equals(obj3))) {
                return lVarK.f24888c;
            }
        } else if (i11 < 0) {
            l lVarA = lVarK.a(i10, obj);
            if (lVarA != null) {
                return lVarA.f24888c;
            }
            return null;
        }
        while (true) {
            lVarK = lVarK.f24889d;
            if (lVarK == null) {
                return null;
            }
            if (lVarK.f24886a == i10 && ((obj2 = lVarK.f24887b) == obj || (obj2 != null && obj.equals(obj2)))) {
                return lVarK.f24888c;
            }
        }
    }

    @Override // java.util.Map, java.util.concurrent.ConcurrentMap, j$.util.Map
    public final Object getOrDefault(Object obj, Object obj2) {
        Object obj3 = get(obj);
        return obj3 == null ? obj2 : obj3;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final int hashCode() {
        l[] lVarArr = this.f24864a;
        int iHashCode = 0;
        if (lVarArr != null) {
            p pVar = new p(lVarArr, lVarArr.length, 0, lVarArr.length);
            while (true) {
                l lVarA = pVar.a();
                if (lVarA == null) {
                    break;
                }
                iHashCode += lVarA.f24888c.hashCode() ^ lVarA.f24887b.hashCode();
            }
        }
        return iHashCode;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public boolean isEmpty() {
        return j() <= 0;
    }

    public final long j() {
        c[] cVarArr = this.f24866c;
        long j10 = this.baseCount;
        if (cVarArr != null) {
            for (c cVar : cVarArr) {
                if (cVar != null) {
                    j10 += cVar.value;
                }
            }
        }
        return j10;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public Set<K> keySet() {
        i iVar = this.f24867d;
        if (iVar != null) {
            return iVar;
        }
        i iVar2 = new i(this);
        this.f24867d = iVar2;
        return iVar2;
    }

    public final void m(l[] lVarArr, l[] lVarArr2) {
        l[] lVarArr3;
        int i10;
        int i11;
        int i12;
        l lVar;
        ConcurrentHashMap concurrentHashMap = this;
        int length = lVarArr.length;
        int i13 = f24856g;
        int i14 = i13 > 1 ? (length >>> 3) / i13 : length;
        int i15 = i14 < 16 ? 16 : i14;
        if (lVarArr2 == null) {
            try {
                l[] lVarArr4 = new l[length << 1];
                concurrentHashMap.f24865b = lVarArr4;
                concurrentHashMap.transferIndex = length;
                lVarArr3 = lVarArr4;
            } catch (Throwable unused) {
                concurrentHashMap.sizeCtl = NetworkUtil.UNAVAILABLE;
                return;
            }
        } else {
            lVarArr3 = lVarArr2;
        }
        int length2 = lVarArr3.length;
        g gVar = new g(lVarArr3);
        int i16 = 0;
        int i17 = 0;
        boolean zB = true;
        boolean z10 = false;
        while (true) {
            if (zB) {
                int i18 = i16 - 1;
                if (i18 >= i17 || z10) {
                    i17 = i17;
                    i16 = i18;
                    zB = false;
                } else {
                    int i19 = concurrentHashMap.transferIndex;
                    if (i19 <= 0) {
                        i16 = -1;
                    } else {
                        j$.sun.misc.a aVar = f24857h;
                        int i20 = i17;
                        long j10 = j;
                        if (i19 > i15) {
                            i11 = i19 - i15;
                            i10 = i18;
                        } else {
                            i10 = i18;
                            i11 = 0;
                        }
                        boolean zC = aVar.c(concurrentHashMap, j10, i19, i11);
                        i17 = i11;
                        if (zC) {
                            i16 = i19 - 1;
                        } else {
                            i17 = i20;
                            i16 = i10;
                        }
                    }
                    zB = false;
                }
            } else {
                int i21 = i17;
                r rVar = null;
                l lVar2 = null;
                if (i16 < 0 || i16 >= length || (i12 = i16 + length) >= length2) {
                    length = length;
                    i15 = i15;
                    if (z10) {
                        concurrentHashMap.f24865b = null;
                        concurrentHashMap.f24864a = lVarArr3;
                        concurrentHashMap.sizeCtl = (length << 1) - (length >>> 1);
                        return;
                    }
                    int i22 = i16;
                    j$.sun.misc.a aVar2 = f24857h;
                    long j11 = f24858i;
                    int i23 = concurrentHashMap.sizeCtl;
                    if (!aVar2.c(concurrentHashMap, j11, i23, i23 - 1)) {
                        i16 = i22;
                    } else {
                        if (i23 - 2 != ((Integer.numberOfLeadingZeros(length) | 32768) << 16)) {
                            return;
                        }
                        i16 = length;
                        zB = true;
                        z10 = true;
                    }
                } else {
                    l lVarK = k(lVarArr, i16);
                    if (lVarK == null) {
                        zB = b(lVarArr, i16, gVar);
                    } else {
                        int i24 = lVarK.f24886a;
                        if (i24 == -1) {
                            zB = true;
                        } else {
                            synchronized (lVarK) {
                                try {
                                    if (k(lVarArr, i16) == lVarK) {
                                        if (i24 >= 0) {
                                            int i25 = i24 & length;
                                            l lVar3 = lVarK;
                                            for (l lVar4 = lVarK.f24889d; lVar4 != null; lVar4 = lVar4.f24889d) {
                                                int i26 = lVar4.f24886a & length;
                                                if (i26 != i25) {
                                                    lVar3 = lVar4;
                                                    i25 = i26;
                                                }
                                            }
                                            if (i25 == 0) {
                                                lVar = null;
                                                lVar2 = lVar3;
                                            } else {
                                                lVar = lVar3;
                                            }
                                            l lVar5 = lVarK;
                                            while (lVar5 != lVar3) {
                                                int i27 = lVar5.f24886a;
                                                Object obj = lVar5.f24887b;
                                                int i28 = length;
                                                Object obj2 = lVar5.f24888c;
                                                if ((i27 & i28) == 0) {
                                                    lVar2 = new l(i27, obj, obj2, lVar2);
                                                } else {
                                                    lVar = new l(i27, obj, obj2, lVar);
                                                }
                                                lVar5 = lVar5.f24889d;
                                                length = i28;
                                                i15 = i15;
                                            }
                                            length = length;
                                            i15 = i15;
                                            h(lVarArr3, i16, lVar2);
                                            h(lVarArr3, i12, lVar);
                                            h(lVarArr, i16, gVar);
                                        } else {
                                            length = length;
                                            i15 = i15;
                                            if (lVarK instanceof q) {
                                                q qVar = (q) lVarK;
                                                r rVar2 = null;
                                                r rVar3 = null;
                                                l lVar6 = qVar.f24905f;
                                                int i29 = 0;
                                                int i30 = 0;
                                                r rVar4 = null;
                                                while (lVar6 != null) {
                                                    q qVar2 = qVar;
                                                    int i31 = lVar6.f24886a;
                                                    r rVar5 = new r(i31, lVar6.f24887b, lVar6.f24888c, null, null);
                                                    if ((i31 & length) == 0) {
                                                        rVar5.f24910h = rVar3;
                                                        if (rVar3 == null) {
                                                            rVar = rVar5;
                                                        } else {
                                                            rVar3.f24889d = rVar5;
                                                        }
                                                        i29++;
                                                        rVar3 = rVar5;
                                                    } else {
                                                        rVar5.f24910h = rVar2;
                                                        if (rVar2 == null) {
                                                            rVar4 = rVar5;
                                                        } else {
                                                            rVar2.f24889d = rVar5;
                                                        }
                                                        i30++;
                                                        rVar2 = rVar5;
                                                    }
                                                    lVar6 = lVar6.f24889d;
                                                    qVar = qVar2;
                                                }
                                                q qVar3 = qVar;
                                                l lVarP = i29 <= 6 ? p(rVar) : i30 != 0 ? new q(rVar) : qVar3;
                                                l lVarP2 = i30 <= 6 ? p(rVar4) : i29 != 0 ? new q(rVar4) : qVar3;
                                                h(lVarArr3, i16, lVarP);
                                                h(lVarArr3, i12, lVarP2);
                                                h(lVarArr, i16, gVar);
                                            }
                                        }
                                        zB = true;
                                    } else {
                                        length = length;
                                        i15 = i15;
                                    }
                                } catch (Throwable th2) {
                                    throw th2;
                                }
                            }
                        }
                    }
                }
                concurrentHashMap = this;
                i17 = i21;
                length = length;
                i15 = i15;
            }
        }
    }

    @Override // java.util.Map, java.util.concurrent.ConcurrentMap, j$.util.Map
    public final Object merge(Object obj, Object obj2, BiFunction biFunction) {
        int i10;
        Object obj3;
        Object obj4 = obj2;
        if (obj == null || obj4 == null || biFunction == null) {
            throw null;
        }
        int i11 = i(obj.hashCode());
        l[] lVarArrE = this.f24864a;
        int i12 = 0;
        Object obj5 = null;
        int i13 = 0;
        while (true) {
            if (lVarArrE != null) {
                int length = lVarArrE.length;
                if (length != 0) {
                    int i14 = (length - 1) & i11;
                    l lVarK = k(lVarArrE, i14);
                    i10 = 1;
                    if (lVarK != null) {
                        int i15 = lVarK.f24886a;
                        if (i15 == -1) {
                            lVarArrE = d(lVarArrE, lVarK);
                        } else {
                            synchronized (lVarK) {
                                try {
                                    if (k(lVarArrE, i14) == lVarK) {
                                        if (i15 >= 0) {
                                            l lVar = null;
                                            l lVar2 = lVarK;
                                            i12 = 1;
                                            while (true) {
                                                if (lVar2.f24886a == i11 && ((obj3 = lVar2.f24887b) == obj || (obj3 != null && obj.equals(obj3)))) {
                                                    Object objApply = biFunction.apply(lVar2.f24888c, obj4);
                                                    if (objApply == null) {
                                                        l lVar3 = lVar2.f24889d;
                                                        if (lVar != null) {
                                                            lVar.f24889d = lVar3;
                                                        } else {
                                                            h(lVarArrE, i14, lVar3);
                                                        }
                                                        obj5 = objApply;
                                                        i13 = -1;
                                                        break;
                                                    }
                                                    lVar2.f24888c = objApply;
                                                    obj5 = objApply;
                                                    break;
                                                }
                                                l lVar4 = lVar2.f24889d;
                                                if (lVar4 == null) {
                                                    lVar2.f24889d = new l(i11, obj, obj4);
                                                    obj5 = obj4;
                                                    i13 = 1;
                                                    break;
                                                }
                                                i12++;
                                                lVar = lVar2;
                                                lVar2 = lVar4;
                                            }
                                        } else if (lVarK instanceof q) {
                                            q qVar = (q) lVarK;
                                            r rVar = qVar.f24904e;
                                            r rVarB = rVar == null ? null : rVar.b(i11, obj, null);
                                            Object objApply2 = rVarB == null ? obj4 : biFunction.apply(rVarB.f24888c, obj4);
                                            if (objApply2 != null) {
                                                if (rVarB != null) {
                                                    rVarB.f24888c = objApply2;
                                                } else {
                                                    qVar.e(i11, obj, objApply2);
                                                    i13 = 1;
                                                }
                                            } else if (rVarB != null) {
                                                if (qVar.f(rVarB)) {
                                                    h(lVarArrE, i14, p(qVar.f24905f));
                                                }
                                                i13 = -1;
                                            }
                                            i12 = 2;
                                            obj5 = objApply2;
                                        } else if (lVarK instanceof m) {
                                            throw new IllegalStateException("Recursive update");
                                        }
                                    }
                                } catch (Throwable th2) {
                                    throw th2;
                                }
                            }
                            if (i12 != 0) {
                                if (i12 >= 8) {
                                    n(lVarArrE, i14);
                                }
                                i10 = i13;
                                obj4 = obj5;
                                break;
                            }
                        }
                    } else if (b(lVarArrE, i14, new l(i11, obj, obj4))) {
                        break;
                    }
                }
            }
            lVarArrE = e();
        }
        if (i10 != 0) {
            a(i10, i12);
        }
        return obj4;
    }

    public final void n(l[] lVarArr, int i10) {
        int length = lVarArr.length;
        if (length < 64) {
            o(length << 1);
            return;
        }
        l lVarK = k(lVarArr, i10);
        if (lVarK == null || lVarK.f24886a < 0) {
            return;
        }
        synchronized (lVarK) {
            try {
                if (k(lVarArr, i10) == lVarK) {
                    r rVar = null;
                    r rVar2 = null;
                    l lVar = lVarK;
                    while (lVar != null) {
                        r rVar3 = new r(lVar.f24886a, lVar.f24887b, lVar.f24888c, null, null);
                        rVar3.f24910h = rVar2;
                        if (rVar2 == null) {
                            rVar = rVar3;
                        } else {
                            rVar2.f24889d = rVar3;
                        }
                        lVar = lVar.f24889d;
                        rVar2 = rVar3;
                    }
                    h(lVarArr, i10, new q(rVar));
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void o(int i10) {
        int length;
        int iL = i10 >= 536870912 ? 1073741824 : l(i10 + (i10 >>> 1) + 1);
        while (true) {
            int i11 = this.sizeCtl;
            if (i11 < 0) {
                break;
            }
            l[] lVarArr = this.f24864a;
            if (lVarArr == null || (length = lVarArr.length) == 0) {
                int i12 = i11 > iL ? i11 : iL;
                if (f24857h.c(this, f24858i, i11, -1)) {
                    try {
                        if (this.f24864a == lVarArr) {
                            this.f24864a = new l[i12];
                            i11 = i12 - (i12 >>> 2);
                        }
                        this.sizeCtl = i11;
                    } catch (Throwable th2) {
                        this.sizeCtl = i11;
                        throw th2;
                    }
                } else {
                    continue;
                }
            } else if (iL <= i11 || length >= 1073741824) {
                break;
            } else if (lVarArr == this.f24864a) {
                if (f24857h.c(this, f24858i, i11, ((Integer.numberOfLeadingZeros(length) | 32768) << 16) + 2)) {
                    m(lVarArr, null);
                }
            }
        }
    }

    /* JADX WARN: Type inference failed for: r2v1, types: [V, java.lang.Object] */
    @Override // java.util.AbstractMap, java.util.Map
    public V put(K k10, V v3) {
        return f(k10, v3, false);
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final void putAll(Map map) {
        o(map.size());
        for (Map.Entry entry : map.entrySet()) {
            f(entry.getKey(), entry.getValue(), false);
        }
    }

    /* JADX WARN: Type inference failed for: r2v1, types: [V, java.lang.Object] */
    @Override // java.util.Map, java.util.concurrent.ConcurrentMap, j$.util.Map
    public V putIfAbsent(K k10, V v3) {
        return f(k10, v3, true);
    }

    /* JADX WARN: Type inference failed for: r2v1, types: [V, java.lang.Object] */
    @Override // java.util.AbstractMap, java.util.Map
    public V remove(Object obj) {
        return g(obj, null, null);
    }

    @Override // java.util.Map, java.util.concurrent.ConcurrentMap, j$.util.Map
    public boolean remove(Object obj, Object obj2) {
        obj.getClass();
        return (obj2 == null || g(obj, null, obj2) == null) ? false : true;
    }

    @Override // java.util.Map, java.util.concurrent.ConcurrentMap, j$.util.Map
    public final Object replace(Object obj, Object obj2) {
        if (obj == null || obj2 == null) {
            throw null;
        }
        return g(obj, obj2, null);
    }

    @Override // java.util.Map, java.util.concurrent.ConcurrentMap, j$.util.Map
    public final boolean replace(Object obj, Object obj2, Object obj3) {
        if (obj == null || obj2 == null || obj3 == null) {
            throw null;
        }
        return g(obj, obj3, obj2) != null;
    }

    @Override // java.util.Map, java.util.concurrent.ConcurrentMap, j$.util.Map
    public final void replaceAll(BiFunction biFunction) {
        biFunction.getClass();
        l[] lVarArr = this.f24864a;
        if (lVarArr == null) {
            return;
        }
        p pVar = new p(lVarArr, lVarArr.length, 0, lVarArr.length);
        while (true) {
            l lVarA = pVar.a();
            if (lVarA == null) {
                return;
            }
            Object obj = lVarA.f24888c;
            Object obj2 = lVarA.f24887b;
            do {
                Object objApply = biFunction.apply(obj2, obj);
                objApply.getClass();
                if (g(obj2, objApply, obj) != null) {
                    break;
                } else {
                    obj = get(obj2);
                }
            } while (obj != null);
        }
    }

    @Override // java.util.AbstractMap, java.util.Map
    public int size() {
        long j10 = j();
        if (j10 < 0) {
            return 0;
        }
        return j10 > 2147483647L ? NetworkUtil.UNAVAILABLE : (int) j10;
    }

    @Override // java.util.AbstractMap
    public final String toString() {
        l[] lVarArr = this.f24864a;
        int length = lVarArr == null ? 0 : lVarArr.length;
        p pVar = new p(lVarArr, length, 0, length);
        StringBuilder sb2 = new StringBuilder("{");
        l lVarA = pVar.a();
        if (lVarA != null) {
            while (true) {
                Object obj = lVarA.f24887b;
                Object obj2 = lVarA.f24888c;
                if (obj == this) {
                    obj = "(this Map)";
                }
                sb2.append(obj);
                sb2.append('=');
                if (obj2 == this) {
                    obj2 = "(this Map)";
                }
                sb2.append(obj2);
                lVarA = pVar.a();
                if (lVarA == null) {
                    break;
                }
                sb2.append(", ");
            }
        }
        sb2.append('}');
        return sb2.toString();
    }

    @Override // java.util.AbstractMap, java.util.Map
    public Collection<V> values() {
        s sVar = this.f24868e;
        if (sVar != null) {
            return sVar;
        }
        s sVar2 = new s(this);
        this.f24868e = sVar2;
        return sVar2;
    }
}
