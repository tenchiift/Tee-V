package uh;

import ah.m2;
import ah.r1;
import ah.w;
import android.app.Activity;
import android.util.LruCache;
import cc.j;
import cc.n;
import dc.u;
import java.util.HashMap;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes4.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Activity f34804a;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f34808e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f34809f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final a7.b f34811h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final n f34812i;
    public final n j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final LruCache<String, j<Long, List<ng.h>>> f34813k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final n f34814l;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public List<ng.e> f34805b = u.f21755a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ng.e f34806c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ng.c f34807d = null;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final AtomicInteger f34810g = new AtomicInteger(0);

    public d(Activity activity, long j, long j10) {
        this.f34804a = activity;
        this.f34808e = j;
        this.f34809f = j10;
        a7.b bVar = new a7.b();
        bVar.f412a = new HashMap();
        this.f34811h = bVar;
        this.f34812i = new n(new r1(17));
        this.j = new n(new m2(this, 20));
        this.f34813k = new LruCache<>(150);
        this.f34814l = new n(new w(19));
    }
}
