package og;

import ah.e2;
import ah.k5;
import ah.p2;
import android.content.ContentProviderOperation;
import android.content.ContentResolver;
import android.content.ContentUris;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.OperationApplicationException;
import android.database.Cursor;
import android.database.sqlite.SQLiteException;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.media.tv.TvContract;
import android.net.Uri;
import android.os.Build;
import android.os.RemoteException;
import android.util.Log;
import com.huawei.openalliance.ad.ppskit.am;
import java.io.IOException;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.concurrent.atomic.AtomicIntegerFieldUpdater;
import kg.f2;
import kg.g2;
import kg.g3;
import kg.v0;
import studio.scillarium.ottnavigator.MainActivity;
import vh.f1;

/* JADX INFO: loaded from: classes4.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final id.i f29923a = new id.i(1);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final ag.z<String, Long> f29924b = new ag.z<>(3);

    public static final d2.d.a a(Context context, jh.j jVar) {
        Intent intent = new Intent(context.getApplicationContext(), (Class<?>) MainActivity.class);
        intent.addFlags(268468224);
        intent.putExtra("_auto_open_vod_id", jVar.f25967c.e());
        d2.d.a aVar = new d2.d.a();
        aVar.f21297a.put("type", (Integer) 0);
        aVar.f21297a.put(com.huawei.openalliance.ad.constant.w.ck, jVar.f25967c.e());
        String str = jVar.f25967c.f22882p;
        Uri uri = str != null ? Uri.parse(str) : (Uri) f1.f35849d.getValue();
        aVar.f21297a.put("poster_art_uri", uri == null ? null : uri.toString());
        Uri uri2 = Uri.parse(intent.toUri(1));
        aVar.f21297a.put("intent_uri", uri2 != null ? uri2.toString() : null);
        aVar.f21297a.put("poster_art_aspect_ratio", (Integer) 5);
        aVar.f21297a.put("internal_provider_id", String.valueOf(jVar.f25969e));
        return aVar;
    }

    public static void b(studio.scillarium.ottnavigator.b bVar, Uri uri) throws RemoteException, OperationApplicationException {
        ArrayList arrayList = new ArrayList();
        Cursor cursorQuery = bVar.getContentResolver().query(uri, null, null, null, null);
        try {
            Cursor cursor = cursorQuery;
            if (cursor != null && cursor.moveToFirst()) {
                int columnIndex = cursor.getColumnIndex("_ID");
                do {
                    arrayList.add(Long.valueOf(cursor.getLong(columnIndex)));
                } while (cursor.moveToNext());
            }
            cc.r rVar = cc.r.f5602a;
            jd.a.c(cursorQuery, null);
            if (arrayList.isEmpty()) {
                return;
            }
            ArrayList<ContentProviderOperation> arrayList2 = new ArrayList<>(arrayList.size());
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                arrayList2.add(ContentProviderOperation.newDelete(ContentUris.withAppendedId(d2.e.b.f21300a, ((Number) obj).longValue())).build());
            }
            bVar.getContentResolver().applyBatch("android.media.tv", arrayList2);
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(cursorQuery, th2);
                throw th3;
            }
        }
    }

    public static void c(String str, String str2) throws IOException {
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        studio.scillarium.ottnavigator.b bVarA = studio.scillarium.ottnavigator.b.a.a();
        Uri uri = Uri.parse(new Intent(bVarA, (Class<?>) MainActivity.class).toUri(1));
        ag.z<String, Long> zVar = f29924b;
        Long lD = zVar.d(str2);
        if (lD == null) {
            Cursor cursorQuery = bVarA.getContentResolver().query(d2.e.a.f21299a, new String[]{com.huawei.openalliance.ad.ppskit.db.bean.a.ID, "display_name"}, null, null, null);
            if (cursorQuery != null) {
                Cursor cursor = cursorQuery;
                try {
                    Cursor cursor2 = cursor;
                    if (cursor2.moveToFirst()) {
                        while (true) {
                            d2.c cVarA = d2.c.a(cursor2);
                            if (!kotlin.jvm.internal.l.a(cVarA.f21298a.getAsString("display_name"), str2)) {
                                cVarA = null;
                            }
                            if (cVarA != null) {
                                ContentValues contentValues = cVarA.f21298a;
                                Long asLong = contentValues.getAsLong(com.huawei.openalliance.ad.ppskit.db.bean.a.ID);
                                zVar.i(str2, Long.valueOf(asLong == null ? -1L : asLong.longValue()));
                                Long asLong2 = contentValues.getAsLong(com.huawei.openalliance.ad.ppskit.db.bean.a.ID);
                                lD = Long.valueOf(asLong2 == null ? -1L : asLong2.longValue());
                                cursor.close();
                            } else if (!cursor2.moveToNext()) {
                            }
                        }
                    }
                    cc.r rVar = cc.r.f5602a;
                    cursor.close();
                    lD = null;
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        jd.a.c(cursor, th2);
                        throw th3;
                    }
                }
            } else {
                lD = null;
            }
        }
        if (lD == null) {
            Bitmap bitmapDecodeResource = BitmapFactory.decodeResource(bVarA.getResources(), bVarA.getApplicationInfo().icon);
            if (bitmapDecodeResource == null) {
                return;
            }
            ContentValues contentValues2 = new ContentValues();
            contentValues2.put("type", "TYPE_PREVIEW");
            contentValues2.put("display_name", str2);
            contentValues2.put("app_link_intent_uri", uri != null ? uri.toString() : null);
            try {
                ContentResolver contentResolver = bVarA.getContentResolver();
                Uri uri2 = d2.e.a.f21299a;
                d2.c cVar = new d2.c();
                cVar.f21298a = contentValues2;
                Uri uriInsert = contentResolver.insert(uri2, cVar.b());
                if (uriInsert == null) {
                    return;
                }
                long id2 = ContentUris.parseId(uriInsert);
                Long lValueOf = Long.valueOf(id2);
                if (id2 == -1) {
                    return;
                }
                zVar.i(str2, lValueOf);
                try {
                    OutputStream outputStreamOpenOutputStream = bVarA.getContentResolver().openOutputStream(TvContract.buildChannelLogoUri(id2));
                    try {
                        bitmapDecodeResource.compress(Bitmap.CompressFormat.PNG, 100, outputStreamOpenOutputStream);
                        outputStreamOpenOutputStream.flush();
                        outputStreamOpenOutputStream.close();
                    } catch (Throwable th4) {
                        if (outputStreamOpenOutputStream == null) {
                            throw th4;
                        }
                        try {
                            outputStreamOpenOutputStream.close();
                            throw th4;
                        } catch (Throwable th5) {
                            th4.addSuppressed(th5);
                            throw th4;
                        }
                    }
                } catch (SQLiteException | IOException e10) {
                    Log.i("ChannelLogoUtils", "Failed to store the logo to the system content provider.\n", e10);
                }
                d2.e.b(bVarA, id2);
                lD = lValueOf;
            } catch (Exception unused) {
                return;
            }
        }
        e2.f761a.getClass();
        e2.f764d.getClass();
        cg.k.l(str, lD.toString());
    }

    public static boolean d() {
        if (!v0.a.f26946i || Build.VERSION.SDK_INT < 26) {
            return false;
        }
        cc.n nVar = vh.p.f35950a;
        if (vh.p.g()) {
            return g3.C.l(true) || g3.D.l(true) || g3.E.l(true) || g3.F.l(true);
        }
        return false;
    }

    public static d2.d.a e(studio.scillarium.ottnavigator.b bVar, ng.e eVar, ah.u.a aVar) {
        m mVarA;
        String strF;
        Intent intent = new Intent(bVar.getApplicationContext(), (Class<?>) MainActivity.class);
        intent.addFlags(268468224);
        intent.putExtra("_auto_open_ch_id", eVar.f29043a);
        d2.d.a aVar2 = new d2.d.a();
        aVar2.f21297a.put("type", (Integer) 6);
        aVar2.f21297a.put(com.huawei.openalliance.ad.constant.w.ck, eVar.f29045c);
        Uri uri = aVar.f1034a;
        if (uri == null) {
            uri = (Uri) f1.f35848c.getValue();
        }
        aVar2.f21297a.put("poster_art_uri", uri == null ? null : uri.toString());
        Uri uri2 = Uri.parse(intent.toUri(1));
        aVar2.f21297a.put("intent_uri", uri2 == null ? null : uri2.toString());
        aVar2.f21297a.put("poster_art_aspect_ratio", (Integer) 3);
        aVar2.f21297a.put("internal_provider_id", eVar.f29043a);
        if (g3.G.l(true)) {
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            if (studio.scillarium.ottnavigator.b.a.a().l() && (mVarA = a0.a(eVar)) != null && (strF = mVarA.f(eVar)) != null) {
                Uri uri3 = Uri.parse(strF);
                aVar2.f21297a.put("preview_video_uri", uri3 != null ? uri3.toString() : null);
            }
        }
        return aVar2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static void f() {
        int i10;
        Long lValueOf;
        Long lValueOf2;
        Class<MainActivity> cls;
        if (!d()) {
            return;
        }
        id.i iVar = f29923a;
        int i11 = iVar.f24543a;
        AtomicIntegerFieldUpdater atomicIntegerFieldUpdater = id.i.f24542g;
        while (true) {
            int i12 = atomicIntegerFieldUpdater.get(iVar);
            if (i12 > i11) {
                do {
                    i10 = atomicIntegerFieldUpdater.get(iVar);
                    if (i10 <= i11) {
                        break;
                    }
                } while (!atomicIntegerFieldUpdater.compareAndSet(iVar, i10, i11));
            } else {
                if (i12 <= 0) {
                    return;
                }
                if (atomicIntegerFieldUpdater.compareAndSet(iVar, i12, i12 - 1)) {
                    try {
                        int i13 = 1;
                        boolean zL = g3.H.l(true);
                        e2.f761a.getClass();
                        p2 p2Var = e2.f764d;
                        long jH = p2.h(p2Var, am.f13887bg);
                        Long lValueOf3 = Long.valueOf(jH);
                        jh.j jVar = null;
                        if (jH == 0) {
                            lValueOf3 = null;
                        }
                        if (zL) {
                            long jH2 = p2.h(p2Var, "132");
                            lValueOf = Long.valueOf(jH2);
                            if (jH2 == 0) {
                                lValueOf = null;
                            }
                        } else {
                            lValueOf = lValueOf3;
                        }
                        if (zL) {
                            long jH3 = p2.h(p2Var, "133");
                            lValueOf2 = Long.valueOf(jH3);
                            if (jH3 == 0) {
                                lValueOf2 = null;
                            }
                        } else {
                            lValueOf2 = lValueOf3;
                        }
                        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                        studio.scillarium.ottnavigator.b bVarA = studio.scillarium.ottnavigator.b.a.a();
                        if (lValueOf3 != null) {
                            b(bVarA, d2.e.a(lValueOf3.longValue()));
                        }
                        if (lValueOf != null) {
                            b(bVarA, d2.e.a(lValueOf.longValue()));
                        }
                        if (lValueOf2 != null) {
                            b(bVarA, d2.e.a(lValueOf2.longValue()));
                        }
                        int i14 = 268468224;
                        Class<MainActivity> cls2 = MainActivity.class;
                        if (g3.C.l(true) && studio.scillarium.ottnavigator.b.a.a().l() && lValueOf2 != null) {
                            for (cc.o oVar : wc.q.F(wc.q.D(wc.q.E(wc.q.B(new dc.r(k5.b(Collections.singletonList((byte) 2))), new f2(25)), lValueOf2.equals(lValueOf3) ? 3 : 10), new g2(27)))) {
                                ng.h hVar = (ng.h) oVar.f5598a;
                                ng.e eVar = (ng.e) oVar.f5599b;
                                ah.u.a aVar = (ah.u.a) oVar.f5600c;
                                Integer numE = k5.e(jVar, hVar.A(), i13);
                                long jDoubleValue = numE != null ? (long) (1000 * numE.doubleValue()) : 0L;
                                Intent intent = new Intent(bVarA.getApplicationContext(), cls2);
                                intent.addFlags(i14);
                                intent.putExtra("_auto_open_ch_id", eVar.f29043a);
                                Class<MainActivity> cls3 = cls2;
                                intent.putExtra("_auto_open_vid_from", hVar.u());
                                intent.putExtra("_auto_open_vid_pos", jDoubleValue);
                                ContentValues contentValues = e(bVarA, eVar, aVar).f21297a;
                                Uri uri = Uri.parse(intent.toUri(1));
                                contentValues.put("intent_uri", uri == null ? null : uri.toString());
                                contentValues.put(com.huawei.openalliance.ad.constant.w.ck, hVar.r());
                                String str = hVar.f29068e;
                                if (str == null) {
                                    str = "";
                                }
                                contentValues.put("short_description", str);
                                contentValues.put("channel_id", lValueOf2);
                                contentValues.put("duration_millis", Integer.valueOf((int) hVar.p()));
                                contentValues.put("last_playback_position_millis", Integer.valueOf((int) jDoubleValue));
                                contentValues.put("poster_art_aspect_ratio", (Integer) 3);
                                ContentResolver contentResolver = bVarA.getContentResolver();
                                Uri uri2 = d2.e.b.f21300a;
                                d2.d dVar = new d2.d();
                                dVar.f21296a = contentValues;
                                contentResolver.insert(uri2, dVar.a());
                                lValueOf = lValueOf;
                                cls2 = cls3;
                                i13 = 1;
                                jVar = null;
                                i14 = 268468224;
                            }
                        }
                        Long l10 = lValueOf;
                        Class<MainActivity> cls4 = cls2;
                        if (g3.D.l(true) && l10 != null) {
                            HashSet hashSet = new HashSet();
                            ArrayList arrayListB = a.b(l10.equals(lValueOf3) ? 3 : 10);
                            int size = arrayListB.size();
                            int i15 = 0;
                            while (i15 < size) {
                                Object obj = arrayListB.get(i15);
                                i15++;
                                cc.j jVar2 = (cc.j) obj;
                                ng.e eVar2 = (ng.e) jVar2.f5588a;
                                ah.u.a aVar2 = (ah.u.a) jVar2.f5589b;
                                if (hashSet.contains(eVar2.f29045c)) {
                                    cls = cls4;
                                } else {
                                    cls = cls4;
                                    Intent intent2 = new Intent(bVarA.getApplicationContext(), cls);
                                    intent2.addFlags(268468224);
                                    intent2.putExtra("_auto_open_ch_id", eVar2.f29043a);
                                    ContentValues contentValues2 = e(bVarA, eVar2, aVar2).f21297a;
                                    contentValues2.put("channel_id", l10);
                                    ContentResolver contentResolver2 = bVarA.getContentResolver();
                                    Uri uri3 = d2.e.b.f21300a;
                                    d2.d dVar2 = new d2.d();
                                    dVar2.f21296a = contentValues2;
                                    contentResolver2.insert(uri3, dVar2.a());
                                    hashSet.add(eVar2.f29045c);
                                }
                                cls4 = cls;
                            }
                        }
                        Class<MainActivity> cls5 = cls4;
                        if (g3.E.l(true) && lValueOf3 != null) {
                            HashSet hashSet2 = new HashSet();
                            ArrayList arrayListA = a.a(g3.H.l(true) ? 50 : 10);
                            int size2 = arrayListA.size();
                            int i16 = 0;
                            while (i16 < size2) {
                                Object obj2 = arrayListA.get(i16);
                                i16++;
                                cc.j jVar3 = (cc.j) obj2;
                                ng.e eVar3 = (ng.e) jVar3.f5588a;
                                ah.u.a aVar3 = (ah.u.a) jVar3.f5589b;
                                if (!hashSet2.contains(eVar3.f29045c)) {
                                    Intent intent3 = new Intent(bVarA.getApplicationContext(), cls5);
                                    intent3.addFlags(268468224);
                                    intent3.putExtra("_auto_open_ch_id", eVar3.f29043a);
                                    ContentValues contentValues3 = e(bVarA, eVar3, aVar3).f21297a;
                                    contentValues3.put("channel_id", lValueOf3);
                                    ContentResolver contentResolver3 = bVarA.getContentResolver();
                                    Uri uri4 = d2.e.b.f21300a;
                                    d2.d dVar3 = new d2.d();
                                    dVar3.f21296a = contentValues3;
                                    contentResolver3.insert(uri4, dVar3.a());
                                    hashSet2.add(eVar3.f29045c);
                                }
                            }
                        }
                        return;
                    } catch (IllegalArgumentException unused) {
                        return;
                    } finally {
                        iVar.release();
                    }
                }
            }
        }
    }
}
