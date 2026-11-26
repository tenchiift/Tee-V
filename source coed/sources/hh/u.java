package hh;

import ah.m1;
import android.widget.TextView;
import java.net.HttpCookie;
import java.util.HashMap;
import java.util.Locale;
import kg.g3;
import kg.z0;
import oh.s2;
import okhttp3.internal.Util;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class u implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24127a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f24128b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f24129c;

    public /* synthetic */ u(int i10, Object obj, Object obj2) {
        this.f24127a = i10;
        this.f24128b = obj;
        this.f24129c = obj2;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x003d  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v1, types: [java.lang.Object, java.util.List] */
    @Override // pc.l
    public final Object invoke(Object obj) {
        String strE;
        int i10 = this.f24127a;
        String[] strArr = xa.k.f36809a;
        Object obj2 = this.f24129c;
        Object obj3 = this.f24128b;
        switch (i10) {
            case 0:
                v.a aVar = (v.a) obj3;
                m1 m1Var = (m1) obj;
                m1Var.d((String) dc.s.b0(aVar.f24132b), "epg");
                m1Var.d(((Object) Util.toHexString(Math.abs(((v.b) obj2).f24136b.hashCode()))) + ":" + ((Object) aVar.f24131a), "epgl");
                break;
            case 1:
                z0 z0Var = (z0) obj3;
                kg.k kVar = (kg.k) obj2;
                sh.h.c cVar = (sh.h.c) obj;
                pc.l<kg.k, String> lVar = z0Var.f26988b;
                if (lVar == null || (strE = (String) lVar.invoke(kVar)) == null) {
                    strE = null;
                } else if (strE.length() > 0) {
                    StringBuilder sb2 = new StringBuilder();
                    char cCharAt = strE.charAt(0);
                    strE = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), strE, 1);
                }
                cVar.f32828b = strE;
                g3 g3Var = z0Var.f26994h;
                g3.a aVar2 = g3.f26686i;
                cVar.a(g3Var.l(true));
                pc.l<kg.k, CharSequence> lVar2 = z0Var.f26990d;
                cVar.f32830d = lVar2 != null ? (CharSequence) lVar2.invoke(kVar) : null;
                break;
            case 2:
                s2.a aVar3 = (s2.a) obj3;
                ah.a.f(135935714918400L, strArr);
                TextView textView = aVar3.f30611h;
                textView.setText((String) obj);
                aVar3.a(textView);
                ((s2) obj2).Y(true);
                break;
            default:
                String str = (String) obj3;
                HashMap map = (HashMap) obj2;
                ah.a.f(66683662237696L, strArr);
                HttpCookie httpCookie = (HttpCookie) ((ag.z.a) obj).f631b;
                if (!httpCookie.hasExpired()) {
                    if (httpCookie.getDomain() != null) {
                        String domain = httpCookie.getDomain();
                        ah.a.f(66730906877952L, strArr);
                        if (xc.n.y(str, domain, false)) {
                            map.put(httpCookie.getName(), httpCookie.getValue());
                        }
                    } else {
                        map.put(httpCookie.getName(), httpCookie.getValue());
                    }
                }
                break;
        }
        return cc.r.f5602a;
    }
}
