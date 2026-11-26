package xg;

import ag.g0;
import ag.h0;
import ah.c0;
import ah.l4;
import ah.v2;
import android.app.Activity;
import android.content.SharedPreferences;
import cc.n;
import cc.r;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import dc.u;
import j$.util.Map;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.NoSuchElementException;
import jh.w;
import kg.g3;
import lh.m;
import lh.s;
import pc.l;
import sh.a3;
import sh.x;
import studio.scillarium.ottnavigator.R;
import vh.m1;
import vh.z;
import xc.o;

/* JADX INFO: loaded from: classes4.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Activity f36863a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final fg.c f36864b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final l<String, r> f36865c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final n f36866d = new n(new ah.e(23));

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f36867a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f36868b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f36869c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final Integer f36870d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final Boolean f36871e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final String f36872f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final String f36873g;

        public a(String str, String str2, String str3, Integer num, Boolean bool, String str4, String str5) {
            this.f36867a = str;
            this.f36868b = str2;
            this.f36869c = str3;
            this.f36870d = num;
            this.f36871e = bool;
            this.f36872f = str4;
            this.f36873g = str5;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof a)) {
                return false;
            }
            a aVar = (a) obj;
            return this.f36867a.equals(aVar.f36867a) && kotlin.jvm.internal.l.a(this.f36868b, aVar.f36868b) && kotlin.jvm.internal.l.a(this.f36869c, aVar.f36869c) && kotlin.jvm.internal.l.a(this.f36870d, aVar.f36870d) && kotlin.jvm.internal.l.a(this.f36871e, aVar.f36871e) && kotlin.jvm.internal.l.a(this.f36872f, aVar.f36872f) && kotlin.jvm.internal.l.a(this.f36873g, aVar.f36873g);
        }

        public final int hashCode() {
            int iHashCode = this.f36867a.hashCode() * 31;
            String str = this.f36868b;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.f36869c;
            int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 29791;
            Integer num = this.f36870d;
            int iHashCode4 = (iHashCode3 + (num == null ? 0 : num.hashCode())) * 31;
            Boolean bool = this.f36871e;
            int iHashCode5 = (iHashCode4 + (bool == null ? 0 : bool.hashCode())) * 31;
            String str3 = this.f36872f;
            int iHashCode6 = (iHashCode5 + (str3 == null ? 0 : str3.hashCode())) * 31;
            String str4 = this.f36873g;
            return iHashCode6 + (str4 != null ? str4.hashCode() : 0);
        }

        public final String toString() {
            StringBuilder sbF = a0.g.f("SubtitleResult(id=", this.f36867a, ", fileName=", this.f36868b, ", language=");
            sbF.append(this.f36869c);
            sbF.append(", format=null, hearingImpaired=null, downloadCount=");
            sbF.append(this.f36870d);
            sbF.append(", aiTranslated=");
            sbF.append(this.f36871e);
            sbF.append(", release=");
            sbF.append(this.f36872f);
            sbF.append(", downloadUrl=");
            return a0.a.c(sbF, this.f36873g, ")");
        }
    }

    public static final class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ List f36874a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ c f36875b;

        public b(List list, c cVar) {
            this.f36874a = list;
            this.f36875b = cVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            List list = this.f36874a;
            try {
                boolean zIsEmpty = list.isEmpty();
                c cVar = this.f36875b;
                if (zIsEmpty) {
                    cVar.e(cVar.f36864b.f22868a);
                } else {
                    c.b(list, cVar);
                }
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    /* JADX INFO: renamed from: xg.c$c, reason: collision with other inner class name */
    public static final class RunnableC0391c implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ List f36876a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ c f36877b;

        public RunnableC0391c(List list, c cVar) {
            this.f36876a = list;
            this.f36877b = cVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            List list = this.f36876a;
            try {
                boolean zIsEmpty = list.isEmpty();
                c cVar = this.f36877b;
                if (!zIsEmpty) {
                    c.b(list, cVar);
                    return;
                }
                boolean z10 = m1.f35931a;
                Activity activity = cVar.f36863a;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                m1.B(activity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_search_nothing_found), null);
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public c(Activity activity, fg.c cVar, l<? super String, r> lVar) {
        this.f36863a = activity;
        this.f36864b = cVar;
        this.f36865c = lVar;
    }

    public static HashMap a() {
        HashMap map = new HashMap();
        String[] iSOLanguages = Locale.getISOLanguages();
        int i10 = 0;
        while (true) {
            if (!(i10 < iSOLanguages.length)) {
                map.put("fre", "fr");
                map.put("ger", "de");
                map.put("dut", "nl");
                map.put("cze", "cs");
                map.put("rum", "ro");
                map.put("slo", "sk");
                map.put("gre", "el");
                map.put("may", "ms");
                map.put("chi", dh.f18614a);
                map.put("per", "fa");
                map.put("alb", "sq");
                map.put("arm", "hy");
                map.put("baq", "eu");
                map.put("bur", "my");
                map.put("geo", "ka");
                map.put("ice", "is");
                map.put("mac", "mk");
                map.put("mao", "mi");
                map.put("tib", "bo");
                map.put("wel", "cy");
                return map;
            }
            int i11 = i10 + 1;
            try {
                String str = iSOLanguages[i10];
                try {
                    Map.EL.putIfAbsent(map, new Locale(str).getISO3Language(), str);
                } catch (Exception unused) {
                }
                i10 = i11;
            } catch (ArrayIndexOutOfBoundsException e10) {
                throw new NoSuchElementException(e10.getMessage());
            }
        }
    }

    public static final void b(List list, c cVar) {
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        String str = null;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks_sub), (pc.a) null, 6);
        final l[] lVarArr = {new s(cVar, 4), new m(9)};
        for (a aVar : dc.s.r0(list, new Comparator() { // from class: fc.b
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                for (l lVar : lVarArr) {
                    int iB = com.google.android.gms.common.api.internal.n.b((Comparable) lVar.invoke(obj), (Comparable) lVar.invoke(obj2));
                    if (iB != 0) {
                        return iB;
                    }
                }
                return 0;
            }
        })) {
            ArrayList arrayList = new ArrayList();
            String str2 = aVar.f36869c;
            if (str2 != null) {
                arrayList.add(str2);
            }
            String strConcat = aVar.f36868b;
            if (strConcat != null) {
                if (strConcat.length() > 50) {
                    strConcat = o.r0(49, strConcat).concat("…");
                }
                arrayList.add(strConcat);
            }
            Boolean bool = Boolean.TRUE;
            String strH0 = dc.s.h0(arrayList, " - ", null, null, null, 62);
            StringBuilder sb2 = new StringBuilder();
            String str3 = aVar.f36872f;
            if (str3 != null) {
                sb2.append(str3);
            }
            if (kotlin.jvm.internal.l.a(aVar.f36871e, bool)) {
                if (sb2.length() > 0) {
                    sb2.append(" • ");
                }
                sb2.append("AI");
            }
            Integer num = aVar.f36870d;
            if (num != null) {
                int iIntValue = num.intValue();
                if (sb2.length() > 0) {
                    sb2.append(" • ");
                }
                sb2.append("↓ " + iIntValue);
            }
            String string = sb2.toString();
            if (string.length() <= 0) {
                string = str;
            }
            sh.h.d(hVar, strH0, string, null, false, false, null, 349, null, null, null, null, false, null, null, false, new l4(11, aVar, cVar), 65468);
            str = str;
        }
        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_search), null, null, false, false, null, 840, null, null, null, null, false, null, null, false, new v2(cVar, 16), 65470);
        hVar.g(cVar.f36863a);
    }

    public static a g(d.C0392d c0392d) {
        String str = c0392d.f36896a;
        d.c cVar = c0392d.f36898c;
        String str2 = cVar.f36892b;
        String str3 = cVar.f36891a;
        Integer num = cVar.f36893c;
        Boolean bool = cVar.f36895e;
        String str4 = cVar.f36894d;
        String str5 = c0392d.f36897b;
        return new a(str, str2, str3, num, bool, str4, str5 != null ? "opensubtitles://".concat(str5) : null);
    }

    public final List<String> c() {
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        String strE = h0.E(g3.f26774x1.y(true));
        int i10 = 0;
        if (strE != null) {
            List listW = xc.n.W(strE, new char[]{','}, 6);
            ArrayList arrayList = new ArrayList();
            Iterator it = listW.iterator();
            while (it.hasNext()) {
                String strE2 = h0.E((String) it.next());
                if (strE2 != null) {
                    arrayList.add(strE2);
                }
            }
            int size = arrayList.size();
            int i11 = 0;
            while (i11 < size) {
                Object obj = arrayList.get(i11);
                i11++;
                String strF = f((String) obj);
                if (strF != null) {
                    linkedHashSet.add(strF);
                }
            }
        }
        String strE3 = h0.E(g3.f26768w1.y(true));
        if (strE3 != null) {
            List listW2 = xc.n.W(strE3, new char[]{','}, 6);
            ArrayList arrayList2 = new ArrayList();
            Iterator it2 = listW2.iterator();
            while (it2.hasNext()) {
                String strE4 = h0.E((String) it2.next());
                if (strE4 != null) {
                    arrayList2.add(strE4);
                }
            }
            int size2 = arrayList2.size();
            while (i10 < size2) {
                Object obj2 = arrayList2.get(i10);
                i10++;
                String strF2 = f((String) obj2);
                if (strF2 != null) {
                    linkedHashSet.add(strF2);
                }
            }
        }
        String strE5 = z.f36032b;
        if (strE5 == null) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            SharedPreferences sharedPreferencesA = s1.a.a(studio.scillarium.ottnavigator.b.a.a());
            String language = studio.scillarium.ottnavigator.a.f33449b.get("ui-lang");
            if (language == null) {
                language = Locale.getDefault().getLanguage();
            }
            strE5 = h0.E(sharedPreferencesA.getString(g3.f26711m1.f26789a, language));
            if (strE5 == null) {
                strE5 = language;
            }
            z.f36032b = strE5;
        }
        String strF3 = f(strE5);
        if (strF3 != null) {
            linkedHashSet.add(strF3);
        }
        if (linkedHashSet.isEmpty()) {
            linkedHashSet.add("en");
        }
        return dc.s.x0(linkedHashSet);
    }

    public final void d() {
        c0 c0Var = new c0(this, 10);
        if (d.b()) {
            g0.d(new w(this, c0Var, new x(this.f36863a), 6));
        } else {
            c0Var.invoke(u.f21755a);
        }
    }

    public final void e(String str) {
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        a3 a3Var = new a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks_sub), false, null, 6);
        a3.p(a3Var, str, 2);
        a3Var.q(this.f36863a, null, new gh.h(this, 13));
    }

    public final String f(String str) {
        if (str == null || xc.n.J(str)) {
            return null;
        }
        String strH0 = xc.n.h0(xc.n.h0(xc.n.l0(str.toLowerCase(Locale.ROOT)).toString(), '-'), '_');
        return strH0.length() == 2 ? strH0 : (String) ((HashMap) this.f36866d.getValue()).get(strH0);
    }
}
