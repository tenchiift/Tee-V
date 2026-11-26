package ng;

import ah.e2;
import ah.r;
import ah.v1;
import com.huawei.hms.framework.common.NetworkUtil;
import java.io.Serializable;
import java.util.List;
import kg.f3;
import kg.g3;
import kotlin.jvm.internal.l;
import vh.c0;
import xc.n;

/* JADX INFO: loaded from: classes4.dex */
public class c implements Serializable, Comparable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public og.i f29017a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f29018b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f29019c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public String f29020d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public transient List<? extends c> f29021e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f29022f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public transient long f29023g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public transient r f29024h;

    public /* synthetic */ c(String str, String str2) {
        this(og.i.Generic, str, str2);
    }

    public c(og.i iVar, String str, String str2) {
        this.f29017a = iVar;
        this.f29018b = str2;
        this.f29019c = n.z(str, '|') ? str.replace('|', '_') : str;
        this.f29022f = NetworkUtil.UNAVAILABLE;
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        g3.a aVar = g3.f26686i;
        String strC = f3.f26607d0.c();
        if (strC == null) {
            strC = g3.f26646a0.y(true);
        }
        c0.b bVar = c0.b.f35799a;
        aVar.getClass();
        return c0.c(this, obj, g3.a.m(strC));
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || !getClass().equals(obj.getClass())) {
            return false;
        }
        return l.a(this.f29019c, ((c) obj).f29019c);
    }

    public int hashCode() {
        return this.f29019c.hashCode();
    }

    public int k() {
        int iOrdinal = this.f29017a.ordinal();
        if (iOrdinal == 4) {
            return -2147483647;
        }
        if (iOrdinal == 10) {
            return -2147483646;
        }
        switch (iOrdinal) {
            case 12:
                return NetworkUtil.UNAVAILABLE;
            case 13:
                return 2147483646;
            case 14:
                return 2147483645;
            case 15:
                return Integer.MIN_VALUE;
            case 16:
                return -2147483645;
            case 17:
                return 2147483644;
            default:
                return 0;
        }
    }

    public final r p() {
        r rVar = this.f29024h;
        if (rVar != null) {
            long j = this.f29023g;
            e2.f761a.getClass();
            if (j >= e2.f769i.f1056e) {
                return rVar;
            }
        }
        e2 e2Var = e2.f761a;
        e2Var.getClass();
        v1 v1Var = e2.f769i;
        r rVarK = v1Var.k(this);
        e2Var.getClass();
        this.f29023g = v1Var.f1056e;
        this.f29024h = rVarK;
        return rVarK;
    }

    public final String toString() {
        return a0.a.b("CAT'", this.f29018b, "'");
    }
}
