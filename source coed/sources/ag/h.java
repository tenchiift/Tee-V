package ag;

import ah.e2;
import ah.i0;
import android.app.Activity;
import android.os.Handler;
import android.util.JsonReader;
import android.util.JsonToken;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import kg.f3;
import oh.p1;
import org.json.JSONArray;
import org.json.JSONObject;
import sh.q1;
import sh.r2;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.StudioActivity;
import studio.scillarium.ottnavigator.ui.LauncherButtons;
import studio.scillarium.ottnavigator.ui.views.StudioVideoView;
import vh.r0;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class h implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f591a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f592b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f593c;

    public /* synthetic */ h(int i10, Object obj, Object obj2) {
        this.f591a = i10;
        this.f592b = obj;
        this.f593c = obj2;
    }

    @Override // pc.a
    public final Object invoke() throws IOException {
        List listX0;
        int i10 = this.f591a;
        int i11 = 0;
        Object obj = this.f593c;
        Object obj2 = this.f592b;
        switch (i10) {
            case 0:
                JsonReader jsonReader = (JsonReader) obj2;
                JSONArray jSONArray = (JSONArray) obj;
                JsonToken jsonTokenPeek = jsonReader.peek();
                if ((jsonTokenPeek != null ? k.a.f606a[jsonTokenPeek.ordinal()] : -1) != 4) {
                    return jSONArray.put(jsonReader.nextString());
                }
                JSONObject jSONObject = new JSONObject();
                cc.n nVar = k.f605a;
                k.d(jsonReader, new j(i11, jsonReader, jSONObject));
                return jSONArray.put(jSONObject);
            case 1:
                sh.x xVar = (sh.x) obj2;
                studio.scillarium.ottnavigator.c cVar = (studio.scillarium.ottnavigator.c) obj;
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                e2.f761a.getClass();
                i0 i0Var = e2.f765e;
                if (i0Var.f829g) {
                    List listL = i0.l(i0Var, null, false, 59);
                    ArrayList arrayList = new ArrayList();
                    for (Object obj3 : listL) {
                        ng.e eVar = (ng.e) obj3;
                        if (!kotlin.jvm.internal.l.a(eVar.a("type"), "radio")) {
                            ng.c cVar2 = eVar.f29048f;
                            if ((cVar2 != null ? cVar2.f29017a : null) == og.i.Radio) {
                            }
                        }
                        arrayList.add(obj3);
                    }
                    listX0 = dc.s.x0(vh.c0.f(arrayList, null));
                } else {
                    listX0 = dc.u.f21755a;
                }
                cc.n nVar2 = g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                studio.scillarium.ottnavigator.c.i iVar = new studio.scillarium.ottnavigator.c.i(xVar, listX0, cVar);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(iVar);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(iVar, jLongValue);
                }
                return cc.r.f5602a;
            case 2:
                int i12 = StudioActivity.u;
                ((StudioActivity) obj2).s((StudioVideoView) obj, false);
                return cc.r.f5602a;
            case 3:
                nh.a0.a((nh.a0.a) obj2, (nh.y) obj);
                return cc.r.f5602a;
            case 4:
                LauncherButtons.a aVar = LauncherButtons.f33641f;
                String str = ((ng.c) obj2).f29019c;
                List listAsList = Arrays.asList(f3.f26610f, f3.f26612g, f3.f26614h);
                aVar.getClass();
                LauncherButtons.a.c((Activity) obj, str, listAsList);
                return cc.r.f5602a;
            case 5:
                ((p1) obj2).W((jh.j) obj, false);
                return cc.r.f5602a;
            case 6:
                ((q1) obj2).D((pc.a) obj);
                return cc.r.f5602a;
            case 7:
                new r2((Activity) obj2, null, (pc.a) obj, null, 94);
                return cc.r.f5602a;
            default:
                String str2 = (String) obj2;
                r0 r0Var = (r0) obj;
                og.a0.a aVar2 = r0Var.f35982b;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.auto_detected);
                String[] strArr = xa.k.f36809a;
                ah.a.f(10849087389696L, strArr);
                boolean zA = kotlin.jvm.internal.l.a(str2, string);
                if (zA) {
                    aVar2.f29897m.i(ah.a.f(10913511899136L, strArr), null);
                } else {
                    aVar2.f29897m.i(ah.a.f(10930691768320L, strArr), str2);
                }
                r0.d(null);
                r0Var.e();
                if (!zA) {
                    e2.f761a.getClass();
                    List listL2 = i0.l(e2.f765e, null, false, 51);
                    ArrayList arrayList2 = new ArrayList();
                    for (Object obj4 : listL2) {
                        if (((ng.e) obj4).f29054m == aVar2.f29886a) {
                            arrayList2.add(obj4);
                        }
                    }
                    int size = arrayList2.size();
                    while (i11 < size) {
                        Object obj5 = arrayList2.get(i11);
                        i11++;
                        ((ng.e) obj5).f29052k = true;
                    }
                }
                return cc.r.f5602a;
        }
    }
}
