package ch;

import ag.g0;
import ag.h0;
import ah.d1;
import ah.e2;
import ah.i0;
import android.app.Activity;
import android.content.ContentResolver;
import android.content.Intent;
import android.net.Uri;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.s;
import cc.r;
import java.io.IOException;
import java.io.InputStream;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.Semaphore;
import kg.g3;
import nh.u;
import og.b0;
import oh.d4;
import oh.i2;
import oh.k4;
import org.json.JSONObject;
import sh.q1;
import sh.r2;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;
import studio.scillarium.ottnavigator.ui.Bread;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;
import vg.v;
import vh.y0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class m implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5958a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5959b;

    public /* synthetic */ m(Object obj, int i10) {
        this.f5958a = i10;
        this.f5959b = obj;
    }

    public /* synthetic */ m(String str, String str2) {
        this.f5958a = 9;
        this.f5959b = str2;
    }

    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        String str = null;
        switch (this.f5958a) {
            case 0:
                pc.l lVar = (pc.l) this.f5959b;
                String str2 = (String) obj;
                String[] strArr = xa.k.f36809a;
                ah.a.f(145023865716736L, strArr);
                if (lVar != null) {
                    ah.a.f(143542101999616L, strArr);
                    String strE = h0.E(str2);
                    if (strE == null) {
                        strE = ah.a.f(143563576836096L, strArr);
                    }
                    JSONObject jSONObject = new JSONObject(strE);
                    lVar.invoke(new o.a(jSONObject.optBoolean(ah.a.f(143576461737984L, strArr)), jSONObject.optString(ah.a.f(143606526509056L, strArr))));
                }
                return r.f5602a;
            case 1:
                jg.c cVar = (jg.c) this.f5959b;
                ng.h hVar = (ng.h) obj;
                hVar.getClass();
                e2.f761a.getClass();
                ng.e eVarH = i0.h(e2.f765e, hVar.f29064a);
                if (eVarH != null) {
                    b0.m("archive_channel", eVarH.f29045c);
                    b0.m("archive_show", hVar.k());
                    FragmentActivity fragmentActivityK = cVar.K();
                    ng.c cVar2 = eVarH.f29048f;
                    if (cVar2 != null || cVar2 != null) {
                        str = cVar2.f29019c;
                    }
                    u.a.a(fragmentActivityK, 1, eVarH, hVar, new Bread(str, eVarH.f29043a), 0L, null, false, false, 0, 992);
                }
                return r.f5602a;
            case 2:
                ah.a.f(112742891520000L, xa.k.f36809a);
                Semaphore semaphore = vh.h0.f35876a;
                vh.h0.i((Activity) this.f5959b, (ng.e) obj, null);
                return r.f5602a;
            case 3:
                PlayerActivity playerActivity = ((nh.o) this.f5959b).f29152a;
                if (!g3.W1.l(true)) {
                    u uVar = playerActivity.f33401o;
                    if ((uVar != null ? uVar : null).g()) {
                        cc.n nVar = g0.f588c;
                        playerActivity.f33400n = System.currentTimeMillis() + g0.f586a;
                    }
                }
                return r.f5602a;
            case 4:
                i2 i2Var = (i2) this.f5959b;
                ah.a.f(117999931490304L, xa.k.f36809a);
                ContentResolver contentResolver = ((BaseTopLevelActivity) i2Var.f30361a).getContentResolver();
                Uri data = ((Intent) obj).getData();
                if (data == null) {
                    data = Uri.EMPTY;
                }
                InputStream inputStreamOpenInputStream = contentResolver.openInputStream(data);
                if (inputStreamOpenInputStream != null) {
                    try {
                        i2Var.c(inputStreamOpenInputStream);
                        r rVar = r.f5602a;
                        inputStreamOpenInputStream.close();
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            jd.a.c(inputStreamOpenInputStream, th2);
                            throw th3;
                        }
                    }
                }
                i2Var.d(null);
                return r.f5602a;
            case 5:
                k4 k4Var = (k4) this.f5959b;
                String strE2 = h0.E((String) obj);
                if (strE2 != null) {
                    e2.f761a.getClass();
                    jh.j jVar = e2.f768h.f741b;
                    jh.j jVar2 = new jh.j(jVar, ng.j.f29082g);
                    String strH0 = xc.n.h0(xc.n.d0(strE2, "://"), '/');
                    SimpleDateFormat simpleDateFormat = new SimpleDateFormat("MMM dd, HH:mm", Locale.getDefault());
                    cc.n nVar2 = g0.f588c;
                    jVar2.k(strH0 + " " + simpleDateFormat.format(Long.valueOf(System.currentTimeMillis() + g0.f586a)));
                    jVar2.j = strE2;
                    jVar.f25968d.add(jVar2);
                    d4.V(k4Var.f30410a, null, jVar2, 5);
                }
                return r.f5602a;
            case 6:
                og.i0 i0Var = ((q1) this.f5959b).f33159e.f29189a.f33405s;
                (i0Var != null ? i0Var : null).w(true);
                return r.f5602a;
            case 7:
                r2 r2Var = (r2) this.f5959b;
                List list = (List) obj;
                r2Var.f33225l = true;
                r2.c cVar3 = r2Var.f33222h;
                ShowDescriptionView showDescriptionView = cVar3.f33238h;
                if (showDescriptionView != null) {
                    int i10 = ShowDescriptionView.U;
                    showDescriptionView.c(false);
                }
                ArrayList arrayList = new ArrayList(list);
                if (g3.f26719n3.l(true) && arrayList.size() > 1) {
                    dc.p.S(arrayList, new r2.e());
                }
                mh.p<Object> pVar = cVar3.f33251w;
                if (pVar == null) {
                    return null;
                }
                pVar.i(arrayList);
                return r.f5602a;
            case 8:
                v vVar = (v) this.f5959b;
                Map map = (Map) obj;
                vVar.f35734b = map.containsKey(fh.g.c.CATCHUP) || map.containsKey(fh.g.c.CATCHUP_DAYS) || map.containsKey(fh.g.c.CATCHUP_TIME);
                fh.g.c cVar4 = fh.g.c.CATCHUP_DAYS;
                if (map.containsKey(cVar4)) {
                    vVar.f35735c = s.t(0, (String) map.get(cVar4)) * 24;
                }
                fh.g.c cVar5 = fh.g.c.CATCHUP_TIME;
                if (map.containsKey(cVar5)) {
                    vVar.f35735c = (s.t(0, (String) map.get(cVar5)) / 60) / 60;
                }
                vVar.f35736d = (String) map.get(fh.g.c.URL_EPG);
                vVar.f35737e = (String) map.get(fh.g.c.URL_LOGO);
                fh.g.c cVar6 = fh.g.c.URL_TVG;
                String str3 = (String) map.get(cVar6);
                vVar.f35738f = (str3 == null || !xc.l.q(str3, ".zip", false)) ? (String) map.get(cVar6) : null;
                return r.f5602a;
            case 9:
                String str4 = (String) this.f5959b;
                ah.a.f(12794707574784L, xa.k.f36809a);
                y0.e(str4);
                ((d1.a) obj).getClass();
                return r.f5602a;
            case 10:
                return ((pc.a) this.f5959b).invoke();
            default:
                ((ah.b0) this.f5959b).invoke(Boolean.valueOf(Boolean.parseBoolean((String) obj)));
                return r.f5602a;
        }
    }
}
