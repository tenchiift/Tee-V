package kg;

import ah.n3;
import ah.u3;
import ah.x3;
import android.app.Activity;
import android.os.Handler;
import androidx.fragment.app.FragmentActivity;
import com.applovin.impl.v8;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import studio.scillarium.ottnavigator.MainActivity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class v0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static fh.e f26934a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static ah.e f26935b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static pc.a<? extends z0> f26936c = new ah.e(7);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static wh.n0 f26937d;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final boolean f26938a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final boolean f26939b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final boolean f26940c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final boolean f26941d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final dc.v f26942e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static final dc.u f26943f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public static final dc.u f26944g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public static final dc.v f26945h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public static boolean f26946i;
        public static final boolean j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public static final boolean f26947k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public static boolean f26948l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public static final boolean f26949m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public static final boolean f26950n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public static final boolean f26951o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public static final boolean f26952p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public static final boolean f26953q;

        static {
            boolean z10 = !studio.scillarium.ottnavigator.a.f33453f;
            f26938a = z10;
            f26939b = true;
            f26940c = z10;
            f26941d = z10;
            dc.v vVar = dc.v.f21756a;
            f26942e = vVar;
            dc.u uVar = dc.u.f21755a;
            f26943f = uVar;
            f26944g = uVar;
            f26945h = vVar;
            j = z10;
            f26947k = z10;
            f26949m = true;
            f26950n = true;
            f26951o = true;
            f26952p = true;
            f26953q = true;
        }
    }

    public static final class b<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            String lowerCase = (String) ((cc.j) t10).f5589b;
            if (lowerCase.length() != 0) {
                lowerCase = lowerCase.toLowerCase(Locale.getDefault());
            }
            String lowerCase2 = (String) ((cc.j) t11).f5589b;
            if (lowerCase2.length() != 0) {
                lowerCase2 = lowerCase2.toLowerCase(Locale.getDefault());
            }
            return com.google.android.gms.common.api.internal.n.b(lowerCase, lowerCase2);
        }
    }

    public static final class c implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ k f26954a;

        public c(k kVar) {
            this.f26954a = kVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                studio.scillarium.ottnavigator.c cVarP = ((MainActivity) this.f26954a.f26826a).p();
                if (cVarP != null) {
                    cVarP.h0();
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class d implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ k f26955a;

        public d(k kVar) {
            this.f26955a = kVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                studio.scillarium.ottnavigator.c cVarP = ((MainActivity) this.f26955a.f26826a).p();
                if (cVarP != null) {
                    cVarP.h0();
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class e implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ Activity f26956a;

        public e(Activity activity) {
            this.f26956a = activity;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                if (studio.scillarium.ottnavigator.b.a.a().g()[0] == 0) {
                    vh.h1 h1Var = vh.h1.f35887a;
                    Activity activity = this.f26956a;
                    h1Var.getClass();
                    vh.h1.b(activity);
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static String a(List list) {
        return list.size() > 10 ? dc.s.h0(list, "; ", null, null, null, 62) : dc.s.h0(list, "\n", null, null, null, 62);
    }

    public static boolean b(k kVar, z0 z0Var) {
        a.f26945h.getClass();
        if (z0Var.f26994h != null) {
            a.f26943f.getClass();
            a.f26944g.getClass();
        }
        if (z0Var.u && !kVar.f26830e) {
            return false;
        }
        if (z0Var.f27005t && kVar.f26829d) {
            return false;
        }
        return ((Boolean) z0Var.f26998m.invoke(kVar)).booleanValue();
    }

    public static Map c(k kVar) {
        ag.z<String, Object> zVar;
        ag.z<String, Object> zVar2;
        Object objD;
        if (kVar != null && (zVar2 = kVar.f26836l) != null && (objD = zVar2.d("playerActions")) != null) {
            return (Map) objD;
        }
        e3 e3Var = e3.f26561h;
        Map mapSingletonMap = Collections.singletonMap(e3Var.f26591a, e3Var.k());
        e3.f26557f.getClass();
        e3[] e3VarArr = (e3[]) e3.f26559g.getValue();
        ArrayList arrayList = new ArrayList();
        int i10 = 0;
        for (e3 e3Var2 : e3VarArr) {
            if (e3Var2 != e3.f26561h) {
                arrayList.add(e3Var2);
            }
        }
        ArrayList arrayList2 = new ArrayList(dc.m.O(arrayList));
        int size = arrayList.size();
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            e3 e3Var3 = (e3) obj;
            androidx.appcompat.view.menu.r.i(e3Var3.f26591a, e3Var3.k(), arrayList2);
        }
        LinkedHashMap linkedHashMapI = dc.b0.i(mapSingletonMap, dc.b0.n(dc.s.r0(arrayList2, new b())));
        if (kVar != null && (zVar = kVar.f26836l) != null) {
            zVar.i("playerActions", linkedHashMapI);
        }
        return linkedHashMapI;
    }

    public static boolean d(k kVar, z0 z0Var, sh.h hVar) {
        ArrayList arrayList = kVar.f26827b;
        if (arrayList.isEmpty()) {
            return false;
        }
        z0 z0Var2 = (z0) dc.s.i0(arrayList);
        arrayList.remove(z0Var2);
        e(kVar, z0Var2, z0Var, hVar);
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:210:0x0418 A[PHI: r3
      0x0418: PHI (r3v29 java.lang.CharSequence) = (r3v25 java.lang.CharSequence), (r3v31 java.lang.CharSequence) binds: [B:216:0x042e, B:208:0x0415] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:277:0x0551  */
    /* JADX WARN: Code duplicated, block: B:308:0x05ff  */
    /* JADX WARN: Code duplicated, block: B:322:0x0637  */
    /* JADX WARN: Code duplicated, block: B:352:0x06cd  */
    /* JADX WARN: Code duplicated, block: B:395:0x07a0  */
    /* JADX WARN: Code duplicated, block: B:465:0x08e1  */
    /* JADX WARN: Code duplicated, block: B:467:0x08eb  */
    /* JADX WARN: Code duplicated, block: B:469:0x08f0  */
    /* JADX WARN: Code duplicated, block: B:470:0x08fb  */
    /* JADX WARN: Code duplicated, block: B:475:0x090a A[PHI: r5
      0x090a: PHI (r5v36 java.lang.CharSequence) = (r5v33 java.lang.CharSequence), (r5v38 java.lang.CharSequence) binds: [B:481:0x0920, B:473:0x0907] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:476:0x090c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:477:0x090e  */
    /* JADX WARN: Code duplicated, block: B:478:0x0916  */
    /* JADX WARN: Code duplicated, block: B:480:0x091a  */
    /* JADX WARN: Code duplicated, block: B:483:0x0923  */
    /* JADX WARN: Code duplicated, block: B:485:0x0926  */
    /* JADX WARN: Code duplicated, block: B:486:0x0929  */
    /* JADX WARN: Multi-variable type inference failed */
    public static void e(k kVar, z0 z0Var, z0 z0Var2, sh.h hVar) {
        List<z0> list;
        String strE;
        Object obj;
        pc.l<k, CharSequence> lVar;
        cc.j jVar;
        cc.j jVar2;
        String str;
        String str2;
        CharSequence charSequence;
        String strE2;
        String strE3;
        CharSequence charSequence2;
        String str3;
        String strE4;
        CharSequence charSequence3;
        Map map;
        String str4;
        String strE5;
        Integer num;
        gg.a aVar;
        CharSequence charSequence4;
        CharSequence charSequence5;
        boolean z10;
        String str5;
        String strE6;
        pc.a<String> aVar2;
        String str6;
        String strE7;
        CharSequence charSequence6;
        String str7;
        pc.a<String> aVar3;
        String str8;
        String strE8;
        CharSequence charSequence7;
        pc.a<String> aVar4;
        String str9;
        String strE9;
        CharSequence charSequence8;
        String strE10;
        pc.a<String> aVar5;
        String str10;
        String strE11;
        String str11;
        String strE12;
        String str12;
        CharSequence charSequenceE;
        CharSequence charSequence9;
        String str13;
        String strE13;
        String str14;
        CharSequence charSequence10;
        CharSequence charSequence11;
        String str15;
        String strE14;
        String str16;
        CharSequence charSequence12;
        String strE15;
        String str17;
        CharSequence charSequence13;
        String strE16;
        String str18;
        String strE17;
        String str19;
        String strE18;
        String strE19;
        List list2;
        CharSequence charSequence14;
        final k kVar2 = kVar;
        final z0 z0Var3 = z0Var;
        z0 z0Var4 = z0Var2;
        String str20 = null;
        Object[] objArr = 0;
        kVar2.j = null;
        boolean zB = b(kVar, z0Var);
        List<z0> list3 = z0Var3.f26999n;
        if (!zB || (list = list3) == null || list.isEmpty()) {
            return;
        }
        if (hVar != null) {
            hVar.e();
            cc.r rVar = cc.r.f5602a;
        }
        final sh.h hVar2 = hVar == null ? new sh.h(str20, (pc.a) (objArr == true ? 1 : 0), 7) : hVar;
        pc.l<k, String> lVar2 = z0Var3.f26988b;
        final int i10 = 1;
        int i11 = 0;
        if (lVar2 == null || (strE = (String) lVar2.invoke(kVar2)) == null) {
            strE = null;
        } else if (strE.length() > 0) {
            StringBuilder sb2 = new StringBuilder();
            char cCharAt = strE.charAt(0);
            strE = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), strE, 1);
        }
        hVar2.f32804a = strE;
        hVar2.f32816n = new pc.a() { // from class: kg.e0
            @Override // pc.a
            public final Object invoke() {
                switch (i10) {
                    case 0:
                        v0.d(kVar2, z0Var3, hVar2);
                        return cc.r.f5602a;
                    default:
                        return Boolean.valueOf(v0.d(kVar2, z0Var3, hVar2));
                }
            }
        };
        z0 z0Var5 = kVar2.f26835k;
        if (z0Var5 != null) {
            hVar2.f32813k = new cc.j(new gg.a(69), new f0(kVar2, z0Var5));
            cc.r rVar2 = cc.r.f5602a;
        }
        ArrayList arrayList = new ArrayList();
        pc.l<k, CharSequence> lVar3 = z0Var3.f26990d;
        if (lVar3 != null && (charSequence14 = (CharSequence) lVar3.invoke(kVar2)) != null) {
            arrayList.add(charSequence14);
        }
        pc.l<k, List<String>> lVar4 = z0Var3.f26997l;
        if (lVar4 != null && (list2 = (List) lVar4.invoke(kVar2)) != null) {
            Iterator it = list2.iterator();
            while (it.hasNext()) {
                arrayList.add((String) it.next());
            }
            cc.r rVar3 = cc.r.f5602a;
        }
        if (!arrayList.isEmpty()) {
            ArrayList arrayList2 = new ArrayList(dc.m.O(arrayList));
            int size = arrayList.size();
            int i12 = 0;
            while (i12 < size) {
                Object obj2 = arrayList.get(i12);
                i12++;
                arrayList2.add(((CharSequence) obj2).toString());
            }
            sh.h.h(hVar2, a(arrayList2), null, 2);
        }
        for (final z0 z0Var6 : list3) {
            boolean zB2 = b(kVar2, z0Var6);
            pc.l<k, Map<String, String>> lVar5 = z0Var6.j;
            g3 g3Var = z0Var6.f26994h;
            pc.l<k, cc.r> lVar6 = z0Var6.f27001p;
            pc.l<k, Integer> lVar7 = z0Var6.f26992f;
            cg.z zVar = z0Var6.f26995i;
            pc.l<k, CharSequence> lVar8 = z0Var6.f26990d;
            pc.l<k, CharSequence> lVar9 = z0Var6.f26989c;
            pc.l<k, gg.a> lVar10 = z0Var6.f26993g;
            pc.l<k, String> lVar11 = z0Var6.f26988b;
            if (!zB2) {
                obj = null;
            } else if (!z0Var6.f26987a) {
                pc.l<k, Object> lVar12 = z0Var6.f26991e;
                Object objInvoke = lVar12 != null ? lVar12.invoke(kVar2) : null;
                if (objInvoke == null) {
                    lVar = lVar9;
                    jVar = new cc.j(null, null);
                } else {
                    lVar = lVar9;
                    if (objInvoke instanceof Integer) {
                        jVar2 = new cc.j(null, objInvoke);
                    } else if (objInvoke instanceof gg.a) {
                        jVar2 = new cc.j(objInvoke, null);
                    } else {
                        jVar = new cc.j(null, null);
                    }
                    jVar = jVar2;
                }
                gg.a aVar6 = (gg.a) jVar.f5588a;
                Integer num2 = (Integer) jVar.f5589b;
                if (!z0Var6.f27002q || kVar2.f26828c) {
                    obj = null;
                    if (g3Var == null) {
                        pc.l<k, CharSequence> lVar13 = lVar;
                        int i13 = 0;
                        if (zVar == null) {
                            final sh.h hVar3 = hVar2;
                            if (z0Var6.f26999n != null) {
                                if (lVar11 == null || (strE4 = (String) lVar11.invoke(kVar2)) == null) {
                                    strE4 = null;
                                } else if (strE4.length() > 0) {
                                    StringBuilder sb3 = new StringBuilder();
                                    char cCharAt2 = strE4.charAt(0);
                                    strE4 = a0.g.e(sb3, Character.isLowerCase(cCharAt2) ? a4.c.q(cCharAt2, Locale.getDefault()) : String.valueOf(cCharAt2), strE4, 1);
                                }
                                Integer num3 = lVar7 != null ? (Integer) lVar7.invoke(kVar2) : null;
                                int i14 = lVar10 != null ? ((gg.a) lVar10.invoke(kVar2)).f23529a : 24;
                                hVar2 = hVar3;
                                sh.h.d(hVar2, strE4, (lVar13 == null || (charSequence3 = (CharSequence) lVar13.invoke(kVar2)) == null) ? lVar8 != null ? (CharSequence) lVar8.invoke(kVar2) : null : charSequence3, null, false, false, aVar6, num2, new gg.a(i14), num3, null, null, kotlin.jvm.internal.l.a(z0Var4, z0Var6), k(kVar2, z0Var6), null, false, new i0(kVar2, z0Var6, z0Var3, hVar3), 26140);
                            } else if (z0Var6.f27000o == null && lVar6 == null) {
                                if (lVar11 == null || (str3 = (String) lVar11.invoke(kVar2)) == null) {
                                    strE3 = null;
                                } else if (str3.length() > 0) {
                                    StringBuilder sb4 = new StringBuilder();
                                    char cCharAt3 = str3.charAt(0);
                                    strE3 = a0.g.e(sb4, Character.isLowerCase(cCharAt3) ? a4.c.q(cCharAt3, Locale.getDefault()) : String.valueOf(cCharAt3), str3, 1);
                                } else {
                                    strE3 = str3;
                                }
                                Integer num4 = lVar7 != null ? (Integer) lVar7.invoke(kVar2) : null;
                                int i15 = lVar10 != null ? ((gg.a) lVar10.invoke(kVar2)).f23529a : 23;
                                final int i16 = 0;
                                hVar2 = hVar3;
                                sh.h.d(hVar2, strE3, (lVar13 == null || (charSequence2 = (CharSequence) lVar13.invoke(kVar2)) == null) ? lVar8 != null ? (CharSequence) lVar8.invoke(kVar2) : null : charSequence2, null, false, false, aVar6, num2, new gg.a(i15), num4, null, null, kotlin.jvm.internal.l.a(z0Var4, z0Var6), k(kVar2, z0Var6), null, false, new pc.a() { // from class: kg.e0
                                    @Override // pc.a
                                    public final Object invoke() {
                                        switch (i16) {
                                            case 0:
                                                v0.d(kVar2, z0Var3, hVar3);
                                                return cc.r.f5602a;
                                            default:
                                                return Boolean.valueOf(v0.d(kVar2, z0Var3, hVar3));
                                        }
                                    }
                                }, 26140);
                            } else {
                                hVar2 = hVar3;
                                if (lVar11 == null || (strE2 = (String) lVar11.invoke(kVar2)) == null) {
                                    i11 = 0;
                                    str = null;
                                } else {
                                    if (strE2.length() > 0) {
                                        StringBuilder sb5 = new StringBuilder();
                                        i11 = 0;
                                        char cCharAt4 = strE2.charAt(0);
                                        strE2 = a0.g.e(sb5, Character.isLowerCase(cCharAt4) ? a4.c.q(cCharAt4, Locale.getDefault()) : String.valueOf(cCharAt4), strE2, 1);
                                    } else {
                                        i11 = 0;
                                    }
                                    str = strE2;
                                }
                                Integer num5 = lVar7 != null ? (Integer) lVar7.invoke(kVar2) : null;
                                int i17 = lVar10 != null ? ((gg.a) lVar10.invoke(kVar2)).f23529a : 22;
                                pc.l<k, CharSequence> lVar14 = z0Var6.f26989c;
                                if (lVar14 == null || (charSequence = (CharSequence) lVar14.invoke(kVar2)) == null) {
                                    pc.l<k, CharSequence> lVar15 = z0Var6.f26990d;
                                    if (lVar15 != null) {
                                        CharSequence charSequence15 = (CharSequence) lVar15.invoke(kVar2);
                                        String str21 = str;
                                        charSequence = charSequence15;
                                        str2 = str21;
                                    } else {
                                        str2 = str;
                                        charSequence = null;
                                    }
                                } else {
                                    String str22 = str;
                                    charSequence = charSequence15;
                                    str2 = str22;
                                }
                                sh.h.d(hVar2, str2, charSequence, null, false, false, aVar6, num2, new gg.a(i17), num5, null, null, kotlin.jvm.internal.l.a(z0Var4, z0Var6), k(kVar2, z0Var6), null, false, new n0(kVar2, z0Var6, z0Var3, z0Var4), 58908);
                            }
                        } else if (!zVar.f5934i || kVar2.f26828c) {
                            boolean z11 = zVar.f5930e;
                            if (z11 && lVar6 != null) {
                                if (lVar11 == null || (strE10 = (String) lVar11.invoke(kVar2)) == null) {
                                    aVar4 = zVar.f5935k;
                                    if (aVar4 != null || (strE9 = (String) aVar4.invoke()) == null) {
                                        str9 = null;
                                    } else {
                                        if (strE9.length() > 0) {
                                            StringBuilder sb6 = new StringBuilder();
                                            char cCharAt5 = strE9.charAt(0);
                                            strE9 = a0.g.e(sb6, Character.isLowerCase(cCharAt5) ? a4.c.q(cCharAt5, Locale.getDefault()) : String.valueOf(cCharAt5), strE9, 1);
                                        }
                                        str9 = strE9;
                                    }
                                } else {
                                    if (strE10.length() > 0) {
                                        StringBuilder sb7 = new StringBuilder();
                                        char cCharAt6 = strE10.charAt(0);
                                        strE10 = a0.g.e(sb7, Character.isLowerCase(cCharAt6) ? a4.c.q(cCharAt6, Locale.getDefault()) : String.valueOf(cCharAt6), strE10, 1);
                                    }
                                    if (strE10 == null) {
                                        aVar4 = zVar.f5935k;
                                        if (aVar4 != null) {
                                            str9 = null;
                                        } else {
                                            str9 = null;
                                        }
                                    } else {
                                        str9 = strE10;
                                    }
                                }
                                gg.a aVar7 = lVar10 != null ? (gg.a) lVar10.invoke(kVar2) : null;
                                boolean zA = zVar.a();
                                sh.h.d(hVar2, str9, (lVar13 == null || (charSequence8 = (CharSequence) lVar13.invoke(kVar2)) == null) ? lVar8 != null ? (CharSequence) lVar8.invoke(kVar2) : null : charSequence8, null, false, false, null, null, aVar7, null, null, Boolean.valueOf(zA), kotlin.jvm.internal.l.a(z0Var4, z0Var6), k(kVar2, z0Var6), null, false, new r0(kVar2, z0Var6, z0Var3, z0Var4, 0), 58236);
                            } else if (z11) {
                                if (lVar11 == null || (strE8 = (String) lVar11.invoke(kVar2)) == null) {
                                    aVar3 = zVar.f5935k;
                                    if (aVar3 != null || (strE8 = (String) aVar3.invoke()) == null) {
                                        str8 = null;
                                    } else {
                                        if (strE8.length() > 0) {
                                            StringBuilder sb8 = new StringBuilder();
                                            char cCharAt7 = strE8.charAt(0);
                                            strE8 = a0.g.e(sb8, Character.isLowerCase(cCharAt7) ? a4.c.q(cCharAt7, Locale.getDefault()) : String.valueOf(cCharAt7), strE8, 1);
                                        }
                                        str8 = strE8;
                                    }
                                } else {
                                    if (strE8.length() > 0) {
                                        StringBuilder sb9 = new StringBuilder();
                                        char cCharAt8 = strE8.charAt(0);
                                        strE8 = a0.g.e(sb9, Character.isLowerCase(cCharAt8) ? a4.c.q(cCharAt8, Locale.getDefault()) : String.valueOf(cCharAt8), strE8, 1);
                                    }
                                    if (strE8 == null) {
                                        aVar3 = zVar.f5935k;
                                        if (aVar3 != null) {
                                        }
                                        str8 = null;
                                    } else {
                                        str8 = strE8;
                                    }
                                }
                                gg.a aVar8 = lVar10 != null ? (gg.a) lVar10.invoke(kVar2) : null;
                                boolean zA2 = zVar.a();
                                sh.h.d(hVar2, str8, (lVar13 == null || (charSequence7 = (CharSequence) lVar13.invoke(kVar2)) == null) ? lVar8 != null ? (CharSequence) lVar8.invoke(kVar2) : null : charSequence7, new hh.p(4, z0Var6, kVar2), false, false, null, null, aVar8, null, null, Boolean.valueOf(zA2), kotlin.jvm.internal.l.a(z0Var4, z0Var6), k(kVar2, z0Var6), null, false, new f0(z0Var6, kVar2), 58232);
                            } else if (zVar.f5933h || lVar5 != null) {
                                z0 z0Var7 = z0Var4;
                                String strC = zVar.c();
                                pc.a<Map<String, String>> aVar9 = zVar.f5932g;
                                if (aVar9 == null || (map = (Map) aVar9.invoke()) == null) {
                                    map = lVar5 != null ? (Map) lVar5.invoke(kVar2) : dc.v.f21756a;
                                }
                                if (lVar11 == null || (str5 = (String) lVar11.invoke(kVar2)) == null) {
                                    hVar2 = hVar2;
                                } else {
                                    if (str5.length() > 0) {
                                        StringBuilder sb10 = new StringBuilder();
                                        char cCharAt9 = str5.charAt(0);
                                        strE6 = a0.g.e(sb10, Character.isLowerCase(cCharAt9) ? a4.c.q(cCharAt9, Locale.getDefault()) : String.valueOf(cCharAt9), str5, 1);
                                    } else {
                                        strE6 = str5;
                                    }
                                    if (strE6 != null) {
                                        str4 = strE6;
                                    }
                                    if (lVar7 != null) {
                                        num = (Integer) lVar7.invoke(kVar2);
                                    } else {
                                        num = null;
                                    }
                                    if (lVar10 != null) {
                                        aVar = (gg.a) lVar10.invoke(kVar2);
                                    } else {
                                        aVar = null;
                                    }
                                    if (lVar13 != null || (charSequence5 = (CharSequence) lVar13.invoke(kVar2)) == null) {
                                        if (lVar8 != null) {
                                            charSequence4 = (CharSequence) lVar8.invoke(kVar2);
                                        } else {
                                            charSequence4 = null;
                                        }
                                        if (charSequence4 == null) {
                                            charSequence5 = (String) map.get(strC);
                                            if (charSequence5 != null) {
                                                charSequence4 = charSequence5;
                                            } else {
                                                charSequence4 = strC;
                                            }
                                        }
                                    } else {
                                        charSequence4 = charSequence5;
                                    }
                                    if (lVar6 != null) {
                                        z10 = true;
                                    } else {
                                        z10 = false;
                                    }
                                    sh.h hVar4 = hVar2;
                                    z0Var3 = z0Var;
                                    hVar2 = hVar4;
                                    sh.h.d(hVar2, str4, charSequence4, null, false, false, aVar6, num2, aVar, num, null, null, kotlin.jvm.internal.l.a(z0Var7, z0Var6), k(kVar2, z0Var6), null, z10, new u0(kVar2, z0Var, z0Var6, map, hVar4, 0), 26140);
                                    z0Var4 = z0Var2;
                                }
                                pc.a<String> aVar10 = zVar.f5935k;
                                if (aVar10 == null || (strE5 = (String) aVar10.invoke()) == null) {
                                    str4 = null;
                                } else {
                                    if (strE5.length() > 0) {
                                        StringBuilder sb11 = new StringBuilder();
                                        char cCharAt10 = strE5.charAt(0);
                                        strE5 = a0.g.e(sb11, Character.isLowerCase(cCharAt10) ? a4.c.q(cCharAt10, Locale.getDefault()) : String.valueOf(cCharAt10), strE5, 1);
                                    }
                                    str4 = strE5;
                                }
                                if (lVar7 != null) {
                                    num = (Integer) lVar7.invoke(kVar2);
                                } else {
                                    num = null;
                                }
                                if (lVar10 != null) {
                                    aVar = (gg.a) lVar10.invoke(kVar2);
                                } else {
                                    aVar = null;
                                }
                                if (lVar13 != null) {
                                    if (lVar8 != null) {
                                        charSequence4 = (CharSequence) lVar8.invoke(kVar2);
                                    } else {
                                        charSequence4 = null;
                                    }
                                    if (charSequence4 == null) {
                                        charSequence5 = (String) map.get(strC);
                                        if (charSequence5 != null) {
                                            charSequence4 = charSequence5;
                                        } else {
                                            charSequence4 = strC;
                                        }
                                    }
                                } else {
                                    if (lVar8 != null) {
                                        charSequence4 = (CharSequence) lVar8.invoke(kVar2);
                                    } else {
                                        charSequence4 = null;
                                    }
                                    if (charSequence4 == null) {
                                        charSequence5 = (String) map.get(strC);
                                        if (charSequence5 != null) {
                                            charSequence4 = charSequence5;
                                        } else {
                                            charSequence4 = strC;
                                        }
                                    }
                                }
                                if (lVar6 != null) {
                                    z10 = true;
                                } else {
                                    z10 = false;
                                }
                                sh.h hVar5 = hVar2;
                                z0Var3 = z0Var;
                                hVar2 = hVar5;
                                sh.h.d(hVar2, str4, charSequence4, null, false, false, aVar6, num2, aVar, num, null, null, kotlin.jvm.internal.l.a(z0Var7, z0Var6), k(kVar2, z0Var6), null, z10, new u0(kVar2, z0Var, z0Var6, map, hVar5, 0), 26140);
                                z0Var4 = z0Var2;
                            } else {
                                if (lVar11 == null || (str7 = (String) lVar11.invoke(kVar2)) == null) {
                                    aVar2 = zVar.f5935k;
                                    if (aVar2 != null || (strE7 = (String) aVar2.invoke()) == null) {
                                        str6 = null;
                                    } else {
                                        if (strE7.length() > 0) {
                                            StringBuilder sb12 = new StringBuilder();
                                            char cCharAt11 = strE7.charAt(0);
                                            strE7 = a0.g.e(sb12, Character.isLowerCase(cCharAt11) ? a4.c.q(cCharAt11, Locale.getDefault()) : String.valueOf(cCharAt11), strE7, 1);
                                        }
                                        str6 = strE7;
                                    }
                                } else {
                                    if (str7.length() > 0) {
                                        StringBuilder sb13 = new StringBuilder();
                                        char cCharAt12 = str7.charAt(0);
                                        strE7 = a0.g.e(sb13, Character.isLowerCase(cCharAt12) ? a4.c.q(cCharAt12, Locale.getDefault()) : String.valueOf(cCharAt12), str7, 1);
                                    } else {
                                        strE7 = str7;
                                    }
                                    if (strE7 == null) {
                                        aVar2 = zVar.f5935k;
                                        if (aVar2 != null) {
                                        }
                                        str6 = null;
                                    } else {
                                        str6 = strE7;
                                    }
                                }
                                Integer num6 = lVar7 != null ? (Integer) lVar7.invoke(kVar2) : null;
                                gg.a aVar11 = lVar10 != null ? (gg.a) lVar10.invoke(kVar2) : null;
                                if (lVar13 == null || (charSequenceE = (CharSequence) lVar13.invoke(kVar2)) == null) {
                                    charSequence6 = lVar8 != null ? (CharSequence) lVar8.invoke(kVar2) : null;
                                    if (charSequence6 == null) {
                                        CharSequence charSequenceE2 = ag.h0.E(zVar.c());
                                        charSequence6 = charSequenceE2;
                                    }
                                } else {
                                    charSequence6 = charSequenceE2;
                                }
                                boolean zA3 = kotlin.jvm.internal.l.a(z0Var4, z0Var6);
                                ah.t2 t2VarK = k(kVar2, z0Var6);
                                k kVar3 = kVar2;
                                z0Var3 = z0Var;
                                kVar2 = kVar3;
                                sh.h.d(hVar2, str6, charSequence6, null, false, false, aVar6, num2, aVar11, num6, null, null, zA3, t2VarK, null, false, new n3(z0Var6, kVar3, z0Var3, z0Var4, 1), 58908);
                            }
                            z0Var3 = z0Var;
                        } else {
                            if (lVar11 == null || (strE12 = (String) lVar11.invoke(kVar2)) == null) {
                                aVar5 = zVar.f5935k;
                                if (aVar5 != null || (strE11 = (String) aVar5.invoke()) == null) {
                                    str10 = null;
                                } else {
                                    if (strE11.length() > 0) {
                                        StringBuilder sb14 = new StringBuilder();
                                        char cCharAt13 = strE11.charAt(0);
                                        strE11 = a0.g.e(sb14, Character.isLowerCase(cCharAt13) ? a4.c.q(cCharAt13, Locale.getDefault()) : String.valueOf(cCharAt13), strE11, 1);
                                    }
                                    str11 = strE11;
                                    str10 = str11;
                                }
                            } else {
                                if (strE12.length() > 0) {
                                    StringBuilder sb15 = new StringBuilder();
                                    char cCharAt14 = strE12.charAt(0);
                                    strE12 = a0.g.e(sb15, Character.isLowerCase(cCharAt14) ? a4.c.q(cCharAt14, Locale.getDefault()) : String.valueOf(cCharAt14), strE12, 1);
                                }
                                str11 = strE12;
                                if (str11 == null) {
                                    aVar5 = zVar.f5935k;
                                    if (aVar5 != null) {
                                    }
                                    str10 = null;
                                } else {
                                    str10 = str11;
                                }
                            }
                            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                            sh.h.d(hVar2, str10, studio.scillarium.ottnavigator.b.a.a().getString(R.string.feature_requires_premium), null, false, false, aVar6, num2, null, null, null, null, kotlin.jvm.internal.l.a(z0Var4, z0Var6), null, null, false, new l0(kVar2, z0Var3, z0Var6, i13), 55196);
                        }
                    } else if (!g3Var.f26795g || kVar2.f26828c) {
                        boolean z12 = g3Var.f26796h;
                        if (!z12 || lVar6 == null) {
                            pc.l<k, CharSequence> lVar16 = lVar;
                            if (z12) {
                                if (lVar11 == null || (strE15 = (String) lVar11.invoke(kVar2)) == null) {
                                    str16 = null;
                                } else {
                                    if (strE15.length() > 0) {
                                        StringBuilder sb16 = new StringBuilder();
                                        char cCharAt15 = strE15.charAt(0);
                                        strE15 = a0.g.e(sb16, Character.isLowerCase(cCharAt15) ? a4.c.q(cCharAt15, Locale.getDefault()) : String.valueOf(cCharAt15), strE15, 1);
                                    }
                                    str16 = strE15;
                                }
                                gg.a aVar12 = lVar10 != null ? (gg.a) lVar10.invoke(kVar2) : null;
                                boolean zL = g3Var.l(true);
                                sh.h.d(hVar2, str16, (lVar16 == null || (charSequence12 = (CharSequence) lVar16.invoke(kVar2)) == null) ? lVar8 != null ? (CharSequence) lVar8.invoke(kVar2) : null : charSequence12, new hh.u(1, z0Var6, kVar2), false, false, null, null, aVar12, null, null, Boolean.valueOf(zL), kotlin.jvm.internal.l.a(z0Var4, z0Var6), k(kVar2, z0Var6), null, false, new ah.z0(2, z0Var6, kVar2), 58232);
                            } else if (lVar5 != null) {
                                String strY = g3Var.y(true);
                                final Map map2 = (Map) lVar5.invoke(kVar2);
                                if (lVar11 == null || (str15 = (String) lVar11.invoke(kVar2)) == null) {
                                    hVar2 = hVar2;
                                    str14 = null;
                                } else {
                                    if (str15.length() > 0) {
                                        StringBuilder sb17 = new StringBuilder();
                                        char cCharAt16 = str15.charAt(0);
                                        strE14 = a0.g.e(sb17, Character.isLowerCase(cCharAt16) ? a4.c.q(cCharAt16, Locale.getDefault()) : String.valueOf(cCharAt16), str15, 1);
                                    } else {
                                        strE14 = str15;
                                    }
                                    str14 = strE14;
                                }
                                Integer num7 = lVar7 != null ? (Integer) lVar7.invoke(kVar2) : null;
                                gg.a aVar13 = lVar10 != null ? (gg.a) lVar10.invoke(kVar2) : null;
                                if (lVar16 == null || (charSequence11 = (CharSequence) lVar16.invoke(kVar2)) == null) {
                                    charSequence10 = lVar8 != null ? (CharSequence) lVar8.invoke(kVar2) : null;
                                    if (charSequence10 == null) {
                                        charSequence11 = (String) map2.get(strY);
                                        if (charSequence11 != null) {
                                            charSequence10 = charSequence11;
                                        } else {
                                            charSequence10 = strY;
                                        }
                                    }
                                } else {
                                    charSequence10 = charSequence11;
                                }
                                boolean z13 = lVar6 != null;
                                boolean zA4 = kotlin.jvm.internal.l.a(z0Var4, z0Var6);
                                ah.t2 t2VarK2 = k(kVar2, z0Var6);
                                final k kVar4 = kVar2;
                                z0Var3 = z0Var;
                                final z0 z0Var8 = z0Var4;
                                kVar2 = kVar4;
                                hVar2 = hVar2;
                                z0Var4 = z0Var8;
                                sh.h.d(hVar2, str14, charSequence10, null, false, false, aVar6, num2, aVar13, num7, null, null, zA4, t2VarK2, null, z13, new pc.a() { // from class: kg.j0
                                    @Override // pc.a
                                    public final Object invoke() {
                                        z0 z0Var9 = z0Var6;
                                        pc.l<k, cc.r> lVar17 = z0Var9.f27001p;
                                        k kVar5 = kVar4;
                                        z0 z0Var10 = z0Var3;
                                        if (lVar17 != null) {
                                            kVar5.j = new s0(kVar5, z0Var10, z0Var8, 0);
                                            lVar17.invoke(kVar5);
                                        } else {
                                            v0.j(kVar5, z0Var10, z0Var9, map2, hVar2, z0Var9.f26994h, null, 192);
                                        }
                                        return cc.r.f5602a;
                                    }
                                }, 26140);
                            } else {
                                if (lVar11 == null || (str13 = (String) lVar11.invoke(kVar2)) == null) {
                                    str12 = null;
                                } else {
                                    if (str13.length() > 0) {
                                        StringBuilder sb18 = new StringBuilder();
                                        char cCharAt17 = str13.charAt(0);
                                        strE13 = a0.g.e(sb18, Character.isLowerCase(cCharAt17) ? a4.c.q(cCharAt17, Locale.getDefault()) : String.valueOf(cCharAt17), str13, 1);
                                    } else {
                                        strE13 = str13;
                                    }
                                    str12 = strE13;
                                }
                                Integer num8 = lVar7 != null ? (Integer) lVar7.invoke(kVar2) : null;
                                gg.a aVar14 = lVar10 != null ? (gg.a) lVar10.invoke(kVar2) : null;
                                if (lVar16 == null || (charSequence9 = (CharSequence) lVar16.invoke(kVar2)) == null) {
                                    charSequenceE = lVar8 != null ? (CharSequence) lVar8.invoke(kVar2) : null;
                                    if (charSequenceE == null) {
                                        charSequenceE = ag.h0.E(g3Var.y(true));
                                    }
                                } else {
                                    charSequenceE = charSequence9;
                                }
                                sh.h.d(hVar2, str12, charSequenceE, null, false, false, aVar6, num2, aVar14, num8, null, null, kotlin.jvm.internal.l.a(z0Var4, z0Var6), k(kVar2, z0Var6), null, false, new k0(kVar2, z0Var6, z0Var3, z0Var4), 58908);
                            }
                        } else {
                            if (lVar11 == null || (strE16 = (String) lVar11.invoke(kVar2)) == null) {
                                str17 = null;
                            } else {
                                if (strE16.length() > 0) {
                                    StringBuilder sb19 = new StringBuilder();
                                    char cCharAt18 = strE16.charAt(0);
                                    strE16 = a0.g.e(sb19, Character.isLowerCase(cCharAt18) ? a4.c.q(cCharAt18, Locale.getDefault()) : String.valueOf(cCharAt18), strE16, 1);
                                }
                                str17 = strE16;
                            }
                            gg.a aVar15 = lVar10 != null ? (gg.a) lVar10.invoke(kVar2) : null;
                            boolean zL2 = g3Var.l(true);
                            sh.h.d(hVar2, str17, (lVar == null || (charSequence13 = (CharSequence) lVar.invoke(kVar2)) == null) ? lVar8 != null ? (CharSequence) lVar8.invoke(kVar2) : null : charSequence13, null, false, false, null, null, aVar15, null, null, Boolean.valueOf(zL2), kotlin.jvm.internal.l.a(z0Var4, z0Var6), k(kVar2, z0Var6), null, false, new i0(kVar2, z0Var6, z0Var3, z0Var4), 58236);
                        }
                    } else {
                        if (lVar11 == null || (strE17 = (String) lVar11.invoke(kVar2)) == null) {
                            str18 = null;
                        } else {
                            if (strE17.length() > 0) {
                                StringBuilder sb20 = new StringBuilder();
                                char cCharAt19 = strE17.charAt(0);
                                strE17 = a0.g.e(sb20, Character.isLowerCase(cCharAt19) ? a4.c.q(cCharAt19, Locale.getDefault()) : String.valueOf(cCharAt19), strE17, 1);
                            }
                            str18 = strE17;
                        }
                        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                        sh.h.d(hVar2, str18, studio.scillarium.ottnavigator.b.a.a().getString(R.string.feature_requires_premium), null, false, false, aVar6, num2, null, null, null, null, kotlin.jvm.internal.l.a(z0Var4, z0Var6), null, null, false, new h0(kVar2, z0Var3, z0Var6, 0), 55196);
                    }
                } else {
                    if (lVar11 == null || (strE18 = (String) lVar11.invoke(kVar2)) == null) {
                        str19 = null;
                    } else {
                        if (strE18.length() > 0) {
                            StringBuilder sb21 = new StringBuilder();
                            char cCharAt20 = strE18.charAt(0);
                            strE18 = a0.g.e(sb21, Character.isLowerCase(cCharAt20) ? a4.c.q(cCharAt20, Locale.getDefault()) : String.valueOf(cCharAt20), strE18, 1);
                        }
                        str19 = strE18;
                    }
                    obj = null;
                    sh.h.d(hVar2, str19, null, null, false, false, aVar6, num2, null, null, null, null, kotlin.jvm.internal.l.a(z0Var4, z0Var6), null, null, false, new g0(kVar2, z0Var3, z0Var6, 0), 55198);
                }
                i11 = 0;
            } else if (lVar11 != null && (strE19 = (String) lVar11.invoke(kVar2)) != null) {
                if (strE19.length() > 0) {
                    StringBuilder sb22 = new StringBuilder();
                    char cCharAt21 = strE19.charAt(i11);
                    strE19 = a0.g.e(sb22, Character.isLowerCase(cCharAt21) ? a4.c.q(cCharAt21, Locale.getDefault()) : String.valueOf(cCharAt21), strE19, 1);
                }
                hVar2.i(strE19);
            }
        }
        hVar2.g(kVar2.f26826a);
    }

    public static /* synthetic */ void f(k kVar, z0 z0Var, z0 z0Var2, sh.h hVar, int i10) {
        if ((i10 & 4) != 0) {
            z0Var2 = null;
        }
        if ((i10 & 8) != 0) {
            hVar = null;
        }
        e(kVar, z0Var, z0Var2, hVar);
    }

    public static void g(Activity activity, boolean z10) {
        boolean zL;
        if (activity == null) {
            return;
        }
        Boolean bool = ah.p0.f956a;
        if (bool != null) {
            zL = bool.booleanValue();
        } else {
            zL = g3.f26666e0.l(true);
            ah.p0.f956a = Boolean.valueOf(zL);
        }
        if (zL && !z10) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            new sh.e0(studio.scillarium.ottnavigator.b.a.a().getString(R.string.child_mode_unlock_cfg), new gh.h(activity, 5)).m(activity);
            return;
        }
        vh.h1.f35887a.getClass();
        if (vh.h1.f35888b >= 0) {
            cc.n nVar = ag.g0.f588c;
            long jCurrentTimeMillis = (System.currentTimeMillis() + ag.g0.f586a) - ag.h0.t(20);
            long jCurrentTimeMillis2 = System.currentTimeMillis() + ag.g0.f586a;
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            studio.scillarium.ottnavigator.b.a.a().getClass();
            if (jCurrentTimeMillis <= 1774905323798L && 1774905323798L <= jCurrentTimeMillis2) {
                Integer num = -1;
                long jLongValue = num.longValue();
                e eVar = new e(activity);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(eVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(eVar, jLongValue);
                }
            }
        }
        studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
        dh.e eVar2 = (dh.e) studio.scillarium.ottnavigator.b.a.b().f21854c.getValue();
        if (eVar2 != null && eVar2.f21839d.f627a == 0) {
            ah.e2.f(ah.e2.f761a, new ag.d(2));
        }
        cc.n nVar2 = x3.f1092a;
        x3.f(activity, new ah.f0(activity, 7));
    }

    public static void h(FragmentActivity fragmentActivity) {
        new k(fragmentActivity);
        if (studio.scillarium.ottnavigator.a.f33453f) {
            return;
        }
        og.a0 a0Var = og.a0.f29882a;
        if (og.a0.e()) {
            if (g3.f26745s0.l(true)) {
                boolean z10 = vh.m1.f35931a;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                vh.m1.B(fragmentActivity, v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.access_restricted), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_provider), ")"), null);
                return;
            } else if (((int) g3.f26778y0.t(true)) < 0) {
                boolean z11 = vh.m1.f35931a;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                vh.m1.B(fragmentActivity, v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.access_restricted), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.simplified_mode), ")"), null);
                return;
            }
        }
        cc.n nVar = x3.f1092a;
        x3.f(fragmentActivity, new u3(fragmentActivity, 5));
    }

    /* JADX WARN: Code duplicated, block: B:16:0x004a A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:17:0x004c  */
    /* JADX WARN: Code duplicated, block: B:18:0x0051  */
    /* JADX WARN: Code duplicated, block: B:35:0x0097  */
    /* JADX WARN: Code duplicated, block: B:47:0x00cc  */
    /* JADX WARN: Code duplicated, block: B:9:0x0033  */
    public static void i(final k kVar, final z0 z0Var, final z0 z0Var2, final Map map, final sh.h hVar, final g3 g3Var, final cg.z zVar, boolean z10) {
        final z0 z0Var3;
        sh.h hVar2;
        final g3 g3Var2;
        final cg.z zVar2;
        String str;
        String strC;
        String strE;
        pc.a<String> aVar;
        String strB;
        Integer num;
        if (z10 || (num = z0Var.f27007w) == null) {
            z0Var3 = z0Var2;
            hVar2 = hVar;
            g3Var2 = g3Var;
            zVar2 = zVar;
        } else {
            cc.n nVar = x3.f1092a;
            if (x3.c(num.intValue())) {
                z0Var3 = z0Var2;
                g3Var2 = g3Var;
                zVar2 = zVar;
                hVar2 = hVar;
                x3.e(z0Var.f27007w.intValue(), kVar.f26826a, new pc.a() { // from class: kg.m0
                    @Override // pc.a
                    public final Object invoke() {
                        v0.i(kVar, z0Var, z0Var3, map, hVar, g3Var2, zVar2, true);
                        return cc.r.f5602a;
                    }
                });
            } else {
                z0Var3 = z0Var2;
                hVar2 = hVar;
                g3Var2 = g3Var;
                zVar2 = zVar;
            }
        }
        boolean z11 = true;
        gg.a aVar2 = null;
        if (g3Var2 != null) {
            g3.a aVar3 = g3.f26686i;
            strC = g3Var2.y(true);
            if (strC != null) {
                str = strC;
            } else if (zVar2 != null) {
                strC = zVar2.c();
                str = strC;
            } else {
                str = null;
            }
        } else if (zVar2 != null) {
            strC = zVar2.c();
            str = strC;
        } else {
            str = null;
        }
        pc.l<k, List<String>> lVar = z0Var3.f26996k;
        List list = lVar != null ? (List) lVar.invoke(kVar) : null;
        hVar2.e();
        pc.l<k, String> lVar2 = z0Var3.f26988b;
        int i10 = 0;
        if (lVar2 != null && (strE = (String) lVar2.invoke(kVar)) != null) {
            if (strE.length() > 0) {
                StringBuilder sb2 = new StringBuilder();
                char cCharAt = strE.charAt(0);
                strE = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), strE, 1);
            }
            if (strE == null) {
                if (zVar2 != null) {
                    strE = null;
                } else {
                    strE = null;
                }
            }
        } else if (zVar2 != null || (aVar = zVar2.f5935k) == null || (strE = (String) aVar.invoke()) == null) {
            strE = null;
        } else if (strE.length() > 0) {
            StringBuilder sb3 = new StringBuilder();
            char cCharAt2 = strE.charAt(0);
            strE = a0.g.e(sb3, Character.isLowerCase(cCharAt2) ? a4.c.q(cCharAt2, Locale.getDefault()) : String.valueOf(cCharAt2), strE, 1);
        }
        hVar2.f32804a = strE;
        sh.h hVar3 = hVar;
        kVar = kVar;
        z0Var = z0Var;
        z0Var2 = z0Var3;
        hVar3.f32816n = new n0(kVar, z0Var, z0Var3, hVar3, 0);
        pc.l<k, List<String>> lVar3 = z0Var2.f26997l;
        List list2 = lVar3 != null ? (List) lVar3.invoke(kVar) : null;
        List list3 = list2;
        if (list3 != null && !list3.isEmpty()) {
            sh.h.h(hVar3, a(list2), null, 2);
        }
        if (g3Var2 == null || (strB = g3Var2.v()) == null) {
            strB = zVar2 != null ? zVar2.b() : null;
        }
        for (final Map.Entry entry : map.entrySet()) {
            if (list == null || list.contains(entry.getKey()) != z11 || kVar.f26828c) {
                String str2 = strB;
                gg.a aVar4 = aVar2;
                String str3 = str;
                List list4 = list;
                sh.h.d(hVar, (String) entry.getValue(), null, null, false, false, null, null, kotlin.jvm.internal.l.a(str2, entry.getKey()) ? new gg.a(45) : aVar4, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(entry.getKey(), str3)), false, null, null, false, new pc.a() { // from class: kg.p0
                    @Override // pc.a
                    public final Object invoke() {
                        g3 g3Var3 = g3Var;
                        Map.Entry entry2 = entry;
                        if (g3Var3 != null) {
                            g3.a.c(g3.f26686i, g3Var3, entry2.getKey());
                            og.b0.h(g3Var3.f26789a);
                        } else {
                            cg.z zVar3 = zVar;
                            if (zVar3 != null) {
                                zVar3.e(entry2.getKey());
                            }
                        }
                        z0 z0Var4 = z0Var2;
                        pc.l<k, cc.r> lVar4 = z0Var4.f27000o;
                        k kVar2 = kVar;
                        if (lVar4 != null) {
                            lVar4.invoke(kVar2);
                        }
                        v0.e(kVar2, z0Var, z0Var4, hVar);
                        if (kVar2.f26826a instanceof MainActivity) {
                            cc.n nVar2 = ag.g0.f588c;
                            Integer num2 = -1;
                            long jLongValue = num2.longValue();
                            y0 y0Var = new y0(kVar2);
                            if (jLongValue <= 0) {
                                ((Handler) ag.g0.f588c.getValue()).post(y0Var);
                            } else {
                                ((Handler) ag.g0.f588c.getValue()).postDelayed(y0Var, jLongValue);
                            }
                        }
                        return cc.r.f5602a;
                    }
                }, 31614);
                hVar3 = hVar;
                aVar2 = aVar4;
                list = list4;
                strB = str2;
                str = str3;
                z11 = true;
                i10 = 0;
            } else {
                CharSequence charSequence = (CharSequence) entry.getValue();
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                sh.h.d(hVar, charSequence, studio.scillarium.ottnavigator.b.a.a().getString(R.string.feature_requires_premium), null, false, false, null, null, null, null, null, null, false, null, null, false, new o0(kVar, z0Var, z0Var2, i10), 57340);
                hVar3 = hVar;
                aVar2 = aVar2;
                list = list;
                str = str;
                strB = strB;
                z11 = true;
                i10 = 0;
            }
        }
        hVar3.g(kVar.f26826a);
    }

    public static /* synthetic */ void j(k kVar, z0 z0Var, z0 z0Var2, Map map, sh.h hVar, g3 g3Var, cg.z zVar, int i10) {
        if ((i10 & 32) != 0) {
            g3Var = null;
        }
        if ((i10 & 64) != 0) {
            zVar = null;
        }
        i(kVar, z0Var, z0Var2, map, hVar, g3Var, zVar, false);
    }

    public static ah.t2 k(k kVar, z0 z0Var) {
        if (z0Var.f27003r == null) {
            return null;
        }
        return new ah.t2(1, z0Var, kVar);
    }
}
