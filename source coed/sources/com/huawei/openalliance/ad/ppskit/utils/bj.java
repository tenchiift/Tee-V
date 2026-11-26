package com.huawei.openalliance.ad.ppskit.utils;

import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.LruCache;
import com.huawei.openalliance.ad.ppskit.jk;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes3.dex */
public class bj {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18421b = "bj";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f18422c = 31457280;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static bj f18423d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final byte[] f18424e = new byte[0];

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    LruCache<String, WeakReference<Drawable>> f18425a;

    private bj() {
        b();
    }

    public static bj a() {
        bj bjVar;
        synchronized (f18424e) {
            try {
                if (f18423d == null) {
                    f18423d = new bj();
                }
                bjVar = f18423d;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return bjVar;
    }

    private void b() {
        int iMaxMemory = (int) Runtime.getRuntime().maxMemory();
        this.f18425a = new LruCache<String, WeakReference<Drawable>>(Math.min(f18422c, iMaxMemory > 0 ? iMaxMemory / 4 : f18422c)) { // from class: com.huawei.openalliance.ad.ppskit.utils.bj.1
            @Override // android.util.LruCache
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public int sizeOf(String str, WeakReference<Drawable> weakReference) {
                Drawable drawable;
                if (weakReference == null || (drawable = weakReference.get()) == null) {
                    return 1;
                }
                if (!(drawable instanceof BitmapDrawable)) {
                    if (drawable instanceof jk) {
                        return ((jk) drawable).c();
                    }
                    return 1;
                }
                Bitmap bitmap = ((BitmapDrawable) drawable).getBitmap();
                if (bitmap != null) {
                    return bitmap.getByteCount();
                }
                return 1;
            }
        };
    }

    public Drawable a(String str) {
        try {
            WeakReference<Drawable> weakReference = this.f18425a.get(str);
            if (weakReference != null) {
                return weakReference.get();
            }
            return null;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("get cache encounter: ", f18421b, th2);
            return null;
        }
    }

    public void a(String str, Drawable drawable) {
        try {
            this.f18425a.put(str, new WeakReference<>(drawable));
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("put cache encounter: ", f18421b, th2);
            b();
        }
    }

    public void b(String str) {
        Drawable drawable;
        if (TextUtils.isEmpty(str)) {
            return;
        }
        try {
            WeakReference<Drawable> weakReferenceRemove = this.f18425a.remove(str);
            if (weakReferenceRemove == null || (drawable = weakReferenceRemove.get()) == null) {
                return;
            }
            if (!(drawable instanceof BitmapDrawable)) {
                if (drawable instanceof jk) {
                    ((jk) drawable).d();
                }
            } else {
                Bitmap bitmap = ((BitmapDrawable) drawable).getBitmap();
                if (bitmap != null) {
                    bitmap.recycle();
                }
            }
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("get cache encounter: ", f18421b, th2);
        }
    }
}
