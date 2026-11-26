package ru.ok.tracer.crash.report;

import android.content.Context;
import android.net.Uri;
import androidx.lifecycle.s;
import dc.u;
import dc.v;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;
import mf.e;
import mf.f;
import mf.g;
import mf.j;
import mf.l;
import mf.n;
import mf.p;
import mf.q;
import mf.r;
import qf.b;
import qf.c;
import rf.a;
import ru.ok.tracer.TracerInitializer;
import tf.h;
import ze.i;

/* JADX INFO: loaded from: classes.dex */
public final class CrashReportInitializer implements a {
    @Override // rf.a
    public final Object create(final Context context) {
        i iVar = i.f37618a;
        Object obj = i.c().get(j.f28310a);
        f fVar = obj instanceof f ? (f) obj : null;
        final f fVar2 = fVar == null ? new f(new f.a()) : fVar;
        if (fVar2.f28301a) {
            q.c(context);
        }
        b bVar = i.f37622e;
        b bVar2 = bVar != null ? bVar : null;
        c cVar = i.f37623f;
        c cVar2 = cVar != null ? cVar : null;
        final g gVar = new g(context);
        final l lVar = new l(context);
        final s sVar = new s();
        final n nVar = new n();
        final mf.b bVar3 = new mf.b(fVar2.f28303c, context);
        final c cVar3 = cVar2;
        final b bVar4 = bVar2;
        p.f28347b = new e(gVar, bVar4, cVar3, lVar, nVar, sVar);
        h.b(new Runnable(context, bVar4, cVar3, lVar, gVar, bVar3, nVar, sVar) { // from class: mf.o

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ Context f28339b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final /* synthetic */ qf.b f28340c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public final /* synthetic */ qf.c f28341d;

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public final /* synthetic */ l f28342e;

            /* JADX INFO: renamed from: f, reason: collision with root package name */
            public final /* synthetic */ g f28343f;

            /* JADX INFO: renamed from: g, reason: collision with root package name */
            public final /* synthetic */ b f28344g;

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ n f28345h;

            /* JADX WARN: Code duplicated, block: B:36:0x00c3  */
            /* JADX WARN: Code duplicated, block: B:46:0x0101  */
            /* JADX WARN: Code duplicated, block: B:49:0x0106  */
            @Override // java.lang.Runnable
            public final void run() throws IOException {
                String str;
                File[] fileArrListFiles;
                boolean z10;
                List<qf.a> listX;
                File[] fileArrListFiles2;
                int i10;
                f fVar3 = this.f28338a;
                Context context2 = this.f28339b;
                qf.b bVar5 = this.f28340c;
                qf.c cVar4 = this.f28341d;
                l lVar2 = this.f28342e;
                g gVar2 = this.f28343f;
                b bVar6 = this.f28344g;
                n nVar2 = this.f28345h;
                List<qf.a> list = u.f21755a;
                if (fVar3.f28302b) {
                    a.a(context2, bVar5, cVar4, lVar2, gVar2, bVar6);
                }
                if (fVar3.f28301a) {
                    String strA = jf.a.a();
                    File fileB = nc.d.B(new File(context2.getCacheDir(), strA.equals(context2.getPackageName()) ? "tracer" : "tracer-" + Uri.encode(strA.replace(':', '-'))), "minidump");
                    if (!fileB.exists() || (fileArrListFiles2 = fileB.listFiles()) == null || fileArrListFiles2.length == 0) {
                        str = "tracer-";
                    } else {
                        bVar5.b();
                        str = "tracer-";
                        ze.h hVar = bVar5.f31788h;
                        if (hVar == null) {
                            tf.c cVar5 = tf.c.f34435a;
                        } else {
                            int length = fileArrListFiles2.length;
                            int i11 = 0;
                            while (i11 < length) {
                                File file = fileArrListFiles2[i11];
                                try {
                                    byte[] bArrY = nc.d.y(file);
                                    gf.a.a(file);
                                    if (bArrY.length == 0) {
                                        file.toString();
                                        tf.c cVar6 = tf.c.f34435a;
                                        i10 = length;
                                    } else {
                                        int i12 = length;
                                        List<String> listB = cVar4.b();
                                        lVar2.a(l.c.f28329c);
                                        dc.i iVar2 = lVar2.f28317d;
                                        if (iVar2 == null) {
                                            throw new IllegalStateException("Cannot get prev logs after clear");
                                        }
                                        i10 = i12;
                                        gVar2.c(9, bArrY, hVar, listB, v.f21756a, iVar2);
                                        bVar5.f(qf.a.EnumC0319a.f31779d);
                                    }
                                } catch (Exception unused) {
                                }
                                i11++;
                                length = i10;
                            }
                        }
                    }
                } else {
                    str = "tracer-";
                }
                ze.i iVar3 = ze.i.f37618a;
                Map mapC = ze.i.c();
                jb.a aVar = i.f28309a;
                mapC.get(aVar);
                bVar5.b();
                ze.h hVar2 = bVar5.f31788h;
                if (hVar2 != null) {
                    tf.d dVar = uf.a.f34782a;
                    if (dVar == null) {
                        throw new IllegalStateException("Tracer settings are not initialized.");
                    }
                    if (androidx.appcompat.widget.i.a(dVar, "system.shutdown.until.ts")) {
                        z10 = true;
                    } else {
                        if (androidx.appcompat.widget.i.a(dVar, "system." + aVar.f25638b + ".shutdown.until.ts")) {
                            z10 = true;
                        } else {
                            z10 = false;
                        }
                    }
                    if (z10) {
                        listX = list;
                    } else {
                        bVar5.b();
                        listX = dc.s.X(1, bVar5.j);
                        if (!listX.isEmpty() && listX.size() < 10) {
                            bVar5.b();
                            if (bVar5.f31789i + ((long) 14400000) > System.currentTimeMillis()) {
                                listX = list;
                            }
                        }
                    }
                    if (!listX.isEmpty()) {
                        try {
                            nVar2.a(hVar2, listX, bVar5);
                        } catch (Exception unused2) {
                        }
                    }
                }
                if (ze.i.f37619b) {
                    Context context3 = gVar2.f28306a;
                    String strA2 = jf.a.a();
                    File fileB2 = nc.d.B(new File(context3.getCacheDir(), strA2.equals(context3.getPackageName()) ? "tracer" : str + Uri.encode(strA2.replace(':', '-'))), "crashes");
                    if (fileB2.exists() && !nc.d.w(fileB2)) {
                        tf.c cVar7 = tf.c.f34435a;
                        return;
                    }
                    return;
                }
                Context context4 = gVar2.f28306a;
                String strA3 = jf.a.a();
                File fileB3 = nc.d.B(new File(context4.getCacheDir(), strA3.equals(context4.getPackageName()) ? "tracer" : str + Uri.encode(strA3.replace(':', '-'))), "crashes");
                if (!fileB3.exists() || (fileArrListFiles = fileB3.listFiles()) == null || fileArrListFiles.length == 0) {
                    tf.c cVar8 = tf.c.f34435a;
                } else {
                    ArrayList arrayList = new ArrayList();
                    for (File file2 : fileArrListFiles) {
                        try {
                            arrayList.add(g.a(file2));
                        } catch (Exception unused3) {
                        }
                    }
                    if (!arrayList.isEmpty()) {
                        long jCurrentTimeMillis = System.currentTimeMillis() - 14400000;
                        if (arrayList.size() > 1) {
                            dc.p.S(arrayList, new h());
                        }
                        while (arrayList.size() > 10) {
                            if (arrayList.isEmpty()) {
                                throw new NoSuchElementException("List is empty.");
                            }
                            c cVar9 = (c) arrayList.remove(0);
                            tf.c cVar10 = tf.c.f34435a;
                            cVar9.getClass();
                            nc.d.w(new File(cVar9.f28288c));
                        }
                        while (((c) dc.s.b0(arrayList)).f28286a < jCurrentTimeMillis) {
                            if (arrayList.isEmpty()) {
                                throw new NoSuchElementException("List is empty.");
                            }
                            c cVar11 = (c) arrayList.remove(0);
                            tf.c cVar12 = tf.c.f34435a;
                            cVar11.getClass();
                            nc.d.w(new File(cVar11.f28288c));
                            if (arrayList.isEmpty()) {
                                break;
                            }
                        }
                        list = arrayList;
                    }
                }
                if (!list.isEmpty()) {
                    s.v(list);
                }
                lVar2.a(l.c.f28330d);
                cVar4.a(qf.c.b.f31800c);
            }
        });
        tf.j.a(new r());
        return p.f28346a;
    }

    @Override // rf.a
    public final List<Class<? extends a<?>>> dependencies() {
        return Collections.singletonList(TracerInitializer.class);
    }
}
