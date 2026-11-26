package ah;

import android.util.JsonWriter;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import java.io.IOException;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes4.dex */
public final class m1 {

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final cc.n f892v = new cc.n(new e(1));

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public String f893a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f894b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Integer f895c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Integer f896d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f897e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Integer f898f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public Boolean f899g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Integer f900h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Integer f901i;
    public Boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Boolean f902k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public String f903l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Integer f904m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public String f905n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Integer f906o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Boolean f907p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Integer f908q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public Boolean f909r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public Boolean f910s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public Integer f911t;
    public Object u;

    public m1(String str) {
        Boolean bool = Boolean.FALSE;
        this.f893a = str;
        this.f894b = null;
        this.f895c = null;
        this.f896d = null;
        this.f897e = null;
        this.f898f = null;
        this.f899g = null;
        this.f900h = null;
        this.f901i = null;
        this.j = null;
        this.f902k = null;
        this.f903l = null;
        this.f904m = null;
        this.f905n = null;
        this.f906o = null;
        this.f907p = null;
        this.f908q = null;
        this.f909r = bool;
        this.f910s = bool;
        this.f911t = null;
        this.u = dc.v.f21756a;
    }

    public final void a(pc.l<? super m1, cc.r> lVar) {
        lVar.invoke(this);
        e2.f761a.getClass();
        v1 v1Var = e2.f769i;
        v1Var.getClass();
        cc.n nVar = ag.g0.f588c;
        v1Var.f1057f.a();
    }

    /* JADX WARN: Type inference failed for: r1v0, types: [java.lang.Object, java.util.Map] */
    public final List<String> b() {
        String str = (String) this.u.get("tags");
        return str != null ? xc.n.W(str, new char[]{';'}, 6) : dc.u.f21755a;
    }

    /* JADX WARN: Type inference failed for: r1v7, types: [java.lang.Object, java.util.Map] */
    public final boolean c() {
        Object[] objArr = {this.f894b, this.f895c, this.f896d, this.f897e, this.f898f, this.f899g, this.f900h, this.f901i, this.j, this.f902k, this.f903l, this.f904m, this.f905n, this.f906o, this.f907p, this.f908q};
        for (int i10 = 0; i10 < 16; i10++) {
            if (objArr[i10] == null) {
            }
        }
        Boolean[] boolArr = {this.f909r, this.f910s};
        for (int i11 = 0; i11 < 2; i11++) {
            if (!kotlin.jvm.internal.l.a(boolArr[i11], Boolean.TRUE)) {
            }
        }
        Integer num = this.f911t;
        return (num != null ? num.intValue() : 0) < 10 && this.u.isEmpty();
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [java.lang.Object, java.util.Map] */
    /* JADX WARN: Type inference failed for: r1v0, types: [java.lang.Object, java.util.Map] */
    public final void d(Object obj, String str) {
        if (kotlin.jvm.internal.l.a(obj, this.u.get(str))) {
            return;
        }
        HashMap map = new HashMap((Map) this.u);
        if (obj == null) {
            map.remove(str);
        } else {
            map.put(str, obj);
        }
        this.u = map;
    }

    public final void e(List<String> list) {
        String strH0 = dc.s.h0(list, com.huawei.openalliance.ad.constant.w.aG, null, null, null, 62);
        if (strH0.length() <= 0) {
            strH0 = null;
        }
        d(strH0, "tags");
    }

    public final boolean equals(Object obj) {
        String str = this.f893a;
        m1 m1Var = obj instanceof m1 ? (m1) obj : null;
        return kotlin.jvm.internal.l.a(str, m1Var != null ? m1Var.f893a : null);
    }

    public final void f(Integer num) {
        d(num, "vtrk");
    }

    public final String g(vh.i1 i1Var) throws IOException {
        StringBuilder sb2 = i1Var.f35891a;
        sb2.setLength(0);
        JsonWriter jsonWriter = new JsonWriter(i1Var);
        try {
            jsonWriter.beginObject();
            jsonWriter.name("id").value(this.f893a);
            String str = this.f894b;
            if (str != null) {
                jsonWriter.name("name").value(str);
            }
            Integer num = this.f895c;
            if (num != null) {
                jsonWriter.name("audioDelay").value(Integer.valueOf(num.intValue()));
            }
            Integer num2 = this.f896d;
            if (num2 != null) {
                jsonWriter.name("audioTrack").value(Integer.valueOf(num2.intValue()));
            }
            String str2 = this.f897e;
            if (str2 != null) {
                jsonWriter.name(com.huawei.openalliance.ad.constant.w.cl).value(str2);
            }
            Integer num3 = this.f898f;
            if (num3 != null) {
                jsonWriter.name("subTrack").value(Integer.valueOf(num3.intValue()));
            }
            Boolean bool = this.f899g;
            if (bool != null) {
                jsonWriter.name("child").value(bool.booleanValue());
            }
            Integer num4 = this.f900h;
            if (num4 != null) {
                jsonWriter.name("order").value(Integer.valueOf(num4.intValue()));
            }
            Integer num5 = this.f901i;
            if (num5 != null) {
                jsonWriter.name("num").value(Integer.valueOf(num5.intValue()));
            }
            Boolean bool2 = this.j;
            if (bool2 != null) {
                jsonWriter.name("restricted").value(bool2.booleanValue());
            }
            Boolean bool3 = this.f902k;
            if (bool3 != null) {
                jsonWriter.name("soundSoft").value(bool3.booleanValue());
            }
            String str3 = this.f903l;
            if (str3 != null) {
                jsonWriter.name("logoFile").value(str3);
            }
            Integer num6 = this.f904m;
            if (num6 != null) {
                jsonWriter.name("tz").value(Integer.valueOf(num6.intValue()));
            }
            String str4 = this.f905n;
            if (str4 != null) {
                jsonWriter.name("resize").value(str4);
            }
            Integer num7 = this.f906o;
            if (num7 != null) {
                jsonWriter.name("zoom").value(Integer.valueOf(num7.intValue()));
            }
            Boolean bool4 = this.f907p;
            if (bool4 != null) {
                jsonWriter.name("dup1").value(bool4.booleanValue());
            }
            Integer num8 = this.f908q;
            if (num8 != null) {
                jsonWriter.name(fv.f15036e).value(Integer.valueOf(num8.intValue()));
            }
            Boolean bool5 = this.f909r;
            Boolean bool6 = Boolean.TRUE;
            if (kotlin.jvm.internal.l.a(bool5, bool6)) {
                jsonWriter.name("fav").value(true);
            }
            if (kotlin.jvm.internal.l.a(this.f910s, bool6)) {
                jsonWriter.name("hide").value(true);
            }
            Integer num9 = this.f911t;
            if (num9 != null) {
                jsonWriter.name("cnt").value(Integer.valueOf(num9.intValue()));
            }
            Iterator it = ((Map) f892v.getValue()).entrySet().iterator();
            while (it.hasNext()) {
                ((i1) ((Map.Entry) it.next()).getValue()).f839b.invoke(this, jsonWriter);
            }
            jsonWriter.endObject();
            jsonWriter.close();
            return sb2.toString();
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(jsonWriter, th2);
                throw th3;
            }
        }
    }

    public final int hashCode() {
        return this.f893a.hashCode();
    }

    public final String toString() {
        return g(new vh.i1());
    }
}
