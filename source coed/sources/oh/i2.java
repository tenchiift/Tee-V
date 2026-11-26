package oh;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.ContentUris;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.provider.MediaStore;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.EditProviderActivity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class i2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Activity f30361a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h3 f30362b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f30363c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final og.a0.a f30364d;

    public static final class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ sh.x f30365a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ i2 f30366b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ ArrayList f30367c;

        public a(sh.x xVar, i2 i2Var, ArrayList arrayList) {
            this.f30365a = xVar;
            this.f30366b = i2Var;
            this.f30367c = arrayList;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                this.f30365a.b();
                i2.b(this.f30366b, this.f30367c);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class b implements Runnable {
        public b() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                Activity activity = i2.this.f30361a;
                String[] strArr = xa.k.f36809a;
                Intent intent = new Intent(ah.a.f(128020090191872L, strArr));
                intent.addCategory(ah.a.f(128174709014528L, strArr));
                intent.setType(ah.a.f(128316442935296L, strArr));
                intent.putExtra(ah.a.f(128333622804480L, strArr), new String[]{ah.a.f(128471061757952L, strArr), ah.a.f(128556961103872L, strArr), ah.a.f(128651450384384L, strArr), ah.a.f(128780299403264L, strArr), ah.a.f(128840428945408L, strArr), ah.a.f(128909148422144L, strArr)});
                activity.startActivityForResult(intent, 1014);
            } catch (ActivityNotFoundException unused) {
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class c implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ sh.x f30369a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ i2 f30370b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ ArrayList f30371c;

        public c(sh.x xVar, i2 i2Var, ArrayList arrayList) {
            this.f30369a = xVar;
            this.f30370b = i2Var;
            this.f30371c = arrayList;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                this.f30369a.b();
                i2.b(this.f30370b, this.f30371c);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public i2(Activity activity, h3 h3Var, String str, og.a0.a aVar) {
        int i10;
        String[] strArr = xa.k.f36809a;
        ah.a.f(117407226003456L, strArr);
        ah.a.f(117424405872640L, strArr);
        ah.a.f(117454470643712L, strArr);
        ah.a.f(117506010251264L, strArr);
        this.f30361a = activity;
        this.f30362b = h3Var;
        this.f30363c = str;
        this.f30364d = aVar;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_playlist_file);
        ah.a.f(117548959924224L, strArr);
        sh.h hVar = new sh.h(string, new ah.p1(this, 9), 4);
        String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.prefer_cloud_storage);
        ah.a.f(117617679400960L, strArr);
        sh.h.h(hVar, string2, null, 2);
        String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.use_system_picker);
        ah.a.f(117686398877696L, strArr);
        sh.h.d(hVar, string3, null, null, false, false, null, null, null, null, null, null, false, null, null, false, new ah.q1(this, 3), 65534);
        int i11 = Build.VERSION.SDK_INT;
        if (i11 >= 29) {
            i10 = i11;
            sh.h.d(hVar, ah.a.f(117750823387136L, strArr), null, null, false, false, null, null, null, null, null, null, false, null, null, false, new gh.k(this, 6), 65534);
        } else {
            i10 = i11;
        }
        if (i10 < 30) {
            String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_playlist_file);
            ah.a.f(117798068027392L, strArr);
            sh.h.d(hVar, string4, null, null, false, false, null, null, null, null, null, null, false, null, null, false, new ah.m2(this, 9), 65534);
        }
        hVar.g(activity);
    }

    public static cc.r a(i2 i2Var, sh.x xVar) throws IOException {
        ArrayList arrayList = new ArrayList();
        String[] strArr = xa.k.f36809a;
        Cursor cursorQuery = i2Var.f30361a.getContentResolver().query(MediaStore.Downloads.EXTERNAL_CONTENT_URI, new String[]{ah.a.f(118176025149440L, strArr), ah.a.f(118193205018624L, strArr)}, ah.a.f(118253334560768L, strArr), new String[0], ah.a.f(118257629528064L, strArr));
        if (cursorQuery != null) {
            Cursor cursor = cursorQuery;
            try {
                Cursor cursor2 = cursor;
                while (cursor2.moveToNext()) {
                    long j = cursor2.getLong(cursor2.getColumnIndexOrThrow(ah.a.f(118261924495360L, strArr)));
                    String string = cursor2.getString(cursor2.getColumnIndexOrThrow(ah.a.f(118279104364544L, strArr)));
                    Uri uriWithAppendedId = ContentUris.withAppendedId(MediaStore.Downloads.EXTERNAL_CONTENT_URI, j);
                    ah.a.f(118339233906688L, strArr);
                    arrayList.add(new cc.o(string, uriWithAppendedId, null));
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
        cc.n nVar = ag.g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        c cVar = new c(xVar, i2Var, arrayList);
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(cVar);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(cVar, jLongValue);
        }
        return cc.r.f5602a;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final void b(i2 i2Var, ArrayList arrayList) {
        i2 i2Var2 = i2Var;
        Activity activity = i2Var2.f30361a;
        boolean zIsEmpty = arrayList.isEmpty();
        pc.a aVar = null;
        String[] strArr = xa.k.f36809a;
        if (zIsEmpty) {
            boolean z10 = vh.m1.f35931a;
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.place_pl_to_downloads);
            ah.a.f(117866787504128L, strArr);
            vh.m1.B(activity, string, null);
            if (activity.isFinishing()) {
                return;
            }
            i2Var2.f30362b.s(activity, null);
            return;
        }
        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
        String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_playlist_file);
        ah.a.f(117935506980864L, strArr);
        sh.h hVar = new sh.h(string2, aVar, 6);
        for (cc.o oVar : dc.s.r0(arrayList, new j2(0))) {
            String str = (String) oVar.f5598a;
            sh.h.d(hVar, str, null, null, false, false, null, null, null, null, null, null, false, null, null, false, new jh.h((Uri) oVar.f5599b, i2Var2, (File) oVar.f5600c, str, 2), 65534);
            i2Var2 = i2Var;
        }
        hVar.g(activity);
    }

    public final void c(InputStream inputStream) throws IOException {
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        FileOutputStream fileOutputStream = new FileOutputStream(new File(studio.scillarium.ottnavigator.b.a.a().getFilesDir(), this.f30363c));
        try {
            byte[] bArr = new byte[16384];
            while (true) {
                int i10 = inputStream.read(bArr);
                Integer numValueOf = Integer.valueOf(i10);
                if (i10 <= 0) {
                    numValueOf = null;
                }
                if (numValueOf == null) {
                    cc.r rVar = cc.r.f5602a;
                    fileOutputStream.close();
                    return;
                }
                fileOutputStream.write(bArr, 0, numValueOf.intValue());
            }
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(fileOutputStream, th2);
                throw th3;
            }
        }
    }

    public final void d(String str) {
        String strB;
        if (ag.h0.E(str) != null) {
            strB = androidx.appcompat.widget.y.e("file ", str);
        } else {
            cc.n nVar = ag.g0.f588c;
            strB = a0.a.b("file [", vh.j1.b(System.currentTimeMillis() + ag.g0.f586a), "]");
        }
        og.a0.a aVar = this.f30364d;
        aVar.f29889d = strB;
        aVar.f29895k = true;
        og.a0.f29882a.o(aVar, null);
        WeakReference<h3> weakReference = EditProviderActivity.f33392m;
        og.v vVar = aVar.f29896l;
        EditProviderActivity.a.a(this.f30361a, vVar != null ? vVar : null, aVar, this.f30362b);
    }
}
