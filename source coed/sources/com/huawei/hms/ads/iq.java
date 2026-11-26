package com.huawei.hms.ads;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.location.Location;
import android.widget.ImageView;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public interface iq {
    boolean C();

    void Code(Context context, ImageView imageView, Drawable drawable);

    void Code(Location location);

    void Code(RequestOptions requestOptions);

    void Code(com.huawei.openalliance.ad.inter.data.m mVar);

    void Code(com.huawei.openalliance.ad.inter.data.s sVar);

    void Code(Integer num);

    void Code(String str, int i10, List<String> list, int i11);

    void Code(String str, com.huawei.openalliance.ad.inter.data.g gVar, long j);

    boolean Code(com.huawei.openalliance.ad.inter.data.b bVar, float f10);

    void I(Integer num);

    void V(Integer num);

    void V(String str);
}
