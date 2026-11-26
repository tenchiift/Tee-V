package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.hms.ads.analysis.DynamicLoaderAnalysis;
import com.huawei.hms.ads.analysis.IDynamicLoaderAnalysis;

/* JADX INFO: loaded from: classes3.dex */
public class as {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f13951a = "DyLoaderAnalysisUtil";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f13952b = "ppskit";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static a f13953c;

    public static class a implements IDynamicLoaderAnalysis {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private Context f13954a;

        public a(Context context) {
            this.f13954a = context.getApplicationContext();
        }

        public void onLoaderException(String str, String str2, int i10, String str3) {
            if (com.huawei.openalliance.ad.ppskit.utils.ay.b(this.f13954a) || com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f13954a).c()) {
                new av(this.f13954a).a("", str, str2, i10, str3);
            }
        }

        public void onLoaderSuccess(String str, String str2, long j) {
            if (com.huawei.openalliance.ad.ppskit.utils.ay.b(this.f13954a) || com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f13954a).c()) {
                new av(this.f13954a).a("", str, str2, j);
            }
        }
    }

    public static void a(Context context) {
        try {
            if (f13953c == null) {
                f13953c = new a(context);
            }
            DynamicLoaderAnalysis.getInstance();
            a aVar = f13953c;
        } catch (Throwable th2) {
            lw.c(f13951a, "init analysis err: %s", th2.getClass().getSimpleName());
        }
    }
}
