package fe;

import androidx.transition.j;
import j$.util.concurrent.ConcurrentHashMap;
import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.math.BigInteger;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.Date;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.logging.Logger;
import le.m;
import le.o;
import le.q;
import le.s;
import le.u;

/* JADX INFO: loaded from: classes.dex */
public final class b extends ke.c {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final BigInteger f22811o = new BigInteger("1628686155461064465348252249725010996177649738666492500572664444461532807739744536029771810659241049343994038053541290419968870563183856865780916376571550372513476957870843322273120879361960335192976656756972171258658400305760429696147778001233984421619267530978084631948434496468785021389956803104620471232008587410372348519229650742022804219634190734272506220018657920136902014393834092648785514548876370028925405557661759399901378816916683122474038734912535425670533237815676134840739565610963796427401855723026687073600445461090736240030247906095053875491225879656640052743394090544036297390104110989318819106653199917493");

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ConcurrentHashMap f22812m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final boolean f22813n;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f22814a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f22815b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public HashSet f22816c;
    }

    static {
        de.a.b("dlv.isc.org");
    }

    public b(zd.b bVar) {
        super(bVar);
        ConcurrentHashMap concurrentHashMap = new ConcurrentHashMap();
        this.f22812m = concurrentHashMap;
        this.f22813n = true;
        concurrentHashMap.put(de.a.j, f22811o.toByteArray());
    }

    public static List<u<? extends le.h>> j(List<u<? extends le.h>> list) {
        if (list.isEmpty()) {
            return list;
        }
        ArrayList arrayList = new ArrayList(list.size());
        for (u<? extends le.h> uVar : list) {
            if (uVar.f27847b != u.b.RRSIG) {
                arrayList.add(uVar);
            }
        }
        return arrayList;
    }

    @Override // ke.c, yd.a
    public final ce.a.C0059a d(ce.a.C0059a c0059a) {
        if (c0059a.f5829p == null) {
            c0059a.f5829p = new ie.a.C0250a();
        }
        ie.a.C0250a c0250a = c0059a.f5829p;
        this.f37183e.getClass();
        c0250a.f24562a = 1232;
        c0250a.f24563b = true;
        c0059a.j = true;
        return c0059a;
    }

    @Override // yd.a
    public final ee.c g(ce.b bVar) throws IOException {
        c cVarI = i(bVar);
        if (cVarI.f22818b.isEmpty()) {
            return cVarI.f22817a;
        }
        throw new IOException();
    }

    @Override // ke.c
    public final String h(ce.a aVar) {
        ie.a aVar2 = aVar.f5809p;
        if (aVar2 == null) {
            int i10 = aVar.f5808o;
            u<? extends le.h> uVar = i10 == -1 ? null : aVar.f5807n.get(i10);
            if (uVar == null) {
                aVar2 = null;
            } else {
                ie.a aVar3 = new ie.a((u<q>) uVar);
                aVar.f5809p = aVar3;
                aVar2 = aVar3;
            }
        }
        if (!(aVar2 == null ? false : aVar2.f24559e)) {
            return "DNSSEC OK (DO) flag not set in response";
        }
        if (aVar.j) {
            return null;
        }
        return "CHECKING DISABLED (CD) flag not set in response";
    }

    /* JADX WARN: Code duplicated, block: B:123:0x039b  */
    /* JADX WARN: Code duplicated, block: B:135:0x03da  */
    /* JADX WARN: Code duplicated, block: B:136:0x03de  */
    /* JADX WARN: Code duplicated, block: B:62:0x0205  */
    /* JADX WARN: Code duplicated, block: B:63:0x0208  */
    /* JADX WARN: Code duplicated, block: B:66:0x020f  */
    public final c i(ce.b bVar) throws IOException {
        ee.c cVar;
        ce.a aVar;
        ce.a.C0059a c0059a;
        List<u<? extends le.h>> list;
        HashSet hashSet;
        de.a aVar2;
        List<u<? extends le.h>> list2;
        b bVar2;
        Object c0227d;
        List<u<? extends le.h>> list3;
        ee.c cVar2;
        List<u<? extends le.h>> list4;
        ce.a aVar3;
        le.g gVar;
        ce.a.C0059a c0059a2;
        List<u<? extends le.h>> list5;
        Object aVar4;
        Set<d> set;
        b bVar3 = this;
        ee.c cVarG = super.g(bVar);
        if (cVarG == null) {
            return null;
        }
        ce.a aVar5 = cVarG.f22581a;
        ce.a.C0059a c0059aA = aVar5.a();
        List<u<? extends le.h>> list6 = aVar5.f5806m;
        List<u<? extends le.h>> list7 = aVar5.f5805l;
        List<ce.b> list8 = aVar5.f5804k;
        if (list7.isEmpty()) {
            cVar = cVarG;
            aVar = aVar5;
            c0059a = c0059aA;
            list = list7;
            hashSet = new HashSet();
            ce.b bVar4 = list8.get(0);
            Iterator<u<? extends le.h>> it = list6.iterator();
            while (true) {
                if (!it.hasNext()) {
                    aVar2 = null;
                    break;
                }
                u<? extends le.h> next = it.next();
                if (next.f27847b == u.b.SOA) {
                    aVar2 = next.f27846a;
                    break;
                }
            }
            if (aVar2 == null) {
                throw new e.a("Autority does not contain SOA");
            }
            boolean z10 = false;
            boolean z11 = false;
            for (u<? extends le.h> uVar : list6) {
                int iOrdinal = uVar.f27847b.ordinal();
                if (iOrdinal == 47) {
                    u<E> uVarA = uVar.a(o.class);
                    ge.a aVar6 = i.f22836a;
                    o oVar = (o) uVarA.f27851f;
                    de.a aVar7 = uVarA.f27846a;
                    if ((!aVar7.equals(bVar4.f5838a) || oVar.f27831e.contains(bVar4.f5839b)) && !i.a(bVar4.f5838a, aVar7, oVar.f27829c)) {
                        c0227d = new d.C0227d(bVar4, uVarA);
                    } else {
                        c0227d = null;
                    }
                    if (c0227d != null) {
                        hashSet.add(c0227d);
                    } else {
                        z10 = true;
                    }
                    z11 = true;
                } else if (iOrdinal == 50) {
                    u<E> uVarA2 = uVar.a(m.class);
                    ge.a aVar8 = i.f22836a;
                    D d10 = uVarA2.f27851f;
                    de.a aVar9 = uVarA2.f27846a;
                    m mVar = (m) d10;
                    fe.a aVar10 = (fe.a) i.f22836a.f23520d.get(mVar.f27814c);
                    if (aVar10 == null) {
                        c0227d = new d.b(mVar.f27815d, u.b.NSEC3, uVarA2);
                    } else {
                        de.a aVar11 = bVar4.f5838a;
                        int i10 = mVar.f27817f;
                        byte[] bArr = (byte[]) mVar.f27818g.clone();
                        aVar11.u();
                        byte[] bArrA = (byte[]) aVar11.f21811c.clone();
                        while (true) {
                            int i11 = i10 - 1;
                            if (i10 < 0) {
                                break;
                            }
                            byte[] bArr2 = new byte[bArrA.length + bArr.length];
                            System.arraycopy(bArrA, 0, bArr2, 0, bArrA.length);
                            System.arraycopy(bArr, 0, bArr2, bArrA.length, bArr.length);
                            bArrA = aVar10.a(bArr2);
                            i10 = i11;
                        }
                        String strA = ne.a.a(bArrA);
                        if (aVar9.equals(de.a.b(strA + "." + String.valueOf(aVar2)))) {
                            c0227d = mVar.j.contains(bVar4.f5839b) ? new d.C0227d(bVar4, uVarA2) : null;
                        } else {
                            if (aVar9.f21812d == null) {
                                String[] strArrSplit = aVar9.f21809a.split("[.。．｡]", 2);
                                aVar9.f21812d = strArrSplit[0];
                                if (strArrSplit.length > 1) {
                                    String str = strArrSplit[1];
                                }
                            }
                            if (i.a(de.a.b(strA), de.a.b(aVar9.f21812d), de.a.b(ne.a.a((byte[]) mVar.f27819h.clone())))) {
                                c0227d = null;
                            } else {
                                c0227d = new d.C0227d(bVar4, uVarA2);
                            }
                        }
                        if (c0227d != null) {
                            hashSet.add(c0227d);
                        } else {
                            z10 = true;
                        }
                        z11 = true;
                    }
                    if (c0227d != null) {
                        hashSet.add(c0227d);
                    } else {
                        z10 = true;
                    }
                    z11 = true;
                }
            }
            if (z11 && !z10) {
                throw new e(bVar4, "Invalid NSEC!");
            }
            ArrayList arrayList = new ArrayList(list6.size());
            list2 = list6;
            arrayList.addAll(list2);
            bVar2 = this;
            HashSet hashSet2 = bVar2.k(bVar4, list2, arrayList).f22816c;
            if (z10 && hashSet2.isEmpty()) {
                hashSet.clear();
            } else {
                hashSet.addAll(hashSet2);
            }
            if (!arrayList.isEmpty() && arrayList.size() != list2.size()) {
                throw new e(bVar4, "Only some resource records from the authority section are signed!");
            }
        } else {
            ce.b bVar5 = list8.get(0);
            ArrayList arrayList2 = new ArrayList(list7.size());
            arrayList2.addAll(list7);
            a aVarK = bVar3.k(bVar5, list7, arrayList2);
            hashSet = aVarK.f22816c;
            if (hashSet.isEmpty()) {
                HashSet hashSet3 = new HashSet();
                Iterator it2 = arrayList2.iterator();
                boolean z12 = false;
                while (it2.hasNext()) {
                    u uVarC = ((u) it2.next()).c(le.f.class);
                    if (uVarC != null) {
                        le.f fVar = (le.f) uVarC.f27851f;
                        HashSet hashSet4 = new HashSet();
                        Set<d> hashSet5 = new HashSet<>();
                        de.a aVar12 = uVarC.f27846a;
                        ArrayList arrayList3 = arrayList2;
                        ConcurrentHashMap concurrentHashMap = bVar3.f22812m;
                        boolean zContainsKey = concurrentHashMap.containsKey(aVar12);
                        Iterator it3 = it2;
                        Logger logger = yd.a.f37177h;
                        if (!zContainsKey) {
                            if (aVar12.p()) {
                                hashSet4.add(new d.f());
                            } else {
                                u.b bVar6 = u.b.DS;
                                cVar2 = cVarG;
                                u.a aVar13 = u.a.IN;
                                de.a aVar14 = de.a.j;
                                list4 = list7;
                                aVar3 = aVar5;
                                c cVarI = bVar3.i(new ce.b(de.a.b(aVar12.toString()), bVar6, 0));
                                hashSet4.addAll(cVarI.f22818b);
                                ArrayList arrayListB = cVarI.f22817a.f22581a.b(le.g.class);
                                int size = arrayListB.size();
                                int i12 = 0;
                                while (true) {
                                    if (i12 >= size) {
                                        gVar = null;
                                        break;
                                    }
                                    Object obj = arrayListB.get(i12);
                                    int i13 = i12 + 1;
                                    ArrayList arrayList4 = arrayListB;
                                    gVar = (le.g) ((u) obj).f27851f;
                                    int i14 = size;
                                    if (fVar.d() == gVar.f27798c) {
                                        hashSet5 = cVarI.f22818b;
                                        break;
                                    }
                                    size = i14;
                                    arrayListB = arrayList4;
                                    i12 = i13;
                                }
                                if (gVar == null) {
                                    logger.fine("There is no DS record for '" + String.valueOf(aVar12) + "', server gives empty result");
                                }
                                if (gVar != null) {
                                    ae.b.a aVar15 = gVar.f27801f;
                                    ge.a aVar16 = i.f22836a;
                                    byte[] bArr3 = gVar.f27803h;
                                    fe.a aVar17 = (fe.a) aVar16.f23518b.get(aVar15);
                                    if (aVar17 == null) {
                                        aVar4 = new d.b(gVar.f27802g, u.b.DS, uVarC);
                                        c0059a2 = c0059aA;
                                        list5 = list6;
                                    } else {
                                        fVar.b();
                                        byte[] bArr4 = (byte[]) fVar.f27796a.clone();
                                        aVar12.u();
                                        byte[] bArr5 = (byte[]) aVar12.f21811c.clone();
                                        c0059a2 = c0059aA;
                                        byte[] bArr6 = new byte[bArr5.length + bArr4.length];
                                        list5 = list6;
                                        System.arraycopy(bArr5, 0, bArr6, 0, bArr5.length);
                                        System.arraycopy(bArr4, 0, bArr6, bArr5.length, bArr4.length);
                                        try {
                                            byte[] bArrA2 = aVar17.a(bArr6);
                                            if (!Arrays.equals(bArr3, bArrA2)) {
                                                int i15 = e.c.f22834a;
                                                String string = new BigInteger(1, bArrA2).toString(16);
                                                Locale locale = Locale.ROOT;
                                                String upperCase = string.toUpperCase(locale);
                                                String strValueOf = String.valueOf(uVarC);
                                                String strValueOf2 = String.valueOf(gVar);
                                                if (gVar.j == null) {
                                                    if (gVar.f27804i == null) {
                                                        gVar.f27804i = new BigInteger(1, bArr3);
                                                    }
                                                    gVar.j = gVar.f27804i.toString(16).toUpperCase(locale);
                                                }
                                                throw new e.c(j.g(a0.g.f("Digest for ", strValueOf, " does not match. Digest of delegating DNSSEC RR ", strValueOf2, " is '"), gVar.j, "' while we calculated '", upperCase, "'"));
                                            }
                                            aVar4 = null;
                                        } catch (Exception e10) {
                                            aVar4 = new d.a(aVar15, uVarC, e10);
                                        }
                                    }
                                    if (aVar4 != null) {
                                        hashSet4.add(aVar4);
                                        set = hashSet4;
                                    } else {
                                        set = hashSet5;
                                    }
                                } else {
                                    c0059a2 = c0059aA;
                                    list5 = list6;
                                    if (hashSet4.isEmpty()) {
                                        set = hashSet4;
                                        hashSet4.add(new d.i(aVar12));
                                        set = hashSet4;
                                    }
                                }
                            }
                            set = hashSet4;
                            if (set.isEmpty()) {
                                z12 = true;
                            } else {
                                hashSet3.addAll(set);
                            }
                            if (!aVarK.f22815b) {
                                logger.finer("SEP key is not self-signed.");
                            }
                            it3.remove();
                            bVar3 = this;
                            arrayList2 = arrayList3;
                            cVarG = cVar2;
                            it2 = it3;
                            aVar5 = aVar3;
                            list7 = list4;
                            c0059aA = c0059a2;
                            list6 = list5;
                        } else if (!Arrays.equals(fVar.f27794g, (byte[]) concurrentHashMap.get(aVar12))) {
                            hashSet4.add(new d.c(uVarC));
                        }
                        cVar2 = cVarG;
                        aVar3 = aVar5;
                        c0059a2 = c0059aA;
                        list5 = list6;
                        list4 = list7;
                        set = hashSet4;
                        set = hashSet4;
                        if (set.isEmpty()) {
                            z12 = true;
                        } else {
                            hashSet3.addAll(set);
                        }
                        if (!aVarK.f22815b) {
                            logger.finer("SEP key is not self-signed.");
                        }
                        it3.remove();
                        bVar3 = this;
                        arrayList2 = arrayList3;
                        cVarG = cVar2;
                        it2 = it3;
                        aVar5 = aVar3;
                        list7 = list4;
                        c0059aA = c0059a2;
                        list6 = list5;
                    }
                }
                cVar = cVarG;
                aVar = aVar5;
                c0059a = c0059aA;
                list3 = list6;
                list = list7;
                ArrayList arrayList5 = arrayList2;
                if (aVarK.f22815b && !z12) {
                    hashSet.addAll(hashSet3);
                }
                if (aVarK.f22814a && !aVarK.f22815b) {
                    hashSet.add(new d.g(bVar5.f5838a));
                }
                if (!arrayList5.isEmpty()) {
                    if (arrayList5.size() != list.size()) {
                        throw new e(bVar5, "Only some records are signed!");
                    }
                    hashSet.add(new d.h(bVar5));
                }
            } else {
                cVar = cVarG;
                aVar = aVar5;
                c0059a = c0059aA;
                list3 = list6;
                list = list7;
            }
            bVar2 = this;
            list2 = list3;
        }
        ce.a.C0059a c0059a3 = c0059a;
        c0059a3.f5823i = hashSet.isEmpty();
        List<u<? extends le.h>> list9 = aVar.f5807n;
        HashSet hashSet6 = new HashSet();
        List<u<? extends le.h>> list10 = list;
        u.b(hashSet6, s.class, list10);
        u.b(hashSet6, s.class, list2);
        u.b(hashSet6, s.class, list9);
        if (bVar2.f22813n) {
            List<u<? extends le.h>> listJ = j(list10);
            ArrayList arrayList6 = new ArrayList(listJ.size());
            c0059a3.f5826m = arrayList6;
            arrayList6.addAll(listJ);
            List<u<? extends le.h>> listJ2 = j(list2);
            ArrayList arrayList7 = new ArrayList(listJ2.size());
            c0059a3.f5827n = arrayList7;
            arrayList7.addAll(listJ2);
            List<u<? extends le.h>> listJ3 = j(list9);
            ArrayList arrayList8 = new ArrayList(listJ3.size());
            c0059a3.f5828o = arrayList8;
            arrayList8.addAll(listJ3);
        }
        new ce.a(c0059a3);
        return new c(cVar, hashSet6, hashSet);
    }

    /* JADX WARN: Code duplicated, block: B:106:0x02fa  */
    /* JADX WARN: Code duplicated, block: B:109:0x02fe  */
    /* JADX WARN: Code duplicated, block: B:113:0x0334 A[LOOP:5: B:107:0x02fb->B:113:0x0334, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:153:0x02cd A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:154:0x02df A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:155:0x030c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:70:0x0211  */
    /* JADX WARN: Code duplicated, block: B:92:0x02b1  */
    /* JADX WARN: Code duplicated, block: B:94:0x02cb  */
    /* JADX WARN: Code duplicated, block: B:99:0x02df  */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final a k(ce.b bVar, Collection collection, ArrayList arrayList) throws IOException {
        int i10;
        ArrayList arrayList2;
        le.f fVar;
        ArrayList arrayList3;
        de.a aVar;
        String str;
        String str2;
        String[] strArrSplit;
        String[] strArrSplit2;
        ArrayList arrayList4;
        int i11;
        Iterator it;
        le.f fVar2;
        int i12;
        d.b bVar2;
        Date date = new Date();
        ArrayList arrayList5 = new ArrayList();
        a aVar2 = new a();
        aVar2.f22814a = false;
        aVar2.f22815b = false;
        aVar2.f22816c = new HashSet();
        ArrayList arrayList6 = new ArrayList(arrayList.size());
        int size = arrayList.size();
        int i13 = 0;
        while (i13 < size) {
            Object obj = arrayList.get(i13);
            i13++;
            u uVarC = ((u) obj).c(s.class);
            if (uVarC != null) {
                s sVar = (s) uVarC.f27851f;
                if (sVar.f27840h.compareTo(date) < 0 || sVar.f27841i.compareTo(date) > 0) {
                    arrayList5.add(sVar);
                } else {
                    arrayList6.add(uVarC);
                }
            }
        }
        if (arrayList6.isEmpty()) {
            if (arrayList5.isEmpty()) {
                aVar2.f22816c.add(new d.h(bVar));
                return aVar2;
            }
            aVar2.f22816c.add(new d.e(bVar, arrayList5));
            return aVar2;
        }
        int size2 = arrayList6.size();
        int i14 = 0;
        while (i14 < size2) {
            Object obj2 = arrayList6.get(i14);
            int i15 = i14 + 1;
            u uVar = (u) obj2;
            D d10 = uVar.f27851f;
            de.a aVar3 = uVar.f27846a;
            s sVar2 = (s) d10;
            ArrayList arrayList7 = new ArrayList(collection.size());
            Iterator it2 = collection.iterator();
            while (it2.hasNext()) {
                u uVar2 = (u) it2.next();
                if (uVar2.f27847b == sVar2.f27835c && uVar2.f27846a.equals(aVar3)) {
                    arrayList7.add(uVar2);
                }
            }
            HashSet hashSet = new HashSet();
            u.b bVar3 = sVar2.f27835c;
            int i16 = sVar2.j;
            de.a aVar4 = sVar2.f27842k;
            u.b bVar4 = u.b.DNSKEY;
            int i17 = size2;
            if (bVar3 == bVar4) {
                ArrayList arrayList8 = new ArrayList(arrayList7.size());
                u.b(arrayList8, le.f.class, arrayList7);
                int size3 = arrayList8.size();
                i10 = i15;
                int i18 = 0;
                while (true) {
                    if (i18 >= size3) {
                        fVar = null;
                        break;
                    }
                    Object obj3 = arrayList8.get(i18);
                    int i19 = i18 + 1;
                    int i20 = size3;
                    u uVar3 = (u) obj3;
                    if (((le.f) uVar3.f27851f).d() == i16) {
                        fVar = (le.f) uVar3.f27851f;
                        break;
                    }
                    i18 = i19;
                    size3 = i20;
                }
                arrayList2 = arrayList6;
            } else {
                i10 = i15;
                u.b bVar5 = bVar.f5839b;
                de.a aVar5 = bVar.f5838a;
                arrayList2 = arrayList6;
                if (bVar5 == u.b.DS && aVar4.equals(aVar5)) {
                    hashSet.add(new d.i(aVar5));
                    uVar = uVar;
                    aVar3 = aVar3;
                    arrayList3 = arrayList7;
                    i16 = i16;
                } else {
                    u.a aVar6 = u.a.IN;
                    de.a aVar7 = de.a.j;
                    c cVarI = i(new ce.b(de.a.b(aVar4.toString()), bVar4, 0));
                    hashSet.addAll(cVarI.f22818b);
                    ArrayList arrayListB = cVarI.f22817a.f22581a.b(le.f.class);
                    int size4 = arrayListB.size();
                    int i21 = 0;
                    while (true) {
                        if (i21 >= size4) {
                            fVar = null;
                            break;
                        }
                        Object obj4 = arrayListB.get(i21);
                        i21++;
                        ArrayList arrayList9 = arrayListB;
                        u uVar4 = (u) obj4;
                        if (((le.f) uVar4.f27851f).d() == i16) {
                            fVar = (le.f) uVar4.f27851f;
                            break;
                        }
                        arrayListB = arrayList9;
                    }
                }
                aVar2.f22816c.addAll(hashSet);
                if (bVar.f5838a.equals(aVar4) && bVar3 == u.b.DNSKEY) {
                    it = arrayList3.iterator();
                    while (it.hasNext()) {
                        fVar2 = (le.f) ((u) it.next()).c(le.f.class).f27851f;
                        it.remove();
                        i12 = i16;
                        if (fVar2.d() == i12) {
                            aVar2.f22815b = true;
                        }
                        i16 = i12;
                    }
                    aVar2.f22814a = true;
                }
                aVar = aVar3;
                str = aVar.f21809a;
                str2 = aVar4.f21809a;
                if (str.equals(str2) && !str2.isEmpty()) {
                    strArrSplit = str.split("\\.");
                    strArrSplit2 = str2.split("\\.");
                    if (strArrSplit2.length <= strArrSplit.length) {
                        i11 = 1;
                        while (true) {
                            if (i11 <= strArrSplit2.length) {
                                arrayList4 = arrayList;
                                arrayList4.removeAll(arrayList3);
                            } else if (!strArrSplit2[strArrSplit2.length - i11].equals(strArrSplit[strArrSplit.length - i11])) {
                                i11++;
                            }
                        }
                    }
                    yd.a.f37177h.finer("Records at " + String.valueOf(aVar) + " are cross-signed with a key from " + String.valueOf(aVar4));
                    arrayList4 = arrayList;
                } else {
                    arrayList4 = arrayList;
                    arrayList4.removeAll(arrayList3);
                }
                arrayList4.remove(uVar);
                size2 = i17;
                i14 = i10;
                arrayList6 = arrayList2;
            }
            if (fVar == null) {
                throw new e(bVar, arrayList7.size() + " " + String.valueOf(bVar3) + " record(s) are signed using an unknown key.");
            }
            g gVar = (g) i.f22836a.f23519c.get(sVar2.f27836d);
            if (gVar == null) {
                bVar2 = new d.b(sVar2.f27837e, u.b.RRSIG, (u) arrayList7.get(0));
                aVar3 = aVar3;
                arrayList3 = arrayList7;
                i16 = i16;
            } else {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                DataOutputStream dataOutputStream = new DataOutputStream(byteArrayOutputStream);
                try {
                    sVar2.c(dataOutputStream);
                    byte b10 = sVar2.f27838f;
                    de.a aVar8 = ((u) arrayList7.get(0)).f27846a;
                    if (!aVar8.p()) {
                        if (aVar8.k() < b10) {
                            throw new e("Invalid RRsig record");
                        }
                        if (aVar8.k() > b10) {
                            be.b bVar6 = be.b.f4662e;
                            de.a aVarY = aVar8.y(b10);
                            aVarY.v();
                            be.b[] bVarArr = aVarY.f21814f;
                            be.b[] bVarArr2 = new be.b[bVarArr.length + 1];
                            System.arraycopy(bVarArr, 0, bVarArr2, 0, bVarArr.length);
                            bVarArr2[aVarY.f21814f.length] = bVar6;
                            aVar8 = new de.a(bVarArr2, true);
                        }
                    }
                    de.a aVar9 = aVar8;
                    ArrayList arrayList10 = new ArrayList(arrayList7.size());
                    int size5 = arrayList7.size();
                    for (int i22 = 0; i22 < size5; i22++) {
                        u uVar5 = (u) arrayList7.get(i22);
                        arrayList10.add(new u(aVar9, uVar5.f27847b, uVar5.f27849d, sVar2.f27839g, uVar5.f27851f).f());
                        size5 = size5;
                        arrayList7 = arrayList7;
                    }
                    arrayList3 = arrayList7;
                    Collections.sort(arrayList10, new h(aVar9.x() + 10));
                    int size6 = arrayList10.size();
                    int i23 = 0;
                    while (i23 < size6) {
                        Object obj5 = arrayList10.get(i23);
                        i23++;
                        dataOutputStream.write((byte[]) obj5);
                    }
                    dataOutputStream.flush();
                    if (!gVar.a(byteArrayOutputStream.toByteArray(), sVar2, fVar)) {
                        int size7 = arrayList3.size();
                        String strValueOf = String.valueOf(((u) arrayList3.get(0)).f27847b);
                        String str3 = arrayList3.size() > 1 ? "s" : "";
                        StringBuilder sb2 = new StringBuilder("Validation of ");
                        sb2.append(size7);
                        sb2.append(" ");
                        sb2.append(strValueOf);
                        sb2.append(" record");
                        throw new e(a0.a.c(sb2, str3, " failed: Signature is invalid."));
                    }
                    bVar2 = null;
                } catch (IOException e10) {
                    throw new RuntimeException(e10);
                }
            }
            if (bVar2 != null) {
                hashSet.add(bVar2);
            }
            aVar2.f22816c.addAll(hashSet);
            if (bVar.f5838a.equals(aVar4)) {
                it = arrayList3.iterator();
                while (it.hasNext()) {
                    fVar2 = (le.f) ((u) it.next()).c(le.f.class).f27851f;
                    it.remove();
                    i12 = i16;
                    if (fVar2.d() == i12) {
                        aVar2.f22815b = true;
                    }
                    i16 = i12;
                }
                aVar2.f22814a = true;
            }
            aVar = aVar3;
            str = aVar.f21809a;
            str2 = aVar4.f21809a;
            if (str.equals(str2)) {
                arrayList4 = arrayList;
                arrayList4.removeAll(arrayList3);
            } else {
                strArrSplit = str.split("\\.");
                strArrSplit2 = str2.split("\\.");
                if (strArrSplit2.length <= strArrSplit.length) {
                    i11 = 1;
                    while (true) {
                        if (i11 <= strArrSplit2.length) {
                            arrayList4 = arrayList;
                            arrayList4.removeAll(arrayList3);
                        } else if (!strArrSplit2[strArrSplit2.length - i11].equals(strArrSplit[strArrSplit.length - i11])) {
                            i11++;
                        }
                    }
                }
                yd.a.f37177h.finer("Records at " + String.valueOf(aVar) + " are cross-signed with a key from " + String.valueOf(aVar4));
                arrayList4 = arrayList;
            }
            arrayList4.remove(uVar);
            size2 = i17;
            i14 = i10;
            arrayList6 = arrayList2;
        }
        return aVar2;
    }
}
