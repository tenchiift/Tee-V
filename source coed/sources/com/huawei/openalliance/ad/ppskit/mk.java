package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import androidx.transition.j;
import java.io.File;

/* JADX INFO: loaded from: classes3.dex */
public class mk {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16938a = "CacheConfig";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f16939b = "diskcache";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private File f16940c;

    public mk(Context context) {
        File cacheDir = com.huawei.openalliance.ad.ppskit.utils.ah.f(context).getCacheDir();
        StringBuilder sb2 = new StringBuilder();
        String str = File.separator;
        File file = new File(cacheDir, j.g(sb2, str, "pps", str, f16939b));
        this.f16940c = file;
        if (file.exists() || this.f16940c.mkdirs()) {
            return;
        }
        lw.d(f16938a, "Create cache dir failed");
    }

    public File a() {
        return this.f16940c;
    }
}
