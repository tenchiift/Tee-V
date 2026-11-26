package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;

/* JADX INFO: loaded from: classes3.dex */
public abstract class xe {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private String f20138a = null;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private xe f20139b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected Context f20140c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected ContentRecord f20141d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected boolean f20142e;

    public xe() {
    }

    public xe(Context context, ContentRecord contentRecord) {
        this.f20140c = context;
        this.f20141d = contentRecord;
    }

    public void a(xe xeVar) {
        this.f20139b = xeVar;
    }

    public abstract boolean a();

    public xe b() {
        return this.f20139b;
    }

    public void b(String str) {
        this.f20138a = str;
    }

    public void b(boolean z10) {
        this.f20142e = z10;
    }

    public boolean c() {
        xe xeVar = this.f20139b;
        if (xeVar != null) {
            return xeVar.a();
        }
        return false;
    }

    public String d() {
        xe xeVar;
        String str = this.f20138a;
        return (str != null || (xeVar = this.f20139b) == null) ? str : xeVar.d();
    }
}
