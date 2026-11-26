package oh;

import android.app.Activity;
import android.util.JsonReader;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class p implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30479a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30480b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f30481c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Serializable f30482d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f30483e;

    public /* synthetic */ p(Object obj, Object obj2, Serializable serializable, Object obj3, int i10) {
        this.f30479a = i10;
        this.f30480b = obj;
        this.f30481c = obj2;
        this.f30482d = serializable;
        this.f30483e = obj3;
    }

    @Override // pc.l
    public final Object invoke(Object obj) throws Throwable {
        int i10 = this.f30479a;
        String[] strArr = xa.k.f36809a;
        Object obj2 = this.f30483e;
        Serializable serializable = this.f30482d;
        Object obj3 = this.f30481c;
        Object obj4 = this.f30480b;
        switch (i10) {
            case 0:
                cc.n nVar = (cc.n) serializable;
                pc.a aVar = (pc.a) obj2;
                String str = (String) obj;
                ah.a.f(127289945751552L, strArr);
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_tags);
                ah.a.f(127345780326400L, strArr);
                lh.t tVar = new lh.t((Activity) obj4, (List) nVar.getValue(), (lh.f) obj3, new kg.z1(27));
                List list = (List) nVar.getValue();
                ArrayList arrayList = new ArrayList();
                for (Object obj5 : list) {
                    if (((ng.e) obj5).q().b().contains(str)) {
                        arrayList.add(obj5);
                    }
                }
                tVar.b(arrayList, new q(aVar, str, 0));
                break;
            default:
                JsonReader jsonReader = (JsonReader) obj3;
                kotlin.jvm.internal.w wVar = (kotlin.jvm.internal.w) serializable;
                hh.n nVar2 = (hh.n) obj2;
                String str2 = (String) obj;
                ah.a.f(46780783788032L, strArr);
                ng.e eVar = (ng.e) ((LinkedHashMap) obj4).get(str2);
                if (eVar != null) {
                    ArrayList arrayList2 = new ArrayList();
                    cc.n nVar3 = ag.k.f605a;
                    ag.k.g(jsonReader, new wg.c(jsonReader, eVar, str2, arrayList2, 0));
                    if (!arrayList2.isEmpty()) {
                        wVar.f27027a = true;
                        nVar2.a(arrayList2, eVar);
                    }
                }
                break;
        }
        return cc.r.f5602a;
    }
}
