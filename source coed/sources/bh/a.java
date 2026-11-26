package bh;

import ag.g0;
import android.content.SharedPreferences;
import cc.n;
import cc.r;
import cg.z;
import java.io.File;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.Map;
import kg.g3;

/* JADX INFO: loaded from: classes4.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final LinkedHashMap f4696a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList f4697b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final LinkedHashMap f4698c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList f4699d;

    public a() {
        g3.f26686i.getClass();
        this.f4696a = new LinkedHashMap(g3.a.f().getAll());
        this.f4697b = new ArrayList();
        this.f4698c = new LinkedHashMap();
        this.f4699d = new ArrayList();
    }

    public final void a() {
        String string;
        b();
        LinkedHashMap linkedHashMap = this.f4698c;
        boolean zIsEmpty = linkedHashMap.isEmpty();
        LinkedHashMap linkedHashMap2 = this.f4696a;
        ArrayList arrayList = this.f4697b;
        if (!zIsEmpty) {
            for (Map.Entry entry : linkedHashMap.entrySet()) {
                String str = (String) entry.getKey();
                z zVar = (z) entry.getValue();
                Object obj = linkedHashMap2.get(str);
                if (obj != null && (string = obj.toString()) != null) {
                    arrayList.add(str);
                    if (string.equals(zVar.b())) {
                        string = null;
                    }
                    if (string != null) {
                        n nVar = g0.f588c;
                        zVar.e(string);
                    }
                }
            }
        }
        int i10 = 0;
        if (!arrayList.isEmpty() && !arrayList.isEmpty()) {
            int size = arrayList.size();
            int i11 = 0;
            while (i11 < size) {
                Object obj2 = arrayList.get(i11);
                i11++;
                if (linkedHashMap2.containsKey((String) obj2)) {
                    n nVar2 = g0.f588c;
                    g3.f26686i.getClass();
                    SharedPreferences.Editor editorE = g3.a.e();
                    int size2 = arrayList.size();
                    int i12 = 0;
                    while (i12 < size2) {
                        Object obj3 = arrayList.get(i12);
                        i12++;
                        editorE.remove((String) obj3);
                    }
                    r rVar = r.f5602a;
                    editorE.commit();
                    g3.a.d();
                    break;
                }
            }
        }
        ArrayList arrayList2 = this.f4699d;
        int size3 = arrayList2.size();
        while (i10 < size3) {
            Object obj4 = arrayList2.get(i10);
            i10++;
            File file = (File) obj4;
            if (file.exists()) {
                n nVar3 = g0.f588c;
                file.delete();
            }
        }
    }

    public abstract void b();
}
