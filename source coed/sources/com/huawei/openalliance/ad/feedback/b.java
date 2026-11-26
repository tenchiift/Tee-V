package com.huawei.openalliance.ad.feedback;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.FeedbackInfo;
import com.huawei.openalliance.ad.utils.ad;
import com.huawei.openalliance.ad.utils.bb;
import com.huawei.openalliance.ad.utils.w;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class b {
    private List<FeedbackInfo> B;
    private FeedbackInfo C;
    private AdContentData I;
    private Context S;
    private d V;
    private List<FeedbackInfo> Z;

    public b(FeedbackView feedbackView) {
        this.V = feedbackView;
    }

    public boolean B() {
        AdContentData adContentData = this.I;
        if (adContentData != null) {
            return adContentData.aP();
        }
        return false;
    }

    public String C() {
        AdContentData adContentData = this.I;
        return adContentData != null ? adContentData.aO() : "";
    }

    public List<FeedbackInfo> Code() {
        return this.Z;
    }

    public void Code(Context context, AdContentData adContentData) {
        List<FeedbackInfo> list;
        this.S = context;
        if (adContentData == null || ad.Code(adContentData.aB())) {
            return;
        }
        this.I = adContentData;
        List<FeedbackInfo> listAB = adContentData.aB();
        this.B = new ArrayList();
        this.Z = new ArrayList();
        for (FeedbackInfo feedbackInfo : listAB) {
            if (feedbackInfo != null) {
                int iV = feedbackInfo.V();
                if (iV == 1) {
                    list = this.B;
                } else if (iV == 2) {
                    list = this.Z;
                } else if (iV != 3) {
                    ex.Code("FeedbackPresenter", "invalid feedback type");
                } else {
                    this.C = feedbackInfo;
                }
                list.add(feedbackInfo);
            }
        }
        this.V.Code();
    }

    public boolean Code(Context context) {
        AdContentData adContentData = this.I;
        if (adContentData == null) {
            return false;
        }
        return w.Code(context, adContentData);
    }

    public FeedbackInfo I() {
        return this.C;
    }

    public List<FeedbackInfo> V() {
        return this.B;
    }

    public boolean Z() {
        ex.V("FeedbackPresenter", "click complain");
        if (this.C == null || this.S == null || this.I == null) {
            return false;
        }
        try {
            Intent intent = new Intent();
            intent.putExtra("package_name", this.S.getPackageName());
            intent.putExtra("slotid", this.I.D());
            intent.putExtra("content_id", this.I.L());
            intent.putExtra("apiVer", this.I.aE());
            intent.putExtra("complainH5Title", this.C.Code());
            intent.setAction(com.huawei.openalliance.ad.constant.w.cN);
            intent.setPackage(w.Z(this.S));
            if (!(this.S instanceof Activity)) {
                intent.addFlags(268435456);
            }
            bb.Code(this.S, intent);
        } catch (Throwable th2) {
            ex.I("FeedbackPresenter", "start ac failed: %s", th2.getClass().getSimpleName());
        }
        return true;
    }
}
