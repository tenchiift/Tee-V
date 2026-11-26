package com.huawei.hms.ads;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.location.Location;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.widget.ImageView;
import com.huawei.openalliance.ad.beans.inner.AnalysisEventReport;
import com.huawei.openalliance.ad.beans.inner.SourceParam;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.utils.d;
import com.huawei.openalliance.ad.views.PPSBannerView;
import java.lang.ref.WeakReference;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class ia extends fz<jv> implements iq<jv> {
    private int B;
    private com.huawei.openalliance.ad.inter.i C;
    private RequestOptions D;
    private com.huawei.openalliance.ad.inter.data.g F;
    private Location L;
    private Context S;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private com.huawei.openalliance.ad.inter.data.s f12848a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Integer f12849b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Integer f12850c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Integer f12851d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f12852e = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f12853f;

    public static class a implements com.huawei.openalliance.ad.inter.listeners.e {
        private final WeakReference<ia> Code;

        public a(ia iaVar) {
            this.Code = new WeakReference<>(iaVar);
        }

        @Override // com.huawei.openalliance.ad.inter.listeners.e
        public void Code(final List<String> list) {
            com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.ia.a.1
                @Override // java.lang.Runnable
                public void run() {
                    ia iaVar = (ia) a.this.Code.get();
                    if (iaVar == null) {
                        ex.I("BannerPresenter", "onInValidContentIdsGot presenter is null");
                    } else {
                        ex.V("BannerPresenter", "loadAd onInValidContentIdsGot");
                        ((jv) iaVar.I()).Code(list);
                    }
                }
            });
        }
    }

    public ia(Context context, jv jvVar) {
        Code(jvVar);
        this.S = context != null ? context.getApplicationContext() : context;
    }

    private SourceParam Code(com.huawei.openalliance.ad.inter.data.k kVar) {
        if (kVar == null) {
            return null;
        }
        ec ecVarCode = ec.Code(this.S);
        SourceParam sourceParam = new SourceParam();
        sourceParam.I(kVar.Z());
        sourceParam.V(kVar.I());
        sourceParam.V(kVar.S());
        sourceParam.I(true);
        sourceParam.Code(ecVarCode == null ? 52428800 : ecVarCode.q());
        return sourceParam;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public com.huawei.openalliance.ad.inter.data.g Code(Map<String, List<com.huawei.openalliance.ad.inter.data.g>> map) {
        if (map == null) {
            return null;
        }
        Iterator<Map.Entry<String, List<com.huawei.openalliance.ad.inter.data.g>>> it = map.entrySet().iterator();
        while (it.hasNext()) {
            Iterator<com.huawei.openalliance.ad.inter.data.g> it2 = it.next().getValue().iterator();
            if (it2.hasNext()) {
                return it2.next();
            }
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(final int i10) {
        com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.ia.5
            @Override // java.lang.Runnable
            public void run() {
                ((jv) ia.this.I()).Code(i10);
                if (i10 == 499) {
                    ((jv) ia.this.I()).B();
                }
            }
        });
    }

    private void Code(com.huawei.openalliance.ad.inter.data.g gVar) {
        this.f12852e = gVar.d_();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void F() {
        com.huawei.openalliance.ad.inter.data.g gVar = this.F;
        if (gVar == null) {
            ex.I("BannerPresenter", "downLoadBitmap nativeAd is null");
            Code(499);
            return;
        }
        List<com.huawei.openalliance.ad.inter.data.k> listZ = gVar.Z();
        if (com.huawei.openalliance.ad.utils.ad.Code(listZ)) {
            ex.I("BannerPresenter", "downLoadBitmap imageInfo is null");
            Code(499);
            return;
        }
        final com.huawei.openalliance.ad.inter.data.k kVar = listZ.get(0);
        Code(this.F);
        SourceParam sourceParamCode = Code(kVar);
        sourceParamCode.Code(this.Code);
        com.huawei.openalliance.ad.utils.z.Code(this.S, sourceParamCode, this.F.L(), this.F.n(), new com.huawei.openalliance.ad.utils.am() { // from class: com.huawei.hms.ads.ia.4
            @Override // com.huawei.openalliance.ad.utils.am
            public void Code() {
                ex.I("BannerPresenter", "loadImage onFail");
                ia.this.Code(499);
            }

            @Override // com.huawei.openalliance.ad.utils.am
            public void Code(String str, final Drawable drawable) {
                if (TextUtils.equals(str, kVar.Z())) {
                    com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.ia.4.1
                        @Override // java.lang.Runnable
                        public void run() {
                            ((jv) ia.this.I()).Code(drawable, ia.this.F);
                        }
                    });
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void S() {
        com.huawei.openalliance.ad.inter.data.g gVar;
        final long jO;
        if (this.B == 1 || (gVar = this.F) == null) {
            return;
        }
        String strAq = gVar instanceof com.huawei.openalliance.ad.inter.data.m ? ((com.huawei.openalliance.ad.inter.data.m) gVar).aq() : null;
        ex.V("BannerPresenter", "setBannerRefresh: %s", strAq);
        if (TextUtils.isEmpty(strAq)) {
            return;
        }
        if ("N".equalsIgnoreCase(strAq)) {
            jO = 0;
        } else if ("Y".equalsIgnoreCase(strAq)) {
            jO = ec.Code(this.S).o();
        } else {
            try {
                jO = Long.parseLong(strAq);
            } catch (NumberFormatException e10) {
                ex.I("BannerPresenter", "parseIntOrDefault exception: ".concat(e10.getClass().getSimpleName()));
                return;
            }
        }
        com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.ia.3
            @Override // java.lang.Runnable
            public void run() {
                ((jv) ia.this.I()).Code(jO);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void V(final Context context, final ImageView imageView, final Drawable drawable) {
        com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.hms.ads.ia.7
            @Override // java.lang.Runnable
            public void run() {
                final Drawable drawableCode = com.huawei.openalliance.ad.utils.x.Code(context, drawable, 5.0f, 8.0f);
                com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.ia.7.1
                    @Override // java.lang.Runnable
                    public void run() {
                        imageView.setBackground(drawableCode);
                    }
                });
            }
        });
    }

    @Override // com.huawei.hms.ads.iq
    public boolean C() {
        return com.huawei.openalliance.ad.utils.w.Code(this.S);
    }

    @Override // com.huawei.hms.ads.iq
    public void Code(final Context context, final ImageView imageView, Drawable drawable) {
        if (this.f12852e) {
            try {
                if (drawable instanceof BitmapDrawable) {
                    imageView.setBackground(com.huawei.openalliance.ad.utils.x.Code(context, drawable, 5.0f, 8.0f));
                } else if (drawable instanceof dt) {
                    ((dt) drawable).Code(new dt.a() { // from class: com.huawei.hms.ads.ia.6
                        @Override // com.huawei.hms.ads.dt.a
                        public void Code(Bitmap bitmap) {
                            ia.this.V(context, imageView, new BitmapDrawable(context.getResources(), bitmap));
                        }
                    });
                }
            } catch (Throwable th2) {
                androidx.appcompat.widget.x.g("set banner background encounter exception: ", "BannerPresenter", th2);
            }
        }
    }

    @Override // com.huawei.hms.ads.iq
    public void Code(Location location) {
        this.L = location;
    }

    @Override // com.huawei.hms.ads.iq
    public void Code(RequestOptions requestOptions) {
        this.D = requestOptions;
    }

    @Override // com.huawei.hms.ads.iq
    public void Code(com.huawei.openalliance.ad.inter.data.m mVar) {
        this.F = mVar;
        this.Code = mVar != null ? mVar.m() : null;
    }

    @Override // com.huawei.hms.ads.iq
    public void Code(com.huawei.openalliance.ad.inter.data.s sVar) {
        this.f12848a = sVar;
    }

    @Override // com.huawei.hms.ads.iq
    public void Code(Integer num) {
        this.f12849b = num;
    }

    @Override // com.huawei.hms.ads.iq
    public void Code(String str, int i10, List<String> list, int i11) {
        if (str == null || str.isEmpty()) {
            ex.I("BannerPresenter", "adId is null or empty when load ad");
            com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.ia.1
                @Override // java.lang.Runnable
                public void run() {
                    ((jv) ia.this.I()).Code(702);
                }
            });
            return;
        }
        ex.Code("BannerPresenter", "loadAd ,adId:%s", str);
        this.B = i11;
        com.huawei.openalliance.ad.inter.m mVar = new com.huawei.openalliance.ad.inter.m(this.S, new String[]{str}, i10, list);
        this.C = mVar;
        if (mVar instanceof com.huawei.openalliance.ad.inter.m) {
            mVar.Code(this.L);
            ((com.huawei.openalliance.ad.inter.m) this.C).Z(Integer.valueOf(this.B));
        }
        this.C.Code(cj.Code(this.D));
        this.C.Code(this.f12849b);
        com.huawei.openalliance.ad.inter.data.b bannerSize = (I() == null || !(I() instanceof PPSBannerView)) ? null : ((PPSBannerView) I()).getBannerSize();
        if (bannerSize != null) {
            this.C.V(Integer.valueOf(bannerSize.I()));
            this.C.I(Integer.valueOf(bannerSize.Z()));
        } else {
            this.C.V(this.f12850c);
            this.C.I(this.f12851d);
        }
        String str2 = this.f12853f;
        if (str2 != null) {
            this.C.Z(str2);
        }
        com.huawei.openalliance.ad.inter.data.s sVar = this.f12848a;
        if (sVar != null) {
            this.C.Code(sVar.Code());
            this.C.Code(this.f12848a.V());
            this.C.V(this.f12848a.I());
            this.C.I(this.f12848a.Z());
        }
        this.C.Code(new com.huawei.openalliance.ad.inter.listeners.n() { // from class: com.huawei.hms.ads.ia.2
            @Override // com.huawei.openalliance.ad.inter.listeners.n
            public void Code(final int i12) {
                ex.Code("BannerPresenter", "loadAd onAdFailed");
                com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.ia.2.2
                    @Override // java.lang.Runnable
                    public void run() {
                        ((jv) ia.this.I()).Code(i12);
                    }
                });
            }

            @Override // com.huawei.openalliance.ad.inter.listeners.n
            public void Code(Map<String, List<com.huawei.openalliance.ad.inter.data.g>> map) {
                ex.Code("BannerPresenter", "loadAd onAdsLoaded");
                ia iaVar = ia.this;
                iaVar.F = iaVar.Code(map);
                com.huawei.openalliance.ad.utils.g.V(new Runnable() { // from class: com.huawei.hms.ads.ia.2.1
                    @Override // java.lang.Runnable
                    public void run() {
                        ia.this.F();
                    }
                });
                ia.this.S();
            }
        });
        this.C.Code(new a(this));
        this.C.Code(com.huawei.openalliance.ad.utils.m.I(this.S), null, false);
    }

    @Override // com.huawei.hms.ads.iq
    public void Code(String str, com.huawei.openalliance.ad.inter.data.g gVar, long j) {
        if (gVar instanceof com.huawei.openalliance.ad.inter.data.m) {
            AdContentData adContentDataM = ((com.huawei.openalliance.ad.inter.data.m) gVar).m();
            AnalysisEventReport analysisEventReport = new AnalysisEventReport();
            analysisEventReport.V(str);
            analysisEventReport.Code(adContentDataM);
            analysisEventReport.Code(j);
            if (adContentDataM != null) {
                analysisEventReport.S(adContentDataM.aD());
                analysisEventReport.F(adContentDataM.D());
                analysisEventReport.C(adContentDataM.L());
                analysisEventReport.I(adContentDataM.aE());
            }
            com.huawei.openalliance.ad.ipc.g.V(this.S).Code(com.huawei.openalliance.ad.ppskit.ez.F, com.huawei.openalliance.ad.utils.aa.V(analysisEventReport), null, null);
        }
    }

    @Override // com.huawei.hms.ads.iq
    public boolean Code(com.huawei.openalliance.ad.inter.data.b bVar, float f10) {
        if (!(I() instanceof PPSBannerView)) {
            return false;
        }
        PPSBannerView pPSBannerView = (PPSBannerView) I();
        Context applicationContext = pPSBannerView.getContext().getApplicationContext();
        int width = pPSBannerView.getWidth();
        int height = pPSBannerView.getHeight();
        if (ex.Code()) {
            ex.Code("BannerPresenter", "banner view width: %s, height: %s", Integer.valueOf(width), Integer.valueOf(height));
        }
        DisplayMetrics displayMetricsC = d.C(this.S);
        if (width > displayMetricsC.widthPixels || height > displayMetricsC.heightPixels) {
            ex.I("BannerPresenter", "Ad view is off screen");
            return false;
        }
        int iCode = bVar.Code();
        int iV = bVar.V();
        float f11 = iCode - width;
        float f12 = iCode;
        float f13 = iV - height;
        float f14 = iV;
        boolean z10 = f11 / f12 < f10 && f13 / f14 < f10;
        if (!z10) {
            float fA = d.a(applicationContext);
            if (fA > 0.0f) {
                ex.I("BannerPresenter", "Not enough space to show ad. Needs %s×%s dp, but only has %s×%s dp", Integer.valueOf(Math.round(f12 / fA)), Integer.valueOf(Math.round(f14 / fA)), Integer.valueOf(Math.round(width / fA)), Integer.valueOf(Math.round(height / fA)));
            }
        }
        return z10;
    }

    @Override // com.huawei.hms.ads.iq
    public void I(Integer num) {
        this.f12851d = num;
    }

    @Override // com.huawei.hms.ads.iq
    public void V(Integer num) {
        this.f12850c = num;
    }

    @Override // com.huawei.hms.ads.iq
    public void V(String str) {
        this.f12853f = str;
    }
}
