package com.applovin.impl;

import android.app.Activity;
import android.content.Context;
import com.applovin.sdk.AppLovinSdkUtils;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public class e1 extends u2 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private com.applovin.impl.sdk.l f6500e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private List f6501f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final AtomicBoolean f6502g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private List f6503h;

    public enum a {
        RECENT_ADS,
        COUNT
    }

    public e1(Context context) {
        super(context);
        this.f6502g = new AtomicBoolean();
        this.f6503h = new ArrayList();
    }

    private List a(List list) {
        ArrayList arrayList = new ArrayList(list.size());
        Iterator it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(new q1((r1) it.next(), this.f8685a));
        }
        return arrayList;
    }

    public void a(List list, com.applovin.impl.sdk.l lVar) {
        Activity activityW0;
        this.f6500e = lVar;
        this.f6501f = list;
        if (!(this.f8685a instanceof Activity) && (activityW0 = lVar.w0()) != null) {
            this.f8685a = activityW0;
        }
        if (list != null && this.f6502g.compareAndSet(false, true)) {
            this.f6503h = a(this.f6501f);
        }
        AppLovinSdkUtils.runOnUiThread(new a9(this, 0));
    }

    @Override // com.applovin.impl.u2
    public int b() {
        return a.COUNT.ordinal();
    }

    @Override // com.applovin.impl.u2
    public List c(int i10) {
        return this.f6503h;
    }

    @Override // com.applovin.impl.u2
    public int d(int i10) {
        return this.f6503h.size();
    }

    public List d() {
        return this.f6501f;
    }

    public com.applovin.impl.sdk.l e() {
        return this.f6500e;
    }

    @Override // com.applovin.impl.u2
    public t2 e(int i10) {
        return new x4("RECENT ADS");
    }

    public boolean f() {
        return this.f6503h.size() == 0;
    }

    public void g() {
        this.f6502g.compareAndSet(true, false);
    }

    public String toString() {
        return "CreativeDebuggerListAdapter{isInitialized=" + this.f6502g.get() + "}";
    }
}
