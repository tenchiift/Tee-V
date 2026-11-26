package com.huawei.openalliance.ad.ppskit.net.http;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.ow;
import com.huawei.openalliance.ad.ppskit.pj;
import java.io.InputStream;

/* JADX INFO: loaded from: classes3.dex */
public abstract class b implements g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected Context f17095a;

    public b(Context context) {
        this.f17095a = context;
    }

    public long a(d dVar, a aVar, int i10, InputStream inputStream, long j, Response response) {
        pj pjVarA = aVar.f17074m;
        if (pjVarA == null) {
            pjVarA = pj.a.a(aVar.f17065c);
        }
        ow owVar = dVar.f17110f;
        pj pjVar = pjVarA;
        response.a(pjVar.a(i10, inputStream, j, owVar));
        return pjVar.a();
    }

    public String a(d dVar, a aVar) {
        return aVar.a() ? aVar.b() : new e.a().a(aVar.c()).a(aVar.j).a().c();
    }
}
