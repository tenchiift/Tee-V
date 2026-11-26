package vh;

import ah.e2;
import ah.i5;
import ah.v1;
import com.huawei.hms.framework.common.NetworkUtil;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.TreeSet;
import kg.f3;
import kg.g3;

/* JADX INFO: loaded from: classes4.dex */
public final class c0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static volatile boolean f35792a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static volatile boolean f35793b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static volatile boolean f35794c;

    public static final class a implements Comparator<Object> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final b f35795a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final b f35796b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final boolean f35797c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final b f35798d;

        public a(b bVar, b bVar2) {
            boolean zL = g3.f26656c0.l(true);
            g3.a aVar = g3.f26686i;
            String strC = f3.f26607d0.c();
            strC = strC == null ? g3.f26646a0.y(true) : strC;
            b bVar3 = b.f35799a;
            aVar.getClass();
            b bVarM = g3.a.m(strC);
            this.f35795a = bVar;
            this.f35796b = bVar2;
            this.f35797c = zL;
            this.f35798d = bVarM;
        }

        @Override // java.util.Comparator
        public final int compare(Object obj, Object obj2) {
            if (obj == null && obj2 == null) {
                return 0;
            }
            if (obj == null && obj2 != null) {
                return -1;
            }
            if (obj2 == null) {
                return 1;
            }
            if (obj instanceof ng.h) {
                return c0.d((ng.h) obj, obj2);
            }
            if (obj instanceof ng.e) {
                return c0.a((ng.e) obj, obj2, this.f35795a, this.f35797c, this.f35796b);
            }
            if (obj instanceof ng.c) {
                return c0.c((ng.c) obj, obj2, this.f35798d);
            }
            if (obj instanceof jh.j) {
                return c0.b((jh.j) obj, obj2);
            }
            return 0;
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final b f35799a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final b f35800b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final b f35801c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final b f35802d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final /* synthetic */ b[] f35803e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static final /* synthetic */ jc.a f35804f;

        static {
            b bVar = new b("Frequency", 0);
            f35799a = bVar;
            b bVar2 = new b("Provider", 1);
            f35800b = bVar2;
            b bVar3 = new b("Name", 2);
            f35801c = bVar3;
            b bVar4 = new b("Number", 3);
            f35802d = bVar4;
            b[] bVarArr = {bVar, bVar2, bVar3, bVar4};
            f35803e = bVarArr;
            f35804f = new jc.a(bVarArr);
        }

        public b() {
            throw null;
        }

        public static b valueOf(String str) {
            return (b) Enum.valueOf(b.class, str);
        }

        public static b[] values() {
            return (b[]) f35803e.clone();
        }
    }

    public static int a(ng.e eVar, Object obj, b bVar, boolean z10, b bVar2) {
        int iB = 0;
        int iCompare = -1;
        if (!(obj instanceof ng.e)) {
            return ((obj instanceof ng.h) || (obj instanceof ng.i) || (obj instanceof jh.j)) ? -1 : 0;
        }
        e2.f761a.getClass();
        v1 v1Var = e2.f769i;
        v1Var.getClass();
        Integer numG = v1.g(eVar);
        int iIntValue = NetworkUtil.UNAVAILABLE;
        int iIntValue2 = numG != null ? numG.intValue() : NetworkUtil.UNAVAILABLE;
        ng.e eVar2 = (ng.e) obj;
        Integer numG2 = v1.g(eVar2);
        if (numG2 != null) {
            iIntValue = numG2.intValue();
        }
        int iB2 = kotlin.jvm.internal.l.b(iIntValue2, iIntValue);
        Integer numValueOf = Integer.valueOf(iB2);
        if (iB2 == 0) {
            numValueOf = null;
        }
        if (numValueOf != null) {
            return numValueOf.intValue();
        }
        boolean zH = v1.h(eVar);
        boolean zH2 = v1.h(eVar2);
        if (z10) {
            if (zH && !zH2) {
                return -1;
            }
            if (zH2 && !zH) {
                return 1;
            }
        }
        int iOrdinal = bVar.ordinal();
        if (iOrdinal == 0) {
            double dO = eVar.j;
            if (dO <= 0.0d) {
                dO = v1.o(eVar);
            }
            double dO2 = eVar2.j;
            if (dO2 <= 0.0d) {
                dO2 = v1.o(eVar2);
            }
            iCompare = Double.compare(dO2, dO);
        } else if (iOrdinal == 1) {
            iCompare = kotlin.jvm.internal.l.b(v1.f(eVar), v1.f(eVar2));
        } else if (iOrdinal == 2) {
            iCompare = i5.b(eVar.f29045c, eVar2.f29045c);
        } else {
            if (iOrdinal != 3) {
                throw new cc.h();
            }
            int iJ = (f35792a || (f35793b && zH)) ? 0 : v1.j(v1Var, eVar, null, 2);
            int iJ2 = (f35792a || (f35793b && zH2)) ? 0 : v1.j(v1Var, eVar2, null, 2);
            if (iJ <= 0 || iJ2 > 0) {
                if (iJ > 0 || iJ2 <= 0) {
                    iCompare = (iJ <= 0 || iJ2 <= 0) ? 0 : iJ - iJ2;
                } else {
                    iCompare = 1;
                }
            }
        }
        Integer numValueOf2 = Integer.valueOf(iCompare);
        if (iCompare == 0) {
            numValueOf2 = null;
        }
        if (numValueOf2 != null) {
            return numValueOf2.intValue();
        }
        int iOrdinal2 = bVar2.ordinal();
        if (iOrdinal2 == 1) {
            iB = kotlin.jvm.internal.l.b(eVar.f29056o, eVar2.f29056o);
        } else if (iOrdinal2 == 2) {
            iB = i5.b(eVar.f29045c, eVar2.f29045c);
        }
        Integer numValueOf3 = Integer.valueOf(iB);
        if (iB == 0) {
            numValueOf3 = null;
        }
        if (numValueOf3 != null) {
            return numValueOf3.intValue();
        }
        int iB3 = i5.b(eVar.f29045c, eVar2.f29045c);
        Integer numValueOf4 = Integer.valueOf(iB3);
        if (iB3 == 0) {
            numValueOf4 = null;
        }
        if (numValueOf4 != null) {
            return numValueOf4.intValue();
        }
        int iB4 = kotlin.jvm.internal.l.b(eVar.f29056o, eVar2.f29056o);
        Integer numValueOf5 = iB4 != 0 ? Integer.valueOf(iB4) : null;
        return numValueOf5 != null ? numValueOf5.intValue() : System.identityHashCode(eVar) - System.identityHashCode(obj);
    }

    public static int b(jh.j jVar, Object obj) {
        int i10;
        int i11;
        int i12;
        String str;
        if (obj instanceof ng.i) {
            str = ((ng.i) obj).f29018b;
            i12 = 0;
            i10 = 0;
            i11 = 0;
        } else {
            if (obj instanceof ng.e) {
                return 1;
            }
            if (!(obj instanceof ng.h)) {
                if (obj instanceof jh.j) {
                    fg.c cVar = ((jh.j) obj).f25967c;
                    String str2 = cVar.f22868a;
                    i10 = cVar.j;
                    i11 = cVar.f22877k;
                    i12 = cVar.f22879m;
                    str = str2;
                }
                return 0;
            }
            ng.h hVar = (ng.h) obj;
            String strK = hVar.k();
            i10 = hVar.f29071h;
            i11 = hVar.f29072i;
            str = strK;
            i12 = 0;
        }
        int iB = i5.b(jVar.f25967c.f22868a, str);
        Integer numValueOf = Integer.valueOf(iB);
        if (iB == 0) {
            numValueOf = null;
        }
        if (numValueOf != null) {
            return numValueOf.intValue();
        }
        int iB2 = kotlin.jvm.internal.l.b(jVar.f25967c.j, i10);
        Integer numValueOf2 = Integer.valueOf(iB2);
        if (iB2 == 0) {
            numValueOf2 = null;
        }
        if (numValueOf2 != null) {
            return numValueOf2.intValue();
        }
        int iB3 = kotlin.jvm.internal.l.b(jVar.f25967c.f22877k, i11);
        Integer numValueOf3 = Integer.valueOf(iB3);
        if (iB3 == 0) {
            numValueOf3 = null;
        }
        if (numValueOf3 != null) {
            return numValueOf3.intValue();
        }
        int iB4 = kotlin.jvm.internal.l.b(jVar.f25967c.f22879m, i12);
        Integer numValueOf4 = iB4 != 0 ? Integer.valueOf(iB4) : null;
        if (numValueOf4 != null) {
            return numValueOf4.intValue();
        }
        return 0;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0021  */
    /* JADX WARN: Code duplicated, block: B:15:0x0033  */
    /* JADX WARN: Code duplicated, block: B:16:0x0038  */
    /* JADX WARN: Code duplicated, block: B:19:0x003f  */
    /* JADX WARN: Code duplicated, block: B:23:0x004f  */
    /* JADX WARN: Code duplicated, block: B:25:0x0052  */
    /* JADX WARN: Code duplicated, block: B:27:0x0057  */
    /* JADX WARN: Code duplicated, block: B:29:0x005d  */
    /* JADX WARN: Code duplicated, block: B:31:0x0060  */
    /* JADX WARN: Code duplicated, block: B:33:0x0064  */
    /* JADX WARN: Code duplicated, block: B:34:0x0069  */
    /* JADX WARN: Code duplicated, block: B:37:0x006e  */
    /* JADX WARN: Code duplicated, block: B:39:0x0077  */
    /* JADX WARN: Code duplicated, block: B:40:0x0080  */
    /* JADX WARN: Code duplicated, block: B:44:0x008f  */
    /* JADX WARN: Code duplicated, block: B:46:0x0092  */
    /* JADX WARN: Code duplicated, block: B:48:0x0097  */
    /* JADX WARN: Code duplicated, block: B:50:0x00a1 A[ORIG_RETURN, RETURN] */
    /* JADX WARN: Code duplicated, block: B:52:0x00a3 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:54:0x00a6  */
    /* JADX WARN: Code duplicated, block: B:56:0x00b4  */
    /* JADX WARN: Code duplicated, block: B:58:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:60:0x00bc  */
    public static int c(ng.c cVar, Object obj, b bVar) {
        ah.r rVarP;
        ng.c cVar2;
        ah.r rVarP2;
        Integer num;
        int iIntValue;
        int iIntValue2;
        Integer num2;
        int iB;
        Integer numValueOf;
        int iOrdinal;
        int iB2;
        Integer numValueOf2;
        int i10;
        int i11;
        Integer num3;
        int iIntValue3;
        if (!(obj instanceof ng.c)) {
            if (obj instanceof ng.h) {
                return i5.b(cVar.f29018b, ((ng.h) obj).k());
            }
            if (obj instanceof jh.j) {
                return i5.b(cVar.f29018b, ((jh.j) obj).f25967c.f22868a);
            }
            return obj instanceof ng.e ? 1 : 0;
        }
        if (f35794c) {
            rVarP = cVar.p();
            cVar2 = (ng.c) obj;
            rVarP2 = cVar2.p();
            num = rVarP.f991e;
            iIntValue = NetworkUtil.UNAVAILABLE;
            if (num != null) {
                iIntValue2 = num.intValue();
            } else {
                iIntValue2 = NetworkUtil.UNAVAILABLE;
            }
            num2 = rVarP2.f991e;
            if (num2 != null) {
                iIntValue = num2.intValue();
            }
            iB = kotlin.jvm.internal.l.b(iIntValue2, iIntValue);
            numValueOf = Integer.valueOf(iB);
            if (iB == 0) {
                numValueOf = null;
            }
            if (numValueOf != null) {
                return numValueOf.intValue();
            }
            iOrdinal = bVar.ordinal();
            if (iOrdinal == 1) {
                iB2 = kotlin.jvm.internal.l.b(cVar.f29022f, cVar2.f29022f);
            } else if (iOrdinal != 2) {
                num3 = rVarP2.f990d;
                if (num3 != null) {
                    iIntValue3 = num3.intValue();
                } else {
                    iIntValue3 = 0;
                }
                Integer num4 = rVarP.f990d;
                iB2 = kotlin.jvm.internal.l.b(iIntValue3, num4 != null ? num4.intValue() : 0);
            } else {
                iB2 = i5.b(cVar.f29018b, cVar2.f29018b);
            }
            numValueOf2 = Integer.valueOf(iB2);
            if (iB2 == 0) {
                numValueOf2 = null;
            }
            if (numValueOf2 != null) {
                return numValueOf2.intValue();
            }
            i10 = cVar.f29017a.f29995c;
            i11 = cVar2.f29017a.f29995c;
            if (i10 < i11) {
                return -1;
            }
            if (i10 <= i11) {
                int iB3 = i5.b(cVar.f29018b, cVar2.f29018b);
                if (iB3 != 0) {
                }
                if (numValueOf != null) {
                }
            }
        } else {
            int iK = cVar.k();
            int iK2 = ((ng.c) obj).k();
            if (iK == 0 && iK2 == 0) {
                rVarP = cVar.p();
                cVar2 = (ng.c) obj;
                rVarP2 = cVar2.p();
                num = rVarP.f991e;
                iIntValue = NetworkUtil.UNAVAILABLE;
                if (num != null) {
                    iIntValue2 = num.intValue();
                } else {
                    iIntValue2 = NetworkUtil.UNAVAILABLE;
                }
                num2 = rVarP2.f991e;
                if (num2 != null) {
                    iIntValue = num2.intValue();
                }
                iB = kotlin.jvm.internal.l.b(iIntValue2, iIntValue);
                numValueOf = Integer.valueOf(iB);
                if (iB == 0) {
                    numValueOf = null;
                }
                if (numValueOf != null) {
                    return numValueOf.intValue();
                }
                iOrdinal = bVar.ordinal();
                if (iOrdinal == 1) {
                    iB2 = kotlin.jvm.internal.l.b(cVar.f29022f, cVar2.f29022f);
                } else if (iOrdinal != 2) {
                    num3 = rVarP2.f990d;
                    if (num3 != null) {
                        iIntValue3 = num3.intValue();
                    } else {
                        iIntValue3 = 0;
                    }
                    Integer num5 = rVarP.f990d;
                    iB2 = kotlin.jvm.internal.l.b(iIntValue3, num5 != null ? num5.intValue() : 0);
                } else {
                    iB2 = i5.b(cVar.f29018b, cVar2.f29018b);
                }
                numValueOf2 = Integer.valueOf(iB2);
                if (iB2 == 0) {
                    numValueOf2 = null;
                }
                if (numValueOf2 != null) {
                    return numValueOf2.intValue();
                }
                i10 = cVar.f29017a.f29995c;
                i11 = cVar2.f29017a.f29995c;
                if (i10 < i11) {
                    return -1;
                }
                if (i10 <= i11) {
                    int iB4 = i5.b(cVar.f29018b, cVar2.f29018b);
                    if (iB4 != 0) {
                    }
                    if (numValueOf != null) {
                    }
                }
            } else if (iK >= iK2) {
                if (iK > iK2) {
                    return -1;
                }
                rVarP = cVar.p();
                cVar2 = (ng.c) obj;
                rVarP2 = cVar2.p();
                num = rVarP.f991e;
                iIntValue = NetworkUtil.UNAVAILABLE;
                if (num != null) {
                    iIntValue2 = num.intValue();
                } else {
                    iIntValue2 = NetworkUtil.UNAVAILABLE;
                }
                num2 = rVarP2.f991e;
                if (num2 != null) {
                    iIntValue = num2.intValue();
                }
                iB = kotlin.jvm.internal.l.b(iIntValue2, iIntValue);
                numValueOf = Integer.valueOf(iB);
                if (iB == 0) {
                    numValueOf = null;
                }
                if (numValueOf != null) {
                    return numValueOf.intValue();
                }
                iOrdinal = bVar.ordinal();
                if (iOrdinal == 1) {
                    iB2 = kotlin.jvm.internal.l.b(cVar.f29022f, cVar2.f29022f);
                } else if (iOrdinal != 2) {
                    num3 = rVarP2.f990d;
                    if (num3 != null) {
                        iIntValue3 = num3.intValue();
                    } else {
                        iIntValue3 = 0;
                    }
                    Integer num6 = rVarP.f990d;
                    iB2 = kotlin.jvm.internal.l.b(iIntValue3, num6 != null ? num6.intValue() : 0);
                } else {
                    iB2 = i5.b(cVar.f29018b, cVar2.f29018b);
                }
                numValueOf2 = Integer.valueOf(iB2);
                if (iB2 == 0) {
                    numValueOf2 = null;
                }
                if (numValueOf2 != null) {
                    return numValueOf2.intValue();
                }
                i10 = cVar.f29017a.f29995c;
                i11 = cVar2.f29017a.f29995c;
                if (i10 < i11) {
                    return -1;
                }
                if (i10 <= i11) {
                    int iB5 = i5.b(cVar.f29018b, cVar2.f29018b);
                    Integer numValueOf3 = iB5 != 0 ? Integer.valueOf(iB5) : null;
                    return numValueOf3 != null ? numValueOf3.intValue() : System.identityHashCode(cVar) - System.identityHashCode(obj);
                }
            }
        }
        return 1;
    }

    public static int d(ng.h hVar, Object obj) {
        if (!(obj instanceof ng.h)) {
            if (obj instanceof ng.i) {
                return i5.b(hVar.k(), ((ng.i) obj).f29018b);
            }
            if (obj instanceof ng.e) {
                return 1;
            }
            if (obj instanceof jh.j) {
                return i5.b(hVar.k(), ((jh.j) obj).f25967c.f22868a);
            }
            return 0;
        }
        ng.h hVar2 = (ng.h) obj;
        int iB = i5.b(hVar.k(), hVar2.k());
        Integer numValueOf = Integer.valueOf(iB);
        if (iB == 0) {
            numValueOf = null;
        }
        if (numValueOf != null) {
            return numValueOf.intValue();
        }
        int iB2 = kotlin.jvm.internal.l.b(hVar.f29071h, hVar2.f29071h);
        Integer numValueOf2 = Integer.valueOf(iB2);
        if (iB2 == 0) {
            numValueOf2 = null;
        }
        if (numValueOf2 != null) {
            return numValueOf2.intValue();
        }
        int iB3 = kotlin.jvm.internal.l.b(hVar.f29072i, hVar2.f29072i);
        Integer numValueOf3 = iB3 != 0 ? Integer.valueOf(iB3) : null;
        if (numValueOf3 != null) {
            return numValueOf3.intValue();
        }
        long j = hVar.f29066c;
        long j10 = hVar2.f29066c;
        if (j < j10) {
            return -1;
        }
        return j == j10 ? 0 : 1;
    }

    public static a e(Object obj) {
        Integer num;
        Object next;
        b bVarN = null;
        if (obj instanceof ng.c) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            if (studio.scillarium.ottnavigator.b.a.a().l() && (num = ((ng.c) obj).p().f992f) != null) {
                int iIntValue = num.intValue();
                Iterator<E> it = b.f35804f.iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (((b) next).ordinal() != iIntValue);
                b bVar2 = (b) next;
                if (bVar2 != null) {
                    bVarN = bVar2;
                }
            }
        }
        if (bVarN == null) {
            bVarN = g3.a.n(g3.f26686i, g3.f26646a0.y(true));
        }
        return new a(bVarN, g3.a.n(g3.f26686i, g3.f26651b0.y(true)));
    }

    public static Collection f(Collection collection, Object obj) {
        if (collection.size() < 2) {
            return collection;
        }
        TreeSet treeSet = new TreeSet(e(obj));
        treeSet.addAll(collection);
        return treeSet;
    }
}
