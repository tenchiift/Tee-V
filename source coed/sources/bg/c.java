package bg;

import ag.g0;
import ag.z;
import ah.e2;
import ah.i0;
import ah.m1;
import ah.r;
import ah.v1;
import android.graphics.Typeface;
import android.net.Uri;
import cc.n;
import dc.m;
import dc.s;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import kotlin.jvm.internal.l;
import og.a0;
import og.i;
import okhttp3.OkHttpClient;
import studio.scillarium.ottnavigator.MainActivity;
import studio.scillarium.ottnavigator.R;
import vg.m0;
import vh.f1;
import vh.p;
import xa.k;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class c implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f4673a;

    public /* synthetic */ c(int i10) {
        this.f4673a = i10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.a
    public final Object invoke() {
        switch (this.f4673a) {
            case 0:
                return (OkHttpClient) f.j.getValue();
            case 1:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_qs_provider);
            case 2:
                boolean z10 = MainActivity.f33393p;
                return null;
            case 3:
                return 764;
            case 4:
                return 1037;
            case 5:
                return ah.a.f(152918015606784L, k.f36809a);
            case 6:
                return ah.a.f(152333900054528L, k.f36809a);
            case 7:
                String[] strArr = k.f36809a;
                n nVar = p.f35950a;
                return p.i() ? ah.a.f(158488588189696L, strArr) : ah.a.f(158514357993472L, strArr);
            case 8:
                String str = studio.scillarium.ottnavigator.b.f33463h.get("vod-series");
                if (str != null) {
                    return str;
                }
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.vod_folder_series);
                if (string.length() <= 0) {
                    return string;
                }
                StringBuilder sb2 = new StringBuilder();
                char cCharAt = string.charAt(0);
                return a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string, 1);
            case 9:
                i iVar = i.Recent;
                String[] strArr2 = k.f36809a;
                String strF = ah.a.f(28802050686976L, strArr2);
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_recent_channels);
                ah.a.f(28840705392640L, strArr2);
                return new ng.c(iVar, strF, string2);
            case 10:
                return m0.d.a();
            case 11:
                e2.f761a.getClass();
                v1 v1Var = e2.f769i;
                v1Var.getClass();
                List listL = i0.l(e2.f765e, null, false, 51);
                ArrayList arrayList = new ArrayList(m.O(listL));
                Iterator it = listL.iterator();
                while (it.hasNext()) {
                    arrayList.add(((ng.e) it.next()).f29043a);
                }
                Set setA0 = s.A0(arrayList);
                ArrayList arrayList2 = new ArrayList();
                Iterator<T> it2 = v1Var.f1053b.e().iterator();
                while (it2.hasNext()) {
                    z.a aVar = (z.a) it2.next();
                    String str2 = (String) aVar.f630a;
                    m1 m1Var = (m1) aVar.f631b;
                    if (!setA0.contains(str2) && !l.a(m1Var.f910s, Boolean.TRUE) && !m1Var.c()) {
                        n nVar2 = g0.f588c;
                        arrayList2.add(str2);
                    }
                }
                v1Var.f1053b.h(arrayList2);
                v1Var.f1057f.a();
                e2.f761a.getClass();
                List listJ = i0.j(e2.f765e, 5);
                ArrayList arrayList3 = new ArrayList(m.O(listJ));
                Iterator it3 = listJ.iterator();
                while (it3.hasNext()) {
                    arrayList3.add(((ng.c) it3.next()).f29019c);
                }
                Set setA1 = s.A0(arrayList3);
                ArrayList arrayList4 = new ArrayList();
                Iterator<T> it4 = v1Var.f1054c.e().iterator();
                while (it4.hasNext()) {
                    z.a aVar2 = (z.a) it4.next();
                    String str3 = (String) aVar2.f630a;
                    r rVar = (r) aVar2.f631b;
                    if (!xc.l.w(str3, "/sys", false) && !setA1.contains(str3) && !l.a(rVar.f989c, Boolean.TRUE) && !rVar.a()) {
                        n nVar3 = g0.f588c;
                        arrayList4.add(str3);
                    }
                }
                v1Var.f1054c.h(arrayList4);
                v1Var.f1058g.a();
                n nVar4 = g0.f588c;
                v1Var.f1056e = System.currentTimeMillis() + g0.f586a;
                return cc.r.f5602a;
            case 12:
                a0 a0Var = a0.f29882a;
                Iterable iterable = (Iterable) a0.f29883b;
                ArrayList arrayList5 = new ArrayList(m.O(iterable));
                Iterator it5 = iterable.iterator();
                while (it5.hasNext()) {
                    arrayList5.add(((a0.a) it5.next()).f29889d);
                }
                return s.A0(arrayList5);
            case 13:
                String str4 = studio.scillarium.ottnavigator.b.f33463h.get("vod-video");
                if (str4 != null) {
                    return str4;
                }
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.vod_folder_movies);
                if (string3.length() <= 0) {
                    return string3;
                }
                StringBuilder sb3 = new StringBuilder();
                char cCharAt2 = string3.charAt(0);
                return a0.g.e(sb3, Character.isLowerCase(cCharAt2) ? a4.c.q(cCharAt2, Locale.getDefault()) : String.valueOf(cCharAt2), string3, 1);
            case 14:
                return Uri.parse(ah.a.f(57840324575232L, k.f36809a));
            case 15:
                n nVar5 = p.f35950a;
                return Boolean.valueOf(p.i() && (p.b().getResources().getConfiguration().uiMode & 48) == 32);
            case 16:
                n nVar6 = f1.f35846a;
                return Uri.parse(f1.b(ah.a.f(16316580757504L, k.f36809a)));
            case 17:
                return Typeface.create("sans-serif-condensed", 0);
            case 18:
                return ah.a.f(46420006535168L, k.f36809a);
            default:
                return cc.r.f5602a;
        }
    }
}
