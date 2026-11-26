package com.huawei.openalliance.ad.ppskit.utils;

import android.util.LruCache;
import com.huawei.openalliance.ad.ppskit.inter.data.PermissionEntity;
import java.lang.ref.SoftReference;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class cl {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18511a = "cl";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f18512b = 5;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final byte[] f18513c = new byte[0];

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static cl f18514d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private SoftReference<LruCache<String, List<PermissionEntity>>> f18515e;

    public static cl a() {
        cl clVar;
        synchronized (f18513c) {
            try {
                if (f18514d == null) {
                    f18514d = new cl();
                }
                clVar = f18514d;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return clVar;
    }

    private LruCache<String, List<PermissionEntity>> b() {
        SoftReference<LruCache<String, List<PermissionEntity>>> softReference = this.f18515e;
        LruCache<String, List<PermissionEntity>> lruCache = softReference != null ? softReference.get() : null;
        if (lruCache != null) {
            return lruCache;
        }
        LruCache<String, List<PermissionEntity>> lruCache2 = new LruCache<>(5);
        this.f18515e = new SoftReference<>(lruCache2);
        return lruCache2;
    }

    public List<PermissionEntity> a(String str) {
        try {
            return b().get(str);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("get cache encounter: ", f18511a, th2);
            return null;
        }
    }

    public void a(String str, List<PermissionEntity> list) {
        try {
            b().put(str, list);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("put cache encounter: ", f18511a, th2);
        }
    }
}
