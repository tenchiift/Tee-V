package kg;

import android.app.Activity;
import java.io.File;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class r implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26894a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ k f26895b;

    public /* synthetic */ r(k kVar, int i10) {
        this.f26894a = i10;
        this.f26895b = kVar;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f26894a;
        int i11 = 0;
        k kVar = this.f26895b;
        switch (i10) {
            case 0:
                pc.a<cc.r> aVar = kVar.j;
                if (aVar != null) {
                    aVar.invoke();
                }
                break;
            case 1:
                g3.f26686i.getClass();
                g3[] g3VarArr = (g3[]) g3.j.getValue();
                ArrayList arrayList = new ArrayList();
                for (g3 g3Var : g3VarArr) {
                    if (g3Var != g3.f26699k1 && g3Var.x() != null) {
                        arrayList.add(g3Var);
                    }
                }
                if (!arrayList.isEmpty()) {
                    int iC = dc.a0.c(dc.m.O(arrayList));
                    if (iC < 16) {
                        iC = 16;
                    }
                    LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
                    int size = arrayList.size();
                    int i12 = 0;
                    while (i12 < size) {
                        Object obj = arrayList.get(i12);
                        i12++;
                        linkedHashMap.put(obj, null);
                    }
                    g3.a.a(linkedHashMap, false);
                }
                ag.z<String, cg.z> zVar = cg.z.f5923m;
                List listA = cg.z.a.a(null);
                ArrayList arrayList2 = new ArrayList();
                for (Object obj2 : listA) {
                    cg.z zVar2 = (cg.z) obj2;
                    if (!zVar2.f5929d && !kotlin.jvm.internal.l.a(zVar2.c(), zVar2.b())) {
                        arrayList2.add(obj2);
                    }
                }
                if (!arrayList2.isEmpty()) {
                    int size2 = arrayList2.size();
                    int i13 = 0;
                    while (i13 < size2) {
                        Object obj3 = arrayList2.get(i13);
                        i13++;
                        ((cg.z) obj3).e(null);
                    }
                }
                arrayList.isEmpty();
                for (cg.l lVar : cg.l.f5888z) {
                    lVar.getClass();
                    cg.k.h(lVar, null);
                }
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                File[] fileArrListFiles = studio.scillarium.ottnavigator.b.a.a().getCacheDir().listFiles();
                if (fileArrListFiles != null) {
                    int length = fileArrListFiles.length;
                    while (i11 < length) {
                        nc.d.w(fileArrListFiles[i11]);
                        i11++;
                    }
                }
                Activity activity = kVar.f26826a;
                activity.finishAndRemoveTask();
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                studio.scillarium.ottnavigator.b.a.a().c(activity, true);
                break;
            default:
                ah.e2.f(ah.e2.f761a, new n(kVar.f26826a, i11));
                break;
        }
        return cc.r.f5602a;
    }
}
