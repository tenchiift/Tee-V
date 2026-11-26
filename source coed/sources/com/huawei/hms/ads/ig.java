package com.huawei.hms.ads;

import android.content.Context;
import android.os.CountDownTimer;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.MaterialClickInfo;

/* JADX INFO: loaded from: classes3.dex */
public abstract class ig extends fz implements iw {
    private CountDownTimer B;
    protected Context V;
    private boolean Z = false;
    private boolean C = false;

    /* JADX WARN: Incorrect types in method signature: (Landroid/content/Context;TV;)V */
    public ig(Context context, kc kcVar) {
        this.V = context.getApplicationContext();
        Code(kcVar);
    }

    private void I(String str) {
        if (this.Z) {
            ex.V("PPSBaseViewPresenter", str);
            return;
        }
        this.Z = true;
        C();
        Code();
    }

    @Override // com.huawei.hms.ads.iw
    public void C() {
        if (this.C) {
            ex.V("PPSBaseViewPresenter", "already reset");
        }
        this.C = true;
        if (I() != null) {
            ((kc) I()).destroyView();
        }
    }

    public void Code() {
        ex.V("PPSBaseViewPresenter", "cancelDisplayDurationCountTask");
        CountDownTimer countDownTimer = this.B;
        if (countDownTimer != null) {
            countDownTimer.cancel();
            this.B = null;
        }
    }

    @Override // com.huawei.hms.ads.iw
    public void Code(int i10) {
        ex.V("PPSBaseViewPresenter", "startDisplayDurationCountTask duration: %d", Integer.valueOf(i10));
        CountDownTimer countDownTimer = this.B;
        if (countDownTimer != null) {
            countDownTimer.cancel();
        }
        CountDownTimer countDownTimer2 = new CountDownTimer(i10, 500L) { // from class: com.huawei.hms.ads.ig.1
            @Override // android.os.CountDownTimer
            public void onFinish() {
                ((kc) ig.this.I()).I(1);
                ig.this.V();
            }

            @Override // android.os.CountDownTimer
            public void onTick(long j) {
                int iMax = Math.max(1, (int) Math.ceil((j * 1.0f) / 1000.0f));
                ex.Code("PPSBaseViewPresenter", "count down time: %d seconds: %d", Long.valueOf(j), Integer.valueOf(iMax));
                ((kc) ig.this.I()).I(iMax);
            }
        };
        this.B = countDownTimer2;
        countDownTimer2.start();
    }

    @Override // com.huawei.hms.ads.iw
    public void Code(int i10, int i11, AdContentData adContentData, Long l10, MaterialClickInfo materialClickInfo, int i12) {
        ex.V("PPSBaseViewPresenter", "onTouch");
        fs adMediator = ((kc) I()).getAdMediator();
        if (adMediator == null || !adMediator.Code(i10, i11, adContentData, l10, materialClickInfo, i12)) {
            return;
        }
        if (this.Z) {
            ex.V("PPSBaseViewPresenter", "onDoActionSucc hasShowFinish");
            return;
        }
        this.Z = true;
        C();
        Code();
    }

    @Override // com.huawei.hms.ads.iw
    public void Code(int i10, int i11, Long l10) {
        ex.V("PPSBaseViewPresenter", "skip ad - hasShowFinish: %s", Boolean.valueOf(this.Z));
        if (this.Z) {
            return;
        }
        this.Z = true;
        C();
        Code();
    }

    @Override // com.huawei.hms.ads.iw
    public void Code(AdContentData adContentData) {
        this.Code = adContentData;
        Code(com.huawei.openalliance.ad.utils.ax.Code(Long.valueOf(com.huawei.openalliance.ad.utils.w.Code())));
        if (adContentData == null) {
            ex.I("PPSBaseViewPresenter", "loadAdMaterial contentRecord is null");
            ((kc) I()).Code(-7);
        } else {
            ex.V("PPSBaseViewPresenter", "loadAdMaterial");
            V(adContentData.g());
            com.huawei.openalliance.ad.utils.e.Code(this.V, adContentData);
        }
    }

    @Override // com.huawei.hms.ads.iw
    public void Code(AdContentData adContentData, long j, int i10) {
        fs adMediator = ((kc) I()).getAdMediator();
        if (adMediator != null) {
            adMediator.Code(adContentData, j, i10);
        }
    }

    @Override // com.huawei.hms.ads.iw
    public void Code(Long l10) {
        I("onWhyThisAd hasShowFinish");
    }

    @Override // com.huawei.hms.ads.iw
    public void V() {
        ex.V("PPSBaseViewPresenter", "onDisplayTimeUp hasShowFinish: %s", Boolean.valueOf(this.Z));
        if (this.Z) {
            return;
        }
        this.Z = true;
        C();
        fs adMediator = ((kc) I()).getAdMediator();
        if (adMediator != null) {
            adMediator.j();
        }
    }

    public void V(AdContentData adContentData) {
        fs adMediator = ((kc) I()).getAdMediator();
        if (adMediator != null) {
            adMediator.Z(adContentData);
        }
    }

    @Override // com.huawei.hms.ads.iw
    public void V(Long l10) {
        I("feedback hasShowFinish");
    }

    public abstract void V(String str);
}
