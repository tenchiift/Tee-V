package ru.ok.tracer.heap.dumps.exceptions;

import android.content.Context;
import android.os.Build;
import androidx.appcompat.widget.i;
import androidx.lifecycle.s;
import androidx.work.ListenableWorker;
import androidx.work.Worker;
import androidx.work.WorkerParameters;
import cf.b;
import dc.v;
import dc.w;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.DataInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.HashMap;
import k2.l;
import k2.m;
import kotlin.jvm.internal.f;
import l2.j;
import ru.ok.tracer.upload.SampleUploadWorker;
import t2.p;
import tf.c;
import tf.d;
import tf.e;
import uf.a;

/* JADX INFO: loaded from: classes.dex */
public final class ShrinkDumpWorker extends Worker {
    public ShrinkDumpWorker(Context context, WorkerParameters workerParameters) {
        super(context, workerParameters);
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0062  */
    @Override // androidx.work.Worker
    public final ListenableWorker.a a() throws Throwable {
        boolean z10;
        String strC = getInputData().c("param_dump_path");
        if (strC == null || strC.length() == 0) {
            return new ListenableWorker.a.C0042a();
        }
        String strC2 = getInputData().c("param_tag");
        File file = new File(strC);
        long length = file.length();
        if (length < 1048576) {
            c cVar = c.f34435a;
            file.delete();
            return new ListenableWorker.a.c();
        }
        d dVar = a.f34782a;
        if (dVar == null) {
            throw new IllegalStateException("Tracer settings are not initialized.");
        }
        if (i.a(dVar, "system.shutdown.until.ts")) {
            z10 = true;
        } else {
            if (i.a(dVar, "system.HEAP_DUMP.shutdown.until.ts")) {
                z10 = true;
            } else {
                z10 = false;
            }
        }
        if (z10) {
            c cVar2 = c.f34435a;
            file.delete();
            return new ListenableWorker.a.c();
        }
        try {
            File fileA = e.a(getApplicationContext());
            gf.a.b(fileA);
            File fileB = nc.d.B(fileA, "HEAP_DUMP_" + System.currentTimeMillis() + ".bin");
            try {
                BufferedInputStream bufferedInputStream = new BufferedInputStream(new FileInputStream(file));
                int i10 = of.a.f29869l;
                of.a aVar = new of.a(new DataInputStream(new BufferedInputStream(bufferedInputStream)));
                try {
                    BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(new FileOutputStream(fileB));
                    try {
                        s.g(aVar, bufferedOutputStream);
                        bufferedOutputStream.close();
                        aVar.close();
                        file.delete();
                        Context applicationContext = getApplicationContext();
                        Long lValueOf = Long.valueOf(length);
                        v vVar = v.f21756a;
                        long length2 = fileB.length();
                        String name = fileB.getName();
                        l lVar = l.f26175a;
                        long jA = cf.a.a(b.c(applicationContext.getPackageManager(), applicationContext.getPackageName()));
                        androidx.work.b.a aVar2 = new androidx.work.b.a();
                        aVar2.f4275a.put("tracer_feature_name", "HEAP_DUMP");
                        HashMap map = aVar2.f4275a;
                        Boolean bool = Boolean.TRUE;
                        map.put("tracer_feature_uze_gzip", bool);
                        aVar2.f4275a.put("tracer_sample_file_path", fileB.getPath());
                        aVar2.f4275a.put("tracer_sample_file_size", Long.valueOf(length2));
                        aVar2.f4275a.put("tracer_sample_file_name", name);
                        aVar2.f4275a.put("tracer_feature_tag", strC2);
                        aVar2.f4275a.put("tracer_has_attr1", bool);
                        aVar2.f4275a.put("tracer_attr1", lValueOf);
                        aVar2.f4275a.put("tracer_custom_properties_keys", (String[]) f.b(w.f21757a, new String[0]));
                        aVar2.a(vVar);
                        aVar2.f4275a.put("tracer_version_code", Long.valueOf(jA));
                        androidx.work.b bVar = new androidx.work.b(aVar2.f4275a);
                        androidx.work.b.d(bVar);
                        k2.d dVar2 = new k2.d();
                        ze.i iVar = ze.i.f37618a;
                        Object obj = ze.i.c().get(ze.b.f37592a);
                        if ((obj instanceof ze.a ? (ze.a) obj : null) == null) {
                            new ze.a.C0406a().a();
                        }
                        int i11 = Build.VERSION.SDK_INT;
                        boolean z11 = i11 >= 23;
                        l lVar2 = l.f26177c;
                        k2.c cVar3 = new k2.c();
                        cVar3.f26150a = lVar;
                        cVar3.f26155f = -1L;
                        cVar3.f26156g = -1L;
                        cVar3.f26157h = new k2.d();
                        cVar3.f26151b = false;
                        cVar3.f26152c = i11 >= 23 && z11;
                        cVar3.f26150a = lVar2;
                        cVar3.f26153d = true;
                        cVar3.f26154e = false;
                        if (i11 >= 24) {
                            cVar3.f26157h = dVar2;
                            cVar3.f26155f = -1L;
                            cVar3.f26156g = -1L;
                        }
                        m.a aVar3 = new m.a(SampleUploadWorker.class);
                        p pVar = aVar3.f26199b;
                        pVar.j = cVar3;
                        pVar.f34070e = bVar;
                        j.c(applicationContext).a(aVar3.a());
                        return new ListenableWorker.a.c();
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            jd.a.c(bufferedOutputStream, th2);
                            throw th3;
                        }
                    }
                } catch (Throwable th4) {
                    try {
                        throw th4;
                    } catch (Throwable th5) {
                        jd.a.c(aVar, th4);
                        throw th5;
                    }
                }
            } catch (Throwable th6) {
                file.delete();
                throw th6;
            }
        } catch (IOException unused) {
            return new ListenableWorker.a.C0042a();
        }
    }
}
