package com.huawei.hms.framework.network.grs.g;

import android.content.Context;
import com.huawei.hms.framework.network.grs.GrsBaseInfo;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes3.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected d f12997a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final String f12998b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final c f12999c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final int f13000d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Context f13001e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final String f13002f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final GrsBaseInfo f13003g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final com.huawei.hms.framework.network.grs.e.c f13004h;

    public a(String str, int i10, c cVar, Context context, String str2, GrsBaseInfo grsBaseInfo, com.huawei.hms.framework.network.grs.e.c cVar2) {
        this.f12998b = str;
        this.f12999c = cVar;
        this.f13000d = i10;
        this.f13001e = context;
        this.f13002f = str2;
        this.f13003g = grsBaseInfo;
        this.f13004h = cVar2;
    }

    public Context a() {
        return this.f13001e;
    }

    public c b() {
        return this.f12999c;
    }

    public String c() {
        return this.f12998b;
    }

    public int d() {
        return this.f13000d;
    }

    public String e() {
        return this.f13002f;
    }

    public com.huawei.hms.framework.network.grs.e.c f() {
        return this.f13004h;
    }

    public Callable<d> g() {
        return new f(this.f12998b, this.f13000d, this.f12999c, this.f13001e, this.f13002f, this.f13003g, this.f13004h);
    }
}
