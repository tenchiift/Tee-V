package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.inter.data.ImageInfo;
import com.huawei.openalliance.ad.ppskit.inter.data.VideoInfo;
import com.huawei.openalliance.ad.ppskit.linked.view.b;
import com.huawei.openalliance.ad.ppskit.sourcefetch.SourceParam;
import com.huawei.openalliance.ad.ppskit.utils.ch;
import com.huawei.openalliance.ad.ppskit.utils.dn;

/* JADX INFO: loaded from: classes3.dex */
public class ln extends nx implements lo {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f16719b = "NativeVideoP";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Context f16720c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private AdContentData f16721d;

    public ln(Context context, b bVar) {
        a(bVar);
        this.f16720c = context;
    }

    private void b(final ImageInfo imageInfo) {
        String strI;
        String strH;
        if (imageInfo == null) {
            return;
        }
        SourceParam sourceParam = new SourceParam();
        sourceParam.c(imageInfo.getUrl());
        sourceParam.a(52428800L);
        sourceParam.b(imageInfo.getSha256());
        sourceParam.b(imageInfo.isCheckSha256());
        sourceParam.c(true);
        AdContentData adContentData = this.f16721d;
        if (adContentData != null) {
            strI = adContentData.i();
            strH = this.f16721d.h();
        } else {
            strI = null;
            strH = null;
        }
        com.huawei.openalliance.ad.ppskit.utils.bk.a(this.f16720c, sourceParam, strI, strH, new ch() { // from class: com.huawei.openalliance.ad.ppskit.ln.2
            @Override // com.huawei.openalliance.ad.ppskit.utils.ch
            public void a() {
                lw.c(ln.f16719b, "cover image load fail");
            }

            @Override // com.huawei.openalliance.ad.ppskit.utils.ch
            public void a(String str, final Drawable drawable) {
                ImageInfo imageInfo2 = imageInfo;
                if (imageInfo2 == null || !TextUtils.equals(str, imageInfo2.getUrl())) {
                    return;
                }
                dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ln.2.1
                    @Override // java.lang.Runnable
                    public void run() {
                        ((b) ln.this.f()).a(imageInfo, drawable);
                    }
                });
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.lo
    public void a() {
        th.d(this.f16720c, this.f17192a);
    }

    @Override // com.huawei.openalliance.ad.ppskit.nx
    public void a(long j) {
        AdContentData adContentData = this.f16721d;
        if (adContentData != null) {
            adContentData.e(j);
        }
        ContentRecord contentRecord = this.f17192a;
        if (contentRecord != null) {
            contentRecord.g(j);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.lo
    public void a(long j, long j10, long j11) {
        long j12 = 0;
        if (j == 0 || j >= j11) {
            return;
        }
        long j13 = j11 - j;
        if (j10 != 0 && j10 < j11) {
            j12 = j11 - j10;
        }
        an.a(this.f16720c, this.f17192a, j13, j12);
    }

    @Override // com.huawei.openalliance.ad.ppskit.lo
    public void a(long j, long j10, long j11, long j12) {
        th.c(this.f16720c, this.f17192a, j, j10, (int) j11, (int) j12);
    }

    @Override // com.huawei.openalliance.ad.ppskit.lo
    public void a(ImageInfo imageInfo) {
        lw.c(f16719b, "checkPreviewImageHashAndLoad " + imageInfo);
        if (imageInfo == null) {
            return;
        }
        b(imageInfo);
    }

    @Override // com.huawei.openalliance.ad.ppskit.lo
    public void a(final VideoInfo videoInfo) {
        if (videoInfo == null) {
            return;
        }
        final boolean zB = videoInfo.b(this.f16720c);
        final String videoDownloadUrl = videoInfo.getVideoDownloadUrl();
        lw.a(f16719b, videoDownloadUrl);
        if (videoDownloadUrl.startsWith(com.huawei.openalliance.ad.ppskit.constant.et.f14877g)) {
            lw.a(f16719b, "video has cached: %s", videoDownloadUrl);
            ((b) f()).a(videoInfo, zB);
        } else {
            lw.a(f16719b, "videoUrl: %s, check if video cached.", videoDownloadUrl);
            com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ln.1
                @Override // java.lang.Runnable
                public void run() {
                    String strB = ip.b(videoDownloadUrl);
                    if (!com.huawei.openalliance.ad.ppskit.utils.ao.b(ln.this.f16720c, im.a(ln.this.f16720c, com.huawei.openalliance.ad.ppskit.constant.aw.hr).c(ln.this.f16720c, strB))) {
                        lw.a(ln.f16719b, "video not cached, play from net.");
                        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ln.1.2
                            @Override // java.lang.Runnable
                            public void run() {
                                b bVar = (b) ln.this.f();
                                AnonymousClass1 anonymousClass1 = AnonymousClass1.this;
                                bVar.a(videoInfo, zB);
                            }
                        });
                        return;
                    }
                    if (lw.a()) {
                        lw.a(ln.f16719b, "video has cached: %s", strB);
                    }
                    videoInfo.a(strB);
                    final boolean zB2 = videoInfo.b(ln.this.f16720c);
                    dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ln.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            ((b) ln.this.f()).a(videoInfo, zB2);
                        }
                    });
                }
            });
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.lo
    public void a(ll llVar) {
        if (llVar == null) {
            this.f16721d = null;
        } else {
            this.f16721d = llVar.o();
            this.f17192a = llVar.a();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.lo
    public void a(String str) {
        AdContentData adContentData = this.f16721d;
        if (adContentData != null) {
            adContentData.d(str);
        }
        ContentRecord contentRecord = this.f17192a;
        if (contentRecord != null) {
            contentRecord.c(str);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.lo
    public void a(boolean z10) {
        th.a(this.f16720c, this.f17192a, z10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.lo
    public void b() {
        th.g(this.f16720c, this.f17192a);
    }

    @Override // com.huawei.openalliance.ad.ppskit.lo
    public void b(long j, long j10, long j11, long j12) {
        th.b(this.f16720c, this.f17192a, j, j10, (int) j11, (int) j12);
    }

    @Override // com.huawei.openalliance.ad.ppskit.lo
    public void c() {
        th.c(this.f16720c, this.f17192a);
    }

    @Override // com.huawei.openalliance.ad.ppskit.lo
    public void c(long j, long j10, long j11, long j12) {
        th.a(this.f16720c, this.f17192a, j, j10, (int) j11, (int) j12);
    }

    @Override // com.huawei.openalliance.ad.ppskit.lo
    public void d() {
        th.e(this.f16720c, this.f17192a);
    }

    @Override // com.huawei.openalliance.ad.ppskit.lo
    public void e() {
        th.f(this.f16720c, this.f17192a);
    }
}
