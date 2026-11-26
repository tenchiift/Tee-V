package ng;

import ag.g0;
import ag.h0;
import ag.z;
import ah.e2;
import ah.i0;
import ah.m1;
import ah.o1;
import ah.p2;
import ah.v1;
import ah.x3;
import androidx.appcompat.app.q;
import androidx.appcompat.view.menu.r;
import com.applovin.impl.v8;
import com.huawei.hms.framework.common.NetworkUtil;
import java.io.Serializable;
import java.util.List;
import java.util.Locale;
import kg.g3;
import kotlin.jvm.internal.l;
import og.a0;
import og.m;
import vh.c0;
import xa.k;
import xc.n;

/* JADX INFO: loaded from: classes4.dex */
public final class e implements Serializable, Comparable {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f29044b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public String f29046d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f29047e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public c f29048f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public String f29049g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f29050h;
    public transient double j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f29052k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f29053l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f29054m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f29055n;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f29057p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public transient List<? extends fg.c> f29058q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public transient c f29059r;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public transient long f29061t;
    public transient m1 u;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public String f29043a = "";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f29045c = "";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final z<String, String> f29051i = new z<>(2);

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f29056o = NetworkUtil.UNAVAILABLE;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public transient int f29060s = -1;

    public final String a(String str) {
        return this.f29051i.d(str);
    }

    public final void b(String str, String str2) {
        z<String, String> zVar = this.f29051i;
        if (str2 == null || n.J(str2)) {
            zVar.i(str, null);
        } else {
            zVar.i(str, str2);
        }
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        g3.a aVar = g3.f26686i;
        return c0.a(this, obj, g3.a.n(aVar, g3.f26646a0.y(true)), g3.f26656c0.l(true), g3.a.n(aVar, g3.f26651b0.y(true)));
    }

    public final String displayName() {
        a0.a aVarD;
        if (jg.d.f25667a) {
            ah.a.f(20529943674880L, k.f36809a);
            return r.f(this.f29057p, "Sample channel ");
        }
        String str = this.f29045c;
        a0 a0Var = a0.f29882a;
        if (a0.h()) {
            e2.f761a.getClass();
            if (!e2.f762b) {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                if (studio.scillarium.ottnavigator.b.a.a().l() && g3.R2.l(true) && (aVarD = a0.d(this.f29054m, false)) != null) {
                    e2.f764d.getClass();
                    if (p2.f().length != 1) {
                        return v8.d(str, " (", aVarD.f29889d, ")");
                    }
                }
            }
        }
        return str;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || !e.class.equals(obj.getClass())) {
            return false;
        }
        return l.a(this.f29043a, ((e) obj).f29043a);
    }

    public final int hashCode() {
        return this.f29043a.hashCode();
    }

    public final boolean k() {
        return this.f29052k;
    }

    public final long p() {
        if (!this.f29052k) {
            cc.n nVar = g0.f588c;
            return System.currentTimeMillis() + g0.f586a;
        }
        if (this.f29053l > 0) {
            cc.n nVar2 = g0.f588c;
            return (System.currentTimeMillis() + g0.f586a) - this.f29053l;
        }
        m mVarA = a0.a(this);
        if (mVarA != null) {
            cc.n nVar3 = g0.f588c;
            return (System.currentTimeMillis() + g0.f586a) - h0.s(Double.valueOf(mVarA.d()));
        }
        cc.n nVar4 = g0.f588c;
        return System.currentTimeMillis() + g0.f586a;
    }

    public final m1 q() {
        m1 m1Var = this.u;
        if (m1Var != null) {
            long j = this.f29061t;
            e2.f761a.getClass();
            if (j >= e2.f769i.f1056e) {
                return m1Var;
            }
        }
        e2.f761a.getClass();
        v1 v1Var = e2.f769i;
        m1 m1VarF = v1Var.f1053b.f(this.f29043a, new o1(0, this));
        this.f29061t = v1Var.f1056e;
        this.u = m1VarF;
        return m1VarF;
    }

    public final boolean r() {
        if (l.a(a("a"), "1")) {
            return true;
        }
        c cVar = this.f29048f;
        return (cVar != null ? cVar.f29017a : null) == og.i.Adult || a("p_k") != null;
    }

    public final String toString() {
        String str = this.f29043a;
        c cVar = this.f29048f;
        String str2 = null;
        String str3 = cVar != null ? cVar.f29018b : null;
        String str4 = this.f29045c;
        String str5 = this.f29052k ? "A" : "";
        String str6 = this.f29055n ? "N" : "";
        String str7 = this.f29050h;
        String strConcat = str7 != null ? "epg#".concat(str7) : "";
        m mVarA = a0.a(this);
        if (mVarA != null) {
            a0.a aVar = mVarA.f30064a;
            if (aVar == null) {
                aVar = null;
            }
            if (aVar != null) {
                str2 = aVar.f29889d;
            }
        }
        StringBuilder sbF = a0.g.f("Channel ", str, " [", str3, "]/[");
        a0.f.d(sbF, str4, "] ", str5, str6);
        return q.c(sbF, strConcat, " of ", str2);
    }

    public final boolean u() {
        cc.n nVar = x3.f1092a;
        if (x3.c(1)) {
            return l.a(q().j, Boolean.TRUE) || (!l.a(q().j, Boolean.FALSE) && r());
        }
        return false;
    }

    public final int v(c cVar) {
        c cVar2 = cVar == null ? this.f29048f : cVar;
        if (this.f29060s >= 0 && l.a(this.f29059r, cVar2)) {
            return this.f29060s + 1;
        }
        e2.f761a.getClass();
        i0 i0Var = e2.f765e;
        if (cVar == null) {
            cVar = this.f29048f;
        }
        int iIndexOf = i0.l(i0Var, cVar, false, 62).indexOf(this);
        return iIndexOf == -1 ? NetworkUtil.UNAVAILABLE : iIndexOf + 1;
    }

    public final void w(String str, String str2) {
        if (str == null || n.J(str)) {
            if (str2.length() != 0) {
                str2 = str2.toLowerCase(Locale.getDefault());
            }
            this.f29043a = str2;
            return;
        }
        int length = str.length() - 1;
        int i10 = 0;
        boolean z10 = false;
        while (i10 <= length) {
            boolean z11 = l.b(str.charAt(!z10 ? i10 : length), 32) <= 0;
            if (z10) {
                if (!z11) {
                    break;
                } else {
                    length--;
                }
            } else if (z11) {
                i10++;
            } else {
                z10 = true;
            }
        }
        this.f29043a = str.subSequence(i10, length + 1).toString();
    }

    public final void x(String str) {
        if (str == null || str.length() == 0 || str.equalsIgnoreCase(this.f29045c)) {
            return;
        }
        this.f29046d = str;
    }
}
