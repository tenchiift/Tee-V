package ru.ok.tracer;

import android.app.Application;
import android.content.Context;
import android.content.pm.PackageInfo;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import dc.a0;
import dc.m;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import ld.r;
import rf.a;
import ru.ok.tracer.utils.LoggerInitializer;
import tf.d;
import tf.h;
import ze.b;
import ze.c;
import ze.i;
import ze.j;
import ze.k;
import ze.l;

/* JADX INFO: loaded from: classes.dex */
public final class TracerInitializer implements a {
    /* JADX WARN: Multi-variable type inference failed */
    @Override // rf.a
    public final Object create(Context context) {
        boolean zA;
        int i10 = 1;
        if (i.f37624g.getAndSet(true)) {
            throw new IllegalStateException("Tracer already initialized!");
        }
        i.f37621d = context;
        if (context instanceof c) {
            try {
                List<l> listB = ((c) context).b();
                int iC = a0.c(m.O(listB));
                if (iC < 16) {
                    iC = 16;
                }
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
                for (Object obj : listB) {
                    linkedHashMap.put(((l) obj).a(), obj);
                }
                i.j = linkedHashMap;
            } catch (Exception unused) {
            }
        } else {
            tf.c cVar = tf.c.f34435a;
        }
        i iVar = i.f37618a;
        Object obj2 = i.c().get(b.f37592a);
        ze.a aVar = obj2 instanceof ze.a ? (ze.a) obj2 : null;
        if (aVar == null) {
            aVar = new ze.a(new ze.a.C0406a());
        }
        PackageInfo packageInfoC = cf.b.c(context.getPackageManager(), context.getPackageName());
        String str = packageInfoC.packageName;
        String str2 = packageInfoC.versionName;
        long jA = cf.a.a(packageInfoC);
        String strA = af.a.a(context, "tracer_mapping_uuid");
        if (strA == null) {
            throw new IllegalStateException("Could not find build UUID. Is Tracer plugin configured properly?");
        }
        i.f37620c = new k(str, str2, strA.equals(aw.ex) ? null : strA, af.a.a(context, "tracer_environment"), jA);
        uf.a.f34782a = new d(new r(context, i10));
        i.f37622e = new qf.b(context);
        i.f37623f = new qf.c(context);
        Map<String, String> map = aVar.f37589a;
        if (!map.isEmpty()) {
            qf.c cVar2 = i.f37623f;
            if (cVar2 == null) {
                cVar2 = null;
            }
            synchronized (cVar2.f31797e) {
                try {
                    zA = false;
                    for (Map.Entry<String, String> entry : map.entrySet()) {
                        zA |= qf.c.a.a(entry.getKey(), entry.getValue(), cVar2.f31797e);
                    }
                    cc.r rVar = cc.r.f5602a;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            if (zA) {
                h.a(new androidx.core.view.insets.b(cVar2, 8));
            }
        }
        tf.c cVar3 = tf.c.f34435a;
        Application application = (Application) context.getApplicationContext();
        qf.b bVar = i.f37622e;
        application.registerActivityLifecycleCallbacks(new j(bVar != null ? bVar : null));
        return i.f37618a;
    }

    @Override // rf.a
    public final List<Class<? extends a<?>>> dependencies() {
        return Collections.singletonList(LoggerInitializer.class);
    }
}
