package og;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.net.Uri;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class d implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ArrayList f29909a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ HashSet f29910b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ studio.scillarium.ottnavigator.b f29911c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f29912d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ long f29913e;

    public d(ArrayList arrayList, HashSet hashSet, studio.scillarium.ottnavigator.b bVar, List list, long j) {
        this.f29909a = arrayList;
        this.f29910b = hashSet;
        this.f29911c = bVar;
        this.f29912d = list;
        this.f29913e = j;
    }

    /* JADX WARN: Type inference failed for: r0v2, types: [java.lang.Object, java.util.List] */
    @Override // java.lang.Runnable
    public final void run() {
        long j;
        studio.scillarium.ottnavigator.b bVar;
        HashSet hashSet;
        try {
            ArrayList arrayList = this.f29909a;
            int size = arrayList.size();
            int i10 = 0;
            while (true) {
                j = this.f29913e;
                bVar = this.f29911c;
                hashSet = this.f29910b;
                if (i10 >= size) {
                    break;
                }
                Object obj = arrayList.get(i10);
                i10++;
                jh.j jVar = (jh.j) obj;
                if (!hashSet.contains(jVar.f25967c.e())) {
                    hashSet.add(jVar.f25967c.e());
                    ContentValues contentValues = e.a(bVar, jVar).f21297a;
                    contentValues.put("channel_id", Long.valueOf(j));
                    ContentResolver contentResolver = bVar.getContentResolver();
                    Uri uri = d2.e.b.f21300a;
                    d2.d dVar = new d2.d();
                    dVar.f21296a = contentValues;
                    contentResolver.insert(uri, dVar.a());
                }
            }
            for (jh.j jVar2 : this.f29912d) {
                if (!hashSet.contains(jVar2.f25967c.e())) {
                    hashSet.add(jVar2.f25967c.e());
                    ContentValues contentValues2 = e.a(bVar, jVar2).f21297a;
                    contentValues2.put("channel_id", Long.valueOf(j));
                    ContentResolver contentResolver2 = bVar.getContentResolver();
                    Uri uri2 = d2.e.b.f21300a;
                    d2.d dVar2 = new d2.d();
                    dVar2.f21296a = contentValues2;
                    contentResolver2.insert(uri2, dVar2.a());
                }
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
