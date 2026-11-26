package fg;

import a0.g;
import ag.a0;
import ag.h0;
import androidx.appcompat.view.menu.r;
import androidx.appcompat.widget.p;
import androidx.appcompat.widget.z;
import androidx.mediarouter.media.x;
import dc.k;
import dc.s;
import dc.u;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import xc.l;
import xc.n;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public String f22868a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f22869b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public List<String> f22870c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public List<String> f22871d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public List<String> f22872e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f22873f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f22874g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f22875h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f22876i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f22877k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public String f22878l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f22879m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public List<String> f22880n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f22881o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public String f22882p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public double f22883q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f22884r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public String f22885s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public String f22886t;

    public c() {
        this.f22868a = "";
        this.f22876i = "_";
    }

    public c(int i10, long j, long j10, String str, String str2, String str3) {
        this(j, j10, str);
        this.f22868a = str2;
        this.f22869b = str3;
        this.f22873f = i10;
    }

    public c(long j, long j10, String str) {
        this.f22868a = "";
        this.f22874g = j;
        this.f22875h = j10;
        this.f22876i = str;
    }

    public static List a(String str, List list) {
        List list2 = list;
        if (list2 == null || list2.isEmpty()) {
            return Collections.singletonList(str);
        }
        Iterator it = list.iterator();
        while (it.hasNext()) {
            if (l.r((String) it.next(), str)) {
                return list;
            }
        }
        ArrayList arrayList = new ArrayList(list);
        arrayList.add(str);
        return arrayList;
    }

    public static c b(c cVar, String str, a0 a0Var, int i10) {
        long j;
        if ((i10 & 1) != 0) {
            str = null;
        }
        if ((i10 & 2) != 0) {
            a0Var = null;
        }
        if (a0Var != null) {
            cVar.getClass();
            j = a0Var.f565a;
        } else {
            j = 0;
        }
        long j10 = cVar.f22874g + j;
        long j11 = cVar.f22875h + j;
        if (str == null) {
            str = cVar.f22876i;
        }
        c cVar2 = new c(j10, j11, str);
        cVar2.f22868a = cVar.f22868a;
        cVar2.f22869b = cVar.i();
        cVar2.f22870c = cVar.g();
        cVar2.f22871d = cVar.f();
        cVar2.f22872e = cVar.j();
        cVar2.f22873f = cVar.f22873f;
        cVar2.j = cVar.j;
        cVar2.f22877k = cVar.f22877k;
        cVar2.f22878l = cVar.f22878l;
        cVar2.f22879m = cVar.f22879m;
        cVar2.f22880n = cVar.h();
        cVar2.f22881o = cVar.f22881o;
        cVar2.f22882p = cVar.f22882p;
        cVar2.f22883q = cVar.f22883q;
        cVar2.f22884r = cVar.f22884r;
        cVar2.f22885s = cVar.f22885s;
        cVar2.f22886t = cVar.f22886t;
        return cVar2;
    }

    public static List l(List list, List list2) {
        List list3 = list2;
        if (list3 == null || list3.isEmpty()) {
            return null;
        }
        List list4 = list;
        if (list4 == null || list4.isEmpty()) {
            return list2;
        }
        if (list.containsAll(list3)) {
            return null;
        }
        ArrayList arrayList = new ArrayList(list2.size() + list.size());
        arrayList.addAll(list);
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : list2) {
            if (!arrayList.contains((String) obj)) {
                arrayList2.add(obj);
            }
        }
        arrayList.addAll(arrayList2);
        return arrayList;
    }

    public final String c() {
        String strF;
        int i10;
        int i11;
        int i12;
        String str = this.f22878l;
        int i13 = this.j;
        if (i13 <= 0 || (i11 = this.f22877k) <= 0 || (i12 = this.f22879m) <= 0) {
            int i14 = this.f22877k;
            if (i14 > 0 && (i10 = this.f22879m) > 0) {
                strF = x.c("E", i14, " [", i10, "]");
            } else if (i13 <= 0 || i14 <= 0) {
                strF = i14 > 0 ? r.f(i14, "E") : null;
            } else {
                strF = p.a(i13, "S", i14, " E");
            }
        } else {
            strF = g.c(z.f("S", i13, " E", i11, " ["), i12, "]");
        }
        boolean z10 = strF != null;
        if (str != null && z10) {
            return a9.b.c(strF, " — ", str);
        }
        if (str == null) {
            return z10 ? strF : "";
        }
        return str;
    }

    public final String d() {
        int i10;
        int i11;
        int i12;
        int i13 = this.j;
        if (i13 > 0 && (i11 = this.f22877k) > 0 && (i12 = this.f22879m) > 0) {
            StringBuilder sbF = z.f("S", i13, " E", i11, " P");
            sbF.append(i12);
            return sbF.toString();
        }
        int i14 = this.f22877k;
        if (i14 > 0 && (i10 = this.f22879m) > 0) {
            return p.a(i14, "E", i10, " P");
        }
        if (i13 > 0 && i14 > 0) {
            return p.a(i13, "S", i14, " E");
        }
        if (i14 > 0) {
            return r.f(i14, "E");
        }
        String str = this.f22878l;
        return (str == null || n.J(str)) ? "" : this.f22878l;
    }

    public final String e() {
        String strE = h0.E(c());
        if (strE == null) {
            return this.f22868a;
        }
        return this.f22878l != null ? a9.b.c(this.f22868a, " — ", strE) : a9.b.c(this.f22868a, "  ", strE);
    }

    public final List<String> f() {
        List<String> list = this.f22871d;
        return list == null ? u.f21755a : list;
    }

    public final List<String> g() {
        List<String> list = this.f22870c;
        return list == null ? u.f21755a : list;
    }

    public final List<String> h() {
        List<String> list = this.f22880n;
        return list == null ? u.f21755a : list;
    }

    public final String i() {
        String str = this.f22869b;
        return str == null ? "" : str;
    }

    public final List<String> j() {
        List<String> list = this.f22872e;
        return list == null ? u.f21755a : list;
    }

    public final int k() {
        return this.f22877k;
    }

    public final boolean m(c cVar) {
        String strI;
        boolean z10;
        String str;
        String str2;
        String str3;
        String str4;
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        String strI2 = i();
        if ((strI2 != null && !n.J(strI2)) || (strI = cVar.i()) == null || n.J(strI)) {
            z10 = false;
        } else {
            this.f22869b = cVar.i();
            z10 = true;
        }
        if (this.f22873f < 1900 && (i14 = cVar.f22873f) > 1900) {
            this.f22873f = i14;
            z10 = true;
        }
        if (this.j == 0 && (i13 = cVar.j) > 0) {
            this.j = i13;
            z10 = true;
        }
        if (this.f22877k == 0 && (i12 = cVar.f22877k) > 0) {
            this.f22877k = i12;
            z10 = true;
        }
        String str5 = this.f22878l;
        if ((str5 == null || n.J(str5)) && (str = cVar.f22878l) != null && !n.J(str)) {
            this.f22878l = cVar.f22878l;
            z10 = true;
        }
        if (this.f22879m == 0 && (i11 = cVar.f22879m) > 0) {
            this.f22879m = i11;
            z10 = true;
        }
        if (this.f22881o == 0 && (i10 = cVar.f22881o) > 0) {
            this.f22881o = i10;
            z10 = true;
        }
        if (this.f22883q < 1.0d) {
            double d10 = cVar.f22883q;
            if (d10 > 1.0d) {
                this.f22883q = d10;
                z10 = true;
            }
        }
        String str6 = this.f22882p;
        if ((str6 == null || n.J(str6)) && (str2 = cVar.f22882p) != null && !n.J(str2)) {
            this.f22882p = cVar.f22882p;
            z10 = true;
        }
        String str7 = this.f22885s;
        if ((str7 == null || n.J(str7)) && (str3 = cVar.f22885s) != null && !n.J(str3)) {
            this.f22885s = cVar.f22885s;
            z10 = true;
        }
        String str8 = this.f22886t;
        if ((str8 == null || n.J(str8)) && (str4 = cVar.f22886t) != null && !n.J(str4)) {
            this.f22886t = cVar.f22886t;
            z10 = true;
        }
        List<String> listL = l(g(), cVar.g());
        if (listL != null) {
            this.f22870c = listL;
            z10 = true;
        }
        List<String> listL2 = l(f(), cVar.f());
        if (listL2 != null) {
            this.f22871d = listL2;
            z10 = true;
        }
        List<String> listL3 = l(j(), cVar.j());
        if (listL3 != null) {
            this.f22872e = listL3;
            z10 = true;
        }
        List<String> listL4 = l(h(), cVar.h());
        if (listL4 == null) {
            return z10;
        }
        this.f22880n = listL4;
        return true;
    }

    public final boolean n() {
        return this.f22878l == null && this.j == 0 && this.f22877k == 0 && this.f22879m == 0;
    }

    public final void o(List<String> list) {
        this.f22871d = list;
    }

    public final void p(String str) {
        this.f22869b = str;
    }

    public final void q(List<String> list) {
        this.f22872e = list;
    }

    public final void r(int i10) {
        this.f22877k = i10;
    }

    public final void s(long j) {
        this.f22875h = j;
    }

    public final void t(int i10) {
        this.f22873f = i10;
    }

    public final String toString() {
        String strC;
        String str = this.f22868a;
        if (n()) {
            strC = null;
        } else {
            int i10 = this.j;
            int i11 = this.f22877k;
            int i12 = this.f22879m;
            String str2 = this.f22878l;
            StringBuilder sb2 = new StringBuilder();
            sb2.append(i10);
            sb2.append(".");
            sb2.append(i11);
            sb2.append(".");
            sb2.append(i12);
            strC = a0.a.c(sb2, " - ", str2);
        }
        return a0.a.b("Epg(", s.h0(k.v(new String[]{str, strC, new SimpleDateFormat("MMM-dd HH:mm", Locale.getDefault()).format(Long.valueOf(this.f22874g)) + "+" + ((int) (Math.abs(this.f22875h - this.f22874g) / 60000)) + "m"}), "; ", null, null, null, 62), ")");
    }
}
