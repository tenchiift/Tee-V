package com.huawei.openalliance.ad.ppskit.linked.view;

import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.widget.ImageView;
import com.huawei.openalliance.ad.ppskit.inter.data.ImageInfo;
import com.huawei.openalliance.ad.ppskit.inter.data.VideoInfo;
import com.huawei.openalliance.ad.ppskit.ll;
import com.huawei.openalliance.ad.ppskit.lm;
import com.huawei.openalliance.ad.ppskit.nz;
import com.huawei.openalliance.ad.ppskit.views.VideoView;

/* JADX INFO: loaded from: classes3.dex */
public interface b extends nz {
    void a();

    void a(ImageInfo imageInfo, Bitmap bitmap);

    void a(ImageInfo imageInfo, Drawable drawable);

    void a(VideoInfo videoInfo, boolean z10);

    void a(String str);

    LinkedAppDetailView b();

    VideoView c();

    LinkedNativeViewControlPanel d();

    void e();

    lm getLinkedNativeAd();

    ImageView getPreviewImageView();

    void setLinkedLandView(a aVar);

    void setLinkedNativeAd(ll llVar);
}
