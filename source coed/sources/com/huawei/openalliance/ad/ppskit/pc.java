package com.huawei.openalliance.ad.ppskit;

import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.utils.dd;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes3.dex */
public abstract class pc implements pj {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private long f17253a;

    @Override // com.huawei.openalliance.ad.ppskit.pj
    public long a() {
        return this.f17253a;
    }

    @Override // com.huawei.openalliance.ad.ppskit.pj
    public Pair<R, String> a(int i10, InputStream inputStream, long j, ow owVar) throws IOException {
        String strA = dd.a(inputStream);
        this.f17253a = System.currentTimeMillis();
        Object objA = a(strA);
        if (owVar != null) {
            owVar.a(objA);
        }
        return new Pair<>(objA, strA);
    }

    public abstract R a(String str);
}
