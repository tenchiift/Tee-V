package com.applovin.impl;

import android.content.Context;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public abstract class k5 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected final com.applovin.impl.sdk.l f7029a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected final String f7030b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected final com.applovin.impl.sdk.p f7031c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Context f7032d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private String f7033e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f7034f;

    public k5(String str, com.applovin.impl.sdk.l lVar) {
        this(str, lVar, false, null);
    }

    public k5(String str, com.applovin.impl.sdk.l lVar, String str2) {
        this(str, lVar, false, str2);
    }

    public k5(String str, com.applovin.impl.sdk.l lVar, boolean z10) {
        this(str, lVar, z10, null);
    }

    public k5(String str, com.applovin.impl.sdk.l lVar, boolean z10, String str2) {
        this.f7030b = str;
        this.f7029a = lVar;
        this.f7031c = lVar.Q();
        this.f7032d = com.applovin.impl.sdk.l.p();
        this.f7034f = z10;
        this.f7033e = str2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(Thread thread, long j) {
        HashMap<String, String> mapHashMap = CollectionUtils.hashMap("name", thread.getState().name());
        if (StringUtils.isValidString(this.f7033e)) {
            mapHashMap.put("details", this.f7033e);
        }
        this.f7029a.E().a(f2.f6585h1, this.f7030b, mapHashMap);
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.k(this.f7030b, "Task has been executing for over " + TimeUnit.MILLISECONDS.toSeconds(j) + " seconds");
        }
    }

    public Context a() {
        return this.f7032d;
    }

    public void a(String str) {
        this.f7033e = str;
    }

    public void a(Throwable th2) {
        Map map = CollectionUtils.map("source", this.f7030b);
        map.put("top_main_method", th2.toString());
        map.put("details", StringUtils.emptyIfNull(this.f7033e));
        this.f7029a.E().d(f2.f6582g1, map);
    }

    public void a(boolean z10) {
        this.f7034f = z10;
    }

    public com.applovin.impl.sdk.l b() {
        return this.f7029a;
    }

    public ScheduledFuture b(final Thread thread, final long j) {
        if (j <= 0) {
            return null;
        }
        return this.f7029a.s0().b(new u6(this.f7029a, "timeout:" + this.f7030b, new Runnable() { // from class: com.applovin.impl.ca
            @Override // java.lang.Runnable
            public final void run() {
                this.f6383a.a(thread, j);
            }
        }), f6.b.TIMEOUT, j);
    }

    public String c() {
        return this.f7030b;
    }

    public boolean d() {
        return this.f7034f;
    }
}
