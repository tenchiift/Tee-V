package com.applovin.impl.sdk;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import com.huawei.openalliance.ad.ppskit.db.bean.TemplateStyleRecord;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;
import com.unity3d.services.ads.operation.load.LoadOperationState;
import java.io.File;
import java.util.HashMap;
import org.json.JSONObject;
import ru.ok.tracer.heap.dumps.exceptions.ShrinkDumpWorker;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class z implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f8583a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f8584b;

    public /* synthetic */ z(Object obj, int i10) {
        this.f8583a = i10;
        this.f8584b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() throws Throwable {
        int i10 = this.f8583a;
        Object obj = this.f8584b;
        switch (i10) {
            case 0:
                ((l) obj).L0();
                return;
            case 1:
                LoadOperationState.a((LoadOperationState) obj);
                return;
            case 2:
                Context context = (Context) obj;
                tf.c cVar = tf.c.f34435a;
                nf.d dVar = nf.d.f29007a;
                nf.d.f29009c = context;
                File fileA = tf.e.a(context);
                ze.i iVar = ze.i.f37618a;
                ze.i.c().get(nf.a.f29006a);
                nf.d.a(nc.d.B(fileA, "dump-tmp.hprof"));
                nf.d.a(nc.d.B(fileA, "dump-tmp-meta.json"));
                tf.j.a(new nf.c());
                Context context2 = nf.d.f29009c;
                if (context2 == null) {
                    return;
                }
                File fileA2 = tf.e.a(context2);
                File fileB = nc.d.B(fileA2, "dump.hprof");
                File fileB2 = nc.d.B(fileA2, "dump-meta.json");
                if (fileB.exists() || fileB2.exists()) {
                    try {
                        try {
                            JSONObject jSONObject = new JSONObject(nc.d.A(fileB2));
                            String strOptString = jSONObject.optString("buildUuid");
                            if (xc.n.J(strOptString)) {
                                strOptString = null;
                            }
                            String strOptString2 = jSONObject.optString(TemplateStyleRecord.TAG);
                            if (xc.n.J(strOptString2)) {
                                strOptString2 = null;
                            }
                            gf.a.a(fileB2);
                            ze.k kVar = ze.i.f37620c;
                            String str = (kVar != null ? kVar : null).f37634d;
                            if (!kotlin.jvm.internal.l.a(strOptString, str)) {
                                throw new IllegalStateException(("Dump from different buildUuid. Current " + str + " != " + strOptString).toString());
                            }
                            File fileA3 = tf.e.a(context2);
                            gf.a.b(fileA3);
                            File fileB3 = nc.d.B(fileA3, "HEAP_DUMP_" + System.currentTimeMillis() + ".bin");
                            gf.a.c(fileB, fileB3);
                            HashMap map = new HashMap();
                            map.put("param_dump_path", fileB3.getPath());
                            map.put("param_tag", strOptString2);
                            androidx.work.b bVar = new androidx.work.b(map);
                            androidx.work.b.d(bVar);
                            k2.m.a aVar = new k2.m.a(ShrinkDumpWorker.class);
                            aVar.f26199b.f34070e = bVar;
                            k2.m mVarA = aVar.a();
                            cc.n nVar = tf.h.f34439a;
                            int i11 = 5;
                            new Handler(Looper.getMainLooper()).post(new androidx.mediarouter.media.c0(new com.applovin.adview.a(i11, context2, mVarA), i11));
                            return;
                        } catch (Exception e10) {
                            throw new IllegalArgumentException(e10);
                        }
                    } catch (Exception unused) {
                        nf.d.a(fileB);
                        nf.d.a(fileB2);
                        return;
                    }
                }
                return;
            default:
                int i12 = DpadRecyclerView.f21113a1;
                ((DpadRecyclerView) obj).w0();
                return;
        }
    }
}
