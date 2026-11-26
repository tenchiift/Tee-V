package j6;

import android.os.SystemClock;
import android.util.Pair;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;
import q9.w;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashMap f25554a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashMap f25555b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap f25556c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Random f25557d;

    public a() {
        Random random = new Random();
        this.f25556c = new HashMap();
        this.f25557d = random;
        this.f25554a = new HashMap();
        this.f25555b = new HashMap();
    }

    public static void b(long j, HashMap map) {
        ArrayList arrayList = new ArrayList();
        for (Map.Entry entry : map.entrySet()) {
            if (((Long) entry.getValue()).longValue() <= j) {
                arrayList.add(entry.getKey());
            }
        }
        for (int i10 = 0; i10 < arrayList.size(); i10++) {
            map.remove(arrayList.get(i10));
        }
    }

    public final ArrayList a(List list) {
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        HashMap map = this.f25554a;
        b(jElapsedRealtime, map);
        HashMap map2 = this.f25555b;
        b(jElapsedRealtime, map2);
        ArrayList arrayList = new ArrayList();
        for (int i10 = 0; i10 < list.size(); i10++) {
            k6.b bVar = (k6.b) list.get(i10);
            if (!map.containsKey(bVar.f26242b) && !map2.containsKey(Integer.valueOf(bVar.f26243c))) {
                arrayList.add(bVar);
            }
        }
        return arrayList;
    }

    public final k6.b c(List<k6.b> list) {
        k6.b bVar;
        ArrayList arrayListA = a(list);
        if (arrayListA.size() < 2) {
            return (k6.b) w.a(arrayListA, null);
        }
        Collections.sort(arrayListA, new b7.a(1));
        ArrayList arrayList = new ArrayList();
        int i10 = ((k6.b) arrayListA.get(0)).f26243c;
        for (int i11 = 0; i11 < arrayListA.size(); i11++) {
            k6.b bVar2 = (k6.b) arrayListA.get(i11);
            if (i10 != bVar2.f26243c) {
                if (arrayList.size() != 1) {
                    break;
                }
                return (k6.b) arrayListA.get(0);
            }
            arrayList.add(new Pair(bVar2.f26242b, Integer.valueOf(bVar2.f26244d)));
        }
        HashMap map = this.f25556c;
        k6.b bVar3 = (k6.b) map.get(arrayList);
        if (bVar3 != null) {
            return bVar3;
        }
        List listSubList = arrayListA.subList(0, arrayList.size());
        int i12 = 0;
        for (int i13 = 0; i13 < listSubList.size(); i13++) {
            i12 += ((k6.b) listSubList.get(i13)).f26244d;
        }
        int iNextInt = this.f25557d.nextInt(i12);
        int i14 = 0;
        for (int i15 = 0; i15 < listSubList.size(); i15++) {
            bVar = (k6.b) listSubList.get(i15);
            i14 += bVar.f26244d;
            if (iNextInt < i14) {
                map.put(arrayList, bVar);
                return bVar;
            }
        }
        bVar = (k6.b) w.b(listSubList);
        map.put(arrayList, bVar);
        return bVar;
    }
}
