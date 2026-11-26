package ah;

import android.app.Activity;
import android.net.Uri;
import android.util.JsonReader;
import android.view.View;
import android.widget.EditText;
import com.huawei.openalliance.ad.ppskit.constant.et;
import java.io.EOFException;
import java.io.IOException;
import java.io.Reader;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import studio.scillarium.ottnavigator.StudioActivity;
import studio.scillarium.ottnavigator.ui.views.StudioVideoView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class q implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f970a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f971b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f972c;

    public /* synthetic */ q(int i10, Object obj, Object obj2) {
        this.f970a = i10;
        this.f971b = obj;
        this.f972c = obj2;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:130:0x02c0  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r7v0, types: [java.lang.String, pc.a] */
    /* JADX WARN: Type inference failed for: r7v1 */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        ng.e eVarH;
        Object obj2;
        int i10 = this.f970a;
        String[] strArr = xa.k.f36809a;
        int i11 = 4;
        int i12 = 6;
        int i13 = 8;
        oh.s2.a aVar = 0;
        Object obj3 = this.f972c;
        Object obj4 = this.f971b;
        switch (i10) {
            case 0:
                r rVar = (r) obj4;
                JsonReader jsonReader = (JsonReader) obj3;
                switch ((String) obj) {
                    case "restricted":
                        cc.n nVar = ag.k.f605a;
                        rVar.f994h = Boolean.valueOf(ag.k.h(jsonReader));
                        break;
                    case "folder":
                        rVar.f993g = jsonReader.nextString();
                        break;
                    case "id":
                        rVar.f987a = jsonReader.nextString();
                        break;
                    case "cnt":
                        rVar.f990d = Integer.valueOf(jsonReader.nextInt());
                        break;
                    case "hide":
                        cc.n nVar2 = ag.k.f605a;
                        rVar.f989c = Boolean.valueOf(ag.k.h(jsonReader));
                        break;
                    case "sort":
                        rVar.f992f = Integer.valueOf(jsonReader.nextInt());
                        break;
                    case "type":
                        rVar.f988b = jsonReader.nextString();
                        break;
                    case "order":
                        rVar.f991e = Integer.valueOf(jsonReader.nextInt());
                        break;
                    default:
                        cc.n nVar3 = ag.g0.f588c;
                        jsonReader.skipValue();
                        break;
                }
                return cc.r.f5602a;
            case 1:
                StudioActivity studioActivity = (StudioActivity) obj4;
                StudioVideoView studioVideoView = (StudioVideoView) obj3;
                int i14 = StudioActivity.u;
                a.f(5179730558976L, strArr);
                boolean z10 = obj instanceof ng.e;
                if (!z10) {
                    if (obj instanceof ng.h) {
                        e2.f761a.getClass();
                        eVarH = i0.h(e2.f765e, ((ng.h) obj).f29064a);
                    }
                    return Boolean.TRUE;
                }
                eVarH = (ng.e) obj;
                CopyOnWriteArrayList<StudioVideoView> copyOnWriteArrayList = studioActivity.f33431m;
                ArrayList arrayList = new ArrayList();
                Iterator<StudioVideoView> it = copyOnWriteArrayList.iterator();
                while (it.hasNext()) {
                    ng.e channel = it.next().getChannel();
                    if (channel != null) {
                        arrayList.add(channel);
                    }
                }
                ng.e eVarA = fh.i.a(studioActivity, eVarH, arrayList);
                if (eVarA != null) {
                    if (z10) {
                        if (studioVideoView == null) {
                            StudioActivity.p(studioActivity, eVarA, null, 6);
                        } else {
                            StudioActivity.A(studioActivity, studioVideoView, eVarA, null, 12);
                        }
                    } else if (obj instanceof ng.h) {
                        if (studioVideoView == null) {
                            StudioActivity.p(studioActivity, eVarA, ((ng.h) obj).A(), 4);
                        } else {
                            StudioActivity.A(studioActivity, studioVideoView, eVarA, ((ng.h) obj).A(), 8);
                        }
                    }
                }
                return Boolean.TRUE;
            case 2:
                pc.a aVar2 = (pc.a) obj3;
                e2.f761a.getClass();
                e2.f765e.n(xc.n.l0((String) obj).toString(), (ng.e) obj4);
                if (aVar2 != null) {
                    aVar2.invoke();
                }
                return cc.r.f5602a;
            case 3:
                String str = (String) obj4;
                oh.s2 s2Var = (oh.s2) obj3;
                a.f(121646358724608L, strArr);
                a.f(11901354377216L, strArr);
                Uri uri = Uri.parse(xc.n.y(str, a.f(11918534246400L, strArr), false) ? str : androidx.appcompat.widget.y.e(et.f14871a, str));
                oh.s2.a aVar3 = s2Var.V;
                if (aVar3 == null) {
                    a.f(121659243626496L, strArr);
                    aVar3 = null;
                }
                aVar3.f30605b.setText(xc.n.i0(str, a.f(121667833561088L, strArr)));
                oh.s2.a aVar4 = s2Var.V;
                if (aVar4 == null) {
                    a.f(121702193299456L, strArr);
                    aVar4 = null;
                }
                aVar4.f30607d.setText(uri.getQueryParameter(a.f(121710783234048L, strArr)));
                oh.s2.a aVar5 = s2Var.V;
                if (aVar5 == null) {
                    a.f(121749437939712L, strArr);
                } else {
                    aVar = aVar5;
                }
                aVar.f30609f.setText(uri.getQueryParameter(a.f(121758027874304L, strArr)));
                return cc.r.f5602a;
            case 4:
                sh.a3 a3Var = (sh.a3) obj4;
                Activity activity = (Activity) obj3;
                List<String> list = (List) obj;
                if (!list.isEmpty()) {
                    if (list.size() == 1) {
                        EditText editText = a3Var.f32693l;
                        if (editText == null) {
                            editText = null;
                        }
                        editText.setText((CharSequence) dc.s.b0(list));
                        View view = a3Var.f32694m;
                        (view != null ? view : null).requestFocus();
                    } else {
                        sh.h hVar = new sh.h((String) aVar, (pc.a) aVar, i12);
                        for (String str2 : list) {
                            sh.h.d(hVar, str2, null, null, false, false, null, null, null, null, null, null, false, null, null, false, new kg.k1(i11, a3Var, str2), 65534);
                        }
                        hVar.g(activity);
                    }
                }
                return cc.r.f5602a;
            case 5:
                LinkedHashMap linkedHashMap = (LinkedHashMap) obj4;
                hh.n nVar4 = (hh.n) obj3;
                cc.n nVar5 = ag.k.f605a;
                JsonReader jsonReaderE = ag.k.e((Reader) obj);
                try {
                    ag.k.g(jsonReaderE, new ag.i(jsonReaderE, linkedHashMap, nVar4, i13));
                    cc.r rVar2 = cc.r.f5602a;
                    jsonReaderE.close();
                    return cc.r.f5602a;
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        jd.a.c(jsonReaderE, th2);
                        throw th3;
                    }
                }
            default:
                ArrayList arrayList2 = (ArrayList) obj4;
                vg.a1 a1Var = (vg.a1) obj3;
                cc.n nVar6 = ag.k.f605a;
                JsonReader jsonReaderE2 = ag.k.e((Reader) obj);
                try {
                    try {
                        jsonReaderE2.peek();
                        ArrayList arrayList3 = new ArrayList();
                        jsonReaderE2.beginArray();
                        while (jsonReaderE2.hasNext()) {
                            vg.a1.d dVar = new vg.a1.d();
                            cc.n nVar7 = ag.k.f605a;
                            ag.k.d(jsonReaderE2, new g(dVar, jsonReaderE2, a1Var));
                            arrayList3.add(dVar);
                        }
                        jsonReaderE2.endArray();
                        obj2 = arrayList3;
                    } catch (Throwable th4) {
                        try {
                            throw th4;
                        } catch (Throwable th5) {
                            jd.a.c(jsonReaderE2, th4);
                            throw th5;
                        }
                    }
                } catch (EOFException unused) {
                    cc.n nVar8 = ag.g0.f588c;
                    obj2 = dc.u.f21755a;
                }
                arrayList2.addAll((Collection) obj2);
                cc.r rVar3 = cc.r.f5602a;
                jsonReaderE2.close();
                return cc.r.f5602a;
        }
    }
}
