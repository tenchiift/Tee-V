package com.huawei.openalliance.ad.ppskit.provider;

import android.content.ContentProvider;
import com.huawei.openalliance.ad.ppskit.utils.r;

/* JADX INFO: loaded from: classes3.dex */
public abstract class BaseContentProvider extends ContentProvider {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected volatile a f17290a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected volatile String f17291b;

    public void a() {
        this.f17290a = a.b.b(getContext(), this.f17291b);
    }

    public void b() {
        r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.provider.BaseContentProvider.1
            @Override // java.lang.Runnable
            public void run() {
                BaseContentProvider.this.a();
            }
        });
    }
}
