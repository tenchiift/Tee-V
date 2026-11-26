package ke;

import androidx.appcompat.widget.q;
import j$.util.DesugarCollections;
import java.io.IOException;
import java.net.InetAddress;
import java.net.UnknownHostException;
import java.security.SecureRandom;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Random;
import java.util.Set;
import java.util.logging.Level;
import java.util.logging.Logger;
import le.h;
import le.j;
import le.l;
import le.t;
import le.u;

/* JADX INFO: loaded from: classes.dex */
public class b extends yd.a {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final /* synthetic */ int f26480k = 0;
    public int j;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final List<InetAddress> f26481a;

        public a(ArrayList arrayList, ArrayList arrayList2, Random random) {
            int size;
            int i10 = b.f26480k;
            int i11 = yd.a.f37178i;
            int iA = t1.d.a(i11);
            if (iA == 0) {
                size = arrayList.size();
            } else if (iA != 1) {
                size = arrayList2.size() + arrayList.size();
            } else {
                size = arrayList2.size();
            }
            if (size == 0) {
                this.f26481a = Collections.EMPTY_LIST;
                return;
            }
            if (q.a(i11)) {
                Collections.shuffle(arrayList, random);
            }
            if (q.b(i11)) {
                Collections.shuffle(arrayList2, random);
            }
            ArrayList arrayList3 = new ArrayList(size);
            arrayList3.addAll(arrayList);
            arrayList3.addAll(arrayList2);
            this.f26481a = DesugarCollections.unmodifiableList(arrayList3);
        }
    }

    public static InetAddress[] h(Set set, Set set2) {
        InetAddress[] inetAddressArr = new InetAddress[2];
        Iterator it = set.iterator();
        while (true) {
            if (it.hasNext()) {
                j jVar = (j) it.next();
                if (inetAddressArr[0] == null) {
                    inetAddressArr[0] = jVar.c();
                    if (set2.isEmpty()) {
                    }
                }
                if (inetAddressArr[1] == null) {
                    inetAddressArr[1] = jVar.c();
                }
            }
            Iterator it2 = set2.iterator();
            while (it2.hasNext()) {
                j jVar2 = (j) it2.next();
                if (inetAddressArr[0] != null) {
                    if (inetAddressArr[1] != null) {
                        break;
                    }
                    inetAddressArr[1] = jVar2.c();
                    break;
                }
                inetAddressArr[0] = jVar2.c();
            }
            return inetAddressArr;
        }
    }

    @Override // yd.a
    public ce.a.C0059a d(ce.a.C0059a c0059a) {
        throw null;
    }

    @Override // yd.a
    public final ee.c e(ce.a.C0059a c0059a) throws IOException {
        c0059a.getClass();
        return i(new d(this), new ce.a(c0059a));
    }

    public final ee.c i(d dVar, ce.a aVar) throws IOException {
        InetAddress inetAddressC;
        InetAddress inetAddressC2;
        de.a aVar2 = aVar.d().f5838a;
        de.a aVarY = aVar2.p() ? de.a.j : aVar2.y(aVar2.k() - 1);
        int i10 = this.f37184f;
        int iA = t1.d.a(i10);
        if (iA == 0) {
            Iterator it = a(aVarY, u.b.A).iterator();
            inetAddressC = null;
            while (true) {
                if (!it.hasNext()) {
                    inetAddressC2 = null;
                    break;
                }
                le.a aVar3 = (le.a) it.next();
                if (inetAddressC != null) {
                    inetAddressC2 = aVar3.c();
                    break;
                }
                inetAddressC = aVar3.c();
            }
        } else if (iA == 1) {
            Iterator it2 = a(aVarY, u.b.AAAA).iterator();
            inetAddressC = null;
            while (true) {
                if (!it2.hasNext()) {
                    inetAddressC2 = null;
                    break;
                }
                le.b bVar = (le.b) it2.next();
                if (inetAddressC != null) {
                    inetAddressC2 = bVar.c();
                    break;
                }
                inetAddressC = bVar.c();
            }
        } else if (iA == 2) {
            InetAddress[] inetAddressArrH = h(a(aVarY, u.b.A), a(aVarY, u.b.AAAA));
            inetAddressC = inetAddressArrH[0];
            inetAddressC2 = inetAddressArrH[1];
        } else {
            if (iA != 3) {
                throw new AssertionError();
            }
            InetAddress[] inetAddressArrH2 = h(a(aVarY, u.b.AAAA), a(aVarY, u.b.A));
            inetAddressC = inetAddressArrH2[0];
            inetAddressC2 = inetAddressArrH2[1];
        }
        if (inetAddressC == null) {
            de.a aVar4 = de.a.j;
            int iA2 = t1.d.a(i10);
            Random random = this.f37181c;
            if (iA2 == 0) {
                InetAddress[] inetAddressArr = ae.a.f543c;
                inetAddressC = inetAddressArr[random.nextInt(inetAddressArr.length)];
            } else if (iA2 == 1) {
                InetAddress[] inetAddressArr2 = ae.a.f544d;
                inetAddressC = inetAddressArr2[random.nextInt(inetAddressArr2.length)];
            } else if (iA2 == 2) {
                InetAddress[] inetAddressArr3 = ae.a.f543c;
                inetAddressC = inetAddressArr3[random.nextInt(inetAddressArr3.length)];
                InetAddress[] inetAddressArr4 = ae.a.f544d;
                inetAddressC2 = inetAddressArr4[random.nextInt(inetAddressArr4.length)];
            } else if (iA2 == 3) {
                InetAddress[] inetAddressArr5 = ae.a.f544d;
                inetAddressC = inetAddressArr5[random.nextInt(inetAddressArr5.length)];
                InetAddress[] inetAddressArr6 = ae.a.f543c;
                inetAddressC2 = inetAddressArr6[random.nextInt(inetAddressArr6.length)];
            }
        }
        ArrayList arrayList = new ArrayList();
        try {
            return j(dVar, aVar, inetAddressC);
        } catch (IOException e10) {
            if (e10 instanceof ke.a.C0263a) {
                throw e10;
            }
            arrayList.add(e10);
            if (inetAddressC2 != null) {
                try {
                    return j(dVar, aVar, inetAddressC2);
                } catch (IOException e11) {
                    arrayList.add(e11);
                    ne.d.a(arrayList);
                    return null;
                }
            }
            ne.d.a(arrayList);
            return null;
        }
    }

    public final ee.c j(d dVar, ce.a aVar, InetAddress inetAddress) throws IOException {
        a aVarK;
        u.b bVar;
        List listUnmodifiableList;
        ce.b bVarD = aVar.d();
        HashMap<InetAddress, Set<ce.b>> map = dVar.f26491b;
        if (!map.containsKey(inetAddress)) {
            map.put(inetAddress, new HashSet());
        } else if (map.get(inetAddress).contains(bVarD)) {
            throw new ke.a.C0263a(a9.a.e("Resolution loop detected: We already asked ", String.valueOf(inetAddress), " about ", String.valueOf(bVarD)));
        }
        int i10 = dVar.f26492c + 1;
        dVar.f26492c = i10;
        if (i10 > dVar.f26490a.j) {
            throw new ke.a.b("Maxmimum steps reached");
        }
        map.get(inetAddress).add(bVarD);
        ee.c cVarF = f(aVar, inetAddress);
        ce.a aVar2 = cVarF.f22581a;
        if (aVar2.f5799e) {
            return cVarF;
        }
        List<u<? extends h>> list = aVar2.f5806m;
        ArrayList arrayList = new ArrayList(list.size());
        arrayList.addAll(list);
        ArrayList arrayList2 = new ArrayList();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            u uVarC = ((u) it.next()).c(l.class);
            if (uVarC == null) {
                it.remove();
            } else {
                de.a aVar3 = ((l) uVarC.f27851f).f27845c;
                ArrayList arrayList3 = new ArrayList(8);
                ArrayList arrayList4 = new ArrayList(8);
                for (u<? extends h> uVar : aVar2.f5807n) {
                    de.a aVar4 = uVar.f27846a;
                    D d10 = uVar.f27851f;
                    if (aVar4.equals(aVar3)) {
                        int iOrdinal = uVar.f27847b.ordinal();
                        if (iOrdinal == 1) {
                            try {
                                arrayList3.add(InetAddress.getByAddress(aVar3.f21809a, (byte[]) ((le.a) d10).f27809c.clone()));
                            } catch (UnknownHostException e10) {
                                throw new RuntimeException(e10);
                            }
                        } else if (iOrdinal != 28) {
                            continue;
                        } else {
                            try {
                                arrayList4.add(InetAddress.getByAddress(aVar3.f21809a, (byte[]) ((le.b) d10).f27809c.clone()));
                            } catch (UnknownHostException e11) {
                                throw new RuntimeException(e11);
                            }
                        }
                    }
                }
                int i11 = yd.a.f37178i;
                int iA = t1.d.a(i11);
                int size = iA != 0 ? iA != 1 ? arrayList4.size() + arrayList3.size() : arrayList4.size() : arrayList3.size();
                if (size == 0) {
                    listUnmodifiableList = Collections.EMPTY_LIST;
                } else {
                    boolean zA = q.a(i11);
                    Random random = this.f37181c;
                    if (zA) {
                        Collections.shuffle(arrayList3, random);
                    }
                    if (q.b(i11)) {
                        Collections.shuffle(arrayList4, random);
                    }
                    ArrayList arrayList5 = new ArrayList(size);
                    arrayList5.addAll(arrayList3);
                    arrayList5.addAll(arrayList4);
                    listUnmodifiableList = DesugarCollections.unmodifiableList(arrayList5);
                }
                Iterator it2 = listUnmodifiableList.iterator();
                while (it2.hasNext()) {
                    try {
                        return j(dVar, aVar, (InetAddress) it2.next());
                    } catch (IOException e12) {
                        if (e12 instanceof ke.a.C0263a) {
                            throw e12;
                        }
                        yd.a.f37177h.log(Level.FINER, "Exception while recursing", (Throwable) e12);
                        dVar.f26492c--;
                        arrayList2.add(e12);
                        if (!it2.hasNext()) {
                            it.remove();
                        }
                    }
                }
            }
        }
        int size2 = arrayList.size();
        int i12 = 0;
        while (i12 < size2) {
            Object obj = arrayList.get(i12);
            i12++;
            ce.b bVarD2 = aVar.d();
            de.a aVar5 = ((l) ((u) obj).f27851f).f27845c;
            if (!bVarD2.f5838a.equals(aVar5) || ((bVar = bVarD2.f5839b) != u.b.A && bVar != u.b.AAAA)) {
                try {
                    aVarK = k(dVar, aVar5);
                } catch (IOException e13) {
                    dVar.f26492c--;
                    arrayList2.add(e13);
                    aVarK = null;
                }
                if (aVarK == null) {
                    continue;
                } else {
                    Iterator<InetAddress> it3 = aVarK.f26481a.iterator();
                    while (it3.hasNext()) {
                        try {
                            return j(dVar, aVar, it3.next());
                        } catch (IOException e14) {
                            dVar.f26492c--;
                            arrayList2.add(e14);
                        }
                    }
                }
            }
        }
        ne.d.a(arrayList2);
        throw new ke.a.c("Did not receive an authoritative answer, nor did the result contain any glue records");
    }

    public final a k(d dVar, de.a aVar) throws IOException {
        ArrayList arrayList = new ArrayList(8);
        ArrayList arrayList2 = new ArrayList(8);
        int i10 = this.f37184f;
        boolean zA = q.a(i10);
        SecureRandom secureRandom = this.f37180b;
        if (zA) {
            ce.b bVar = new ce.b(aVar, u.b.A);
            Logger logger = ce.a.f5794w;
            ce.a.C0059a c0059a = new ce.a.C0059a();
            c0059a.f5816b = ce.a.b.QUERY;
            c0059a.f5817c = ce.a.c.NO_ERROR;
            c0059a.f5824k = -1L;
            ArrayList arrayList3 = new ArrayList(1);
            c0059a.f5825l = arrayList3;
            arrayList3.add(bVar);
            c0059a.f5815a = secureRandom.nextInt() & 65535;
            ce.a.C0059a c0059aD = d(c0059a);
            c0059aD.getClass();
            ee.c cVarI = i(dVar, new ce.a(c0059aD));
            ce.a aVar2 = cVarI != null ? cVarI.f22581a : null;
            if (aVar2 != null) {
                for (u<? extends h> uVar : aVar2.f5805l) {
                    boolean zD = uVar.d(bVar);
                    D d10 = uVar.f27851f;
                    if (zD) {
                        try {
                            arrayList.add(InetAddress.getByAddress(aVar.f21809a, (byte[]) ((le.a) d10).f27809c.clone()));
                        } catch (UnknownHostException e10) {
                            throw new RuntimeException(e10);
                        }
                    } else if (uVar.f27847b == u.b.CNAME && uVar.f27846a.equals(aVar)) {
                        return k(dVar, ((t) d10).f27845c);
                    }
                }
            }
        }
        if (q.b(i10)) {
            ce.b bVar2 = new ce.b(aVar, u.b.AAAA);
            Logger logger2 = ce.a.f5794w;
            ce.a.C0059a c0059a2 = new ce.a.C0059a();
            c0059a2.f5816b = ce.a.b.QUERY;
            c0059a2.f5817c = ce.a.c.NO_ERROR;
            c0059a2.f5824k = -1L;
            ArrayList arrayList4 = new ArrayList(1);
            c0059a2.f5825l = arrayList4;
            arrayList4.add(bVar2);
            c0059a2.f5815a = secureRandom.nextInt() & 65535;
            ce.a.C0059a c0059aD2 = d(c0059a2);
            c0059aD2.getClass();
            ee.c cVarI2 = i(dVar, new ce.a(c0059aD2));
            ce.a aVar3 = cVarI2 != null ? cVarI2.f22581a : null;
            if (aVar3 != null) {
                for (u<? extends h> uVar2 : aVar3.f5805l) {
                    boolean zD2 = uVar2.d(bVar2);
                    D d11 = uVar2.f27851f;
                    if (zD2) {
                        try {
                            arrayList2.add(InetAddress.getByAddress(aVar.f21809a, (byte[]) ((le.b) d11).f27809c.clone()));
                        } catch (UnknownHostException e11) {
                            throw new RuntimeException(e11);
                        }
                    } else if (uVar2.f27847b == u.b.CNAME && uVar2.f27846a.equals(aVar)) {
                        return k(dVar, ((t) d11).f27845c);
                    }
                }
            }
        }
        return new a(arrayList, arrayList2, this.f37181c);
    }
}
