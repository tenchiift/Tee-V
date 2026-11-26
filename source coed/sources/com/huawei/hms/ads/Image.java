package com.huawei.hms.ads;

import android.graphics.drawable.Drawable;
import android.net.Uri;
import com.huawei.hms.ads.annotation.GlobalApi;

/* JADX INFO: loaded from: classes3.dex */
public abstract class Image {
    @GlobalApi
    public abstract Drawable getDrawable();

    @GlobalApi
    public int getHeight() {
        return -1;
    }

    @GlobalApi
    public abstract double getScale();

    @GlobalApi
    public abstract Uri getUri();

    @GlobalApi
    public int getWidth() {
        return -1;
    }
}
