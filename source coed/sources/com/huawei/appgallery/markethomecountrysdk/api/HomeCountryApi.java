package com.huawei.appgallery.markethomecountrysdk.api;

import android.content.Context;
import com.huawei.hmf.tasks.Task;
import ea.d;
import ea.e;
import fa.f;
import fa.g;
import java.util.concurrent.ThreadPoolExecutor;
import w9.a;

/* JADX INFO: loaded from: classes.dex */
public class HomeCountryApi {
    public static Task<String> getHomeCountry(Context context, String str, boolean z10) {
        d dVar = new d();
        f fVar = (f) dVar.f22454a;
        if (context == null) {
            dVar.a(new Exception("context is null"));
            return fVar;
        }
        a aVar = new a(dVar, context, str, z10);
        ThreadPoolExecutor threadPoolExecutor = e.f22455c.f22456a;
        d dVar2 = new d();
        try {
            threadPoolExecutor.execute(new g(dVar2, aVar));
            return fVar;
        } catch (Exception e10) {
            dVar2.a(e10);
            return fVar;
        }
    }
}
