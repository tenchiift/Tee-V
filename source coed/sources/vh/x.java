package vh;

import ah.l4;
import android.app.Activity;
import android.content.ContentUris;
import android.database.Cursor;
import android.net.Uri;
import android.os.Handler;
import android.provider.MediaStore;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class x {
    public static cc.r a(kg.k kVar, sh.x xVar) {
        try {
            ArrayList arrayList = new ArrayList();
            Cursor cursorQuery = kVar.f26826a.getContentResolver().query(MediaStore.Downloads.EXTERNAL_CONTENT_URI, new String[]{com.huawei.openalliance.ad.ppskit.db.bean.a.ID, "_display_name", "_size"}, null, null, "_display_name ASC");
            if (cursorQuery != null) {
                Cursor cursor = cursorQuery;
                try {
                    Cursor cursor2 = cursor;
                    int columnIndexOrThrow = cursor2.getColumnIndexOrThrow(com.huawei.openalliance.ad.ppskit.db.bean.a.ID);
                    int columnIndexOrThrow2 = cursor2.getColumnIndexOrThrow("_display_name");
                    int columnIndexOrThrow3 = cursor2.getColumnIndexOrThrow("_size");
                    while (cursor2.moveToNext()) {
                        long j = cursor2.getLong(columnIndexOrThrow);
                        String string = cursor2.getString(columnIndexOrThrow2);
                        long j10 = cursor2.getLong(columnIndexOrThrow3);
                        String strE0 = xc.n.e0('.', string, "");
                        if (vg.z.f35771c.contains("." + strE0)) {
                            arrayList.add(new cc.o(string, ContentUris.withAppendedId(MediaStore.Downloads.EXTERNAL_CONTENT_URI, j), Long.valueOf(j10)));
                        }
                    }
                    cc.r rVar = cc.r.f5602a;
                    cursor.close();
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        jd.a.c(cursor, th2);
                        throw th3;
                    }
                }
            }
            xVar.b();
            cc.n nVar = ag.g0.f588c;
            Activity activity = kVar.f26826a;
            Integer num = -1;
            long jLongValue = num.longValue();
            w wVar = new w(activity != null ? new WeakReference(activity) : null, arrayList, kVar);
            if (jLongValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(wVar);
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(wVar, jLongValue);
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
            xVar.b();
            boolean z10 = m1.f35931a;
            Activity activity2 = kVar.f26826a;
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            a3.c.e(R.string.error_occurred, activity2, null);
        }
        return cc.r.f5602a;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final void b(kg.k kVar, ArrayList arrayList) {
        final kg.k kVar2 = kVar;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_what_should_be_imported), new kg.x(kVar2, 1), 4);
        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_unsorted) + " (" + arrayList.size() + ")", null, null, false, false, null, null, null, null, null, null, false, null, null, false, new l4(8, kVar2, arrayList), 65534);
        sh.h hVar2 = hVar;
        for (cc.o oVar : dc.s.r0(arrayList, new ah.k0(3))) {
            final String str = (String) oVar.f5598a;
            final Uri uri = (Uri) oVar.f5599b;
            final long jLongValue = ((Number) oVar.f5600c).longValue();
            pc.a aVar = new pc.a() { // from class: vh.u
                @Override // pc.a
                public final Object invoke() {
                    List listSingletonList = Collections.singletonList(new cc.o(str, uri, Long.valueOf(jLongValue)));
                    kg.k kVar3 = kVar2;
                    ag.g0.d(new oh.r(listSingletonList, new sh.x(kVar3.f26826a), kVar3, 4));
                    return cc.r.f5602a;
                }
            };
            sh.h hVar3 = hVar2;
            sh.h.d(hVar3, str, (jLongValue / ((long) 1024)) + "KB", null, false, false, null, null, null, null, null, null, false, null, null, false, aVar, 65532);
            kVar2 = kVar;
            hVar2 = hVar3;
        }
        hVar2.g(kVar2.f26826a);
    }
}
