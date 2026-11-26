package com.applovin.impl;

import android.content.Context;
import android.net.Uri;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class ga implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6780a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f6781b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f6782c;

    public /* synthetic */ ga(int i10, Object obj, Object obj2) {
        this.f6780a = i10;
        this.f6781b = obj;
        this.f6782c = obj2;
    }

    public /* synthetic */ ga(mf.l lVar, String str, mf.k kVar) {
        this.f6780a = 4;
        this.f6781b = lVar;
        this.f6782c = kVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i10 = this.f6780a;
        Object obj = this.f6782c;
        Object obj2 = this.f6781b;
        switch (i10) {
            case 0:
                ((m5) obj2).a((m3) obj);
                return;
            case 1:
                ((y1) obj2).b((String) obj);
                return;
            case 2:
                c5.n1.b bVar = ((e7.p) obj2).f22431b;
                int i11 = d7.j0.f21513a;
                d5.a aVar = c5.n1.this.f5157l;
                d5.b.a aVarE0 = aVar.e0();
                aVar.f0(aVarE0, 1038, new androidx.appcompat.widget.z(aVarE0, (Exception) obj));
                return;
            case 3:
                m6.b.C0276b c0276b = (m6.b.C0276b) obj2;
                c0276b.f28156i = false;
                c0276b.b((Uri) obj);
                return;
            default:
                mf.l lVar = (mf.l) obj2;
                mf.k kVar = (mf.k) obj;
                lVar.a(mf.l.c.f28328b);
                Context context = lVar.f28314a;
                String strA = jf.a.a();
                File fileB = nc.d.B(new File(context.getCacheDir(), strA.equals(context.getPackageName()) ? "tracer" : "tracer-" + Uri.encode(strA.replace(':', '-'))), "logs");
                try {
                    gf.a.b(fileB);
                } catch (IOException unused) {
                    fileB.toString();
                    tf.c cVar = tf.c.f34435a;
                }
                int iOrdinal = lVar.f28318e.ordinal();
                mf.l.b bVar2 = mf.l.b.f28324b;
                File file = null;
                if (iOrdinal == 0) {
                    File fileB2 = nc.d.B(fileB, "a.log");
                    mf.l.a.a(fileB2, nc.d.B(fileB, "b.log"));
                    lVar.f28319f = fileB2;
                    lVar.f28318e = bVar2;
                } else if (iOrdinal == 1) {
                    File file2 = lVar.f28319f;
                    if (file2 == null) {
                        file2 = null;
                    }
                    if (file2.length() > 65536) {
                        File fileB3 = nc.d.B(fileB, "b.log");
                        mf.l.a.a(fileB3);
                        lVar.f28319f = fileB3;
                        lVar.f28318e = mf.l.b.f28325c;
                    }
                } else if (iOrdinal == 2) {
                    File file3 = lVar.f28319f;
                    if (file3 == null) {
                        file3 = null;
                    }
                    if (file3.length() > 65536) {
                        File fileB4 = nc.d.B(fileB, "a.log");
                        mf.l.a.a(fileB4);
                        lVar.f28319f = fileB4;
                        lVar.f28318e = bVar2;
                    }
                }
                try {
                    File file4 = lVar.f28319f;
                    if (file4 != null) {
                        file = file4;
                    }
                    DataOutputStream dataOutputStream = new DataOutputStream(new FileOutputStream(file, true));
                    try {
                        dataOutputStream.writeLong(kVar.f28311a);
                        byte[] bArr = kVar.f28312b;
                        dataOutputStream.writeInt(bArr.length);
                        dataOutputStream.write(bArr);
                        cc.r rVar = cc.r.f5602a;
                        dataOutputStream.close();
                        return;
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            jd.a.c(dataOutputStream, th2);
                            throw th3;
                        }
                    }
                } catch (IOException unused2) {
                    return;
                }
                break;
        }
    }
}
