package com.applovin.impl.sdk.nativeAd;

import android.graphics.BitmapFactory;
import android.net.Uri;
import android.text.TextUtils;
import com.applovin.impl.h2;
import com.applovin.impl.k5;
import com.applovin.impl.sdk.l;
import com.applovin.impl.sdk.p;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.util.Collections;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public class a extends k5 {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final AppLovinNativeAdImpl f8426g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final InterfaceC0077a f8427h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final String f8428i;

    /* JADX INFO: renamed from: com.applovin.impl.sdk.nativeAd.a$a, reason: collision with other inner class name */
    public interface InterfaceC0077a {
        void a(AppLovinNativeAdImpl appLovinNativeAdImpl);
    }

    public a(AppLovinNativeAdImpl appLovinNativeAdImpl, l lVar, InterfaceC0077a interfaceC0077a) {
        super("TaskCacheNativeAd", lVar);
        this.f8428i = UUID.randomUUID().toString();
        this.f8426g = appLovinNativeAdImpl;
        this.f8427h = interfaceC0077a;
    }

    private float a(Uri uri) {
        File file = new File(uri.getPath());
        if (!file.exists()) {
            return -1.0f;
        }
        try {
            FileInputStream fileInputStream = new FileInputStream(file);
            try {
                BitmapFactory.Options options = new BitmapFactory.Options();
                options.inJustDecodeBounds = true;
                BitmapFactory.decodeStream(fileInputStream, null, options);
                int i10 = options.outWidth;
                int i11 = options.outHeight;
                if (i10 <= 0 || i11 <= 0) {
                    fileInputStream.close();
                    return -1.0f;
                }
                float f10 = i10 / i11;
                fileInputStream.close();
                return f10;
            } catch (Throwable th2) {
                try {
                    fileInputStream.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        } catch (IOException e10) {
            if (p.a()) {
                this.f7031c.a(this.f7030b, "Failed to calculate aspect ratio", e10);
            }
        }
    }

    private Uri b(Uri uri) {
        if (uri == null) {
            return null;
        }
        if (p.a()) {
            this.f7031c.a(this.f7030b, "Attempting to cache resource: " + uri);
        }
        String strA = this.f7029a.I().a(a(), uri.toString(), this.f8426g.getCachePrefix(), Collections.EMPTY_LIST, false, false, 1, this.f8428i, h2.a(this.f8426g));
        if (TextUtils.isEmpty(strA)) {
            if (p.a()) {
                this.f7031c.b(this.f7030b, "Unable to cache resource for uri: " + uri);
            }
            return null;
        }
        File fileA = this.f7029a.I().a(strA, a());
        if (fileA != null) {
            Uri uriFromFile = Uri.fromFile(fileA);
            if (uriFromFile != null) {
                return uriFromFile;
            }
            if (p.a()) {
                this.f7031c.b(this.f7030b, "Unable to extract Uri from image file");
            }
            return null;
        }
        if (p.a()) {
            this.f7031c.b(this.f7030b, "Unable to retrieve File from cached image filename = " + strA);
        }
        return null;
    }

    @Override // java.lang.Runnable
    public void run() {
        if (p.a()) {
            this.f7031c.a(this.f7030b, "Begin caching ad #" + this.f8426g.getAdIdNumber() + "...");
        }
        Uri uriB = b(this.f8426g.getIconUri());
        if (uriB != null) {
            this.f8426g.setIconUri(uriB);
        }
        Uri uriB2 = b(this.f8426g.getMainImageUri());
        if (uriB2 != null) {
            this.f8426g.setMainImageUri(uriB2);
            float fA = a(uriB2);
            if (fA > 0.0f) {
                this.f8426g.setMainImageAspectRatio(fA);
            }
        }
        Uri uriB3 = b(this.f8426g.getPrivacyIconUri());
        if (uriB3 != null) {
            this.f8426g.setPrivacyIconUri(uriB3);
        }
        if (p.a()) {
            this.f7031c.a(this.f7030b, "Finished caching ad #" + this.f8426g.getAdIdNumber());
        }
        this.f8427h.a(this.f8426g);
    }
}
