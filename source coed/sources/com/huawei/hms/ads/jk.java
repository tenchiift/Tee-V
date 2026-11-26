package com.huawei.hms.ads;

import android.content.Context;
import android.os.Bundle;
import com.huawei.openalliance.ad.inter.HiAd;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.MaterialClickInfo;
import java.util.HashMap;

/* JADX INFO: loaded from: classes3.dex */
public class jk {
    private static final String Code = "TemplateActionProcessor";
    private static jk I;
    private static final byte[] V = new byte[0];
    private String B = null;
    private String C = null;
    private Context Z;

    private jk(Context context) {
        this.Z = context.getApplicationContext();
    }

    public static jk Code(Context context) {
        return V(context);
    }

    private void Code(Context context, AdContentData adContentData) {
        jg.a aVar = new jg.a();
        aVar.Code((Long) null).Code((Integer) null).V((Integer) 14).Code(com.huawei.openalliance.ad.utils.b.Code(context)).I("0,0");
        jh.Code(this.Z, adContentData, aVar.Code());
    }

    private static jk V(Context context) {
        jk jkVar;
        synchronized (V) {
            try {
                if (I == null) {
                    I = new jk(context);
                }
                jkVar = I;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return jkVar;
    }

    public void Code(AdContentData adContentData) {
        ex.V(Code, "onPrepare");
        if (HiAd.getInstance(this.Z).getExtensionActionListener() == null || adContentData == null) {
            return;
        }
        HiAd.getInstance(this.Z).getExtensionActionListener().Code(adContentData.Y());
    }

    public void Code(AdContentData adContentData, int i10) {
        if (HiAd.getInstance(this.Z).getExtensionActionListener() == null || adContentData == null) {
            return;
        }
        String str = this.C;
        if (str == null || !str.equals(adContentData.Y())) {
            ex.V(Code, "onFail");
            this.C = adContentData.Y();
            HiAd.getInstance(this.Z).getExtensionActionListener().Code(adContentData.Y(), i10);
        }
    }

    public void Code(AdContentData adContentData, Bundle bundle) {
        ex.V(Code, "onEnd");
        jh.Code(this.Z, adContentData, "easterEggEnd", Long.valueOf(bundle.getLong("startTime")), Long.valueOf(bundle.getLong("endTime")), Integer.valueOf(bundle.getInt(com.huawei.openalliance.ad.constant.bk.f.f13262i)), Integer.valueOf(bundle.getInt(com.huawei.openalliance.ad.constant.bk.f.j)));
        V(adContentData);
    }

    public void Code(AdContentData adContentData, String str) {
        ex.V(Code, "onShow");
        jg.a aVar = new jg.a();
        aVar.Code(str);
        aVar.I("0,0");
        jh.Code(this.Z, adContentData, aVar.Code(), "easterEggImp");
        if (HiAd.getInstance(this.Z).getExtensionActionListener() == null || adContentData == null) {
            return;
        }
        HiAd.getInstance(this.Z).getExtensionActionListener().I(adContentData.Y());
    }

    public boolean Code(Context context, AdContentData adContentData, Bundle bundle, String str) {
        ex.V(Code, "onClick");
        try {
            int i10 = bundle.getInt(com.huawei.openalliance.ad.constant.bk.f.f13258e);
            int i11 = bundle.getInt(com.huawei.openalliance.ad.constant.bk.f.f13259f);
            int i12 = bundle.getInt(com.huawei.openalliance.ad.constant.bk.f.f13263k);
            MaterialClickInfo materialClickInfo = (MaterialClickInfo) com.huawei.openalliance.ad.utils.aa.V(bundle.getString(com.huawei.openalliance.ad.constant.bk.c.V), MaterialClickInfo.class, new Class[0]);
            com.huawei.openalliance.ad.uriaction.q qVarCode = com.huawei.openalliance.ad.uriaction.r.Code(context, adContentData, new HashMap(0));
            if (qVarCode.Code()) {
                Code(context, adContentData);
                jh.Code(this.Z, adContentData, i10, i11, qVarCode.I(), i12, materialClickInfo, str, (int[]) null);
                if (HiAd.getInstance(this.Z).getExtensionActionListener() != null && adContentData != null) {
                    HiAd.getInstance(this.Z).getExtensionActionListener().Z(adContentData.Y());
                }
                return true;
            }
        } catch (Throwable th2) {
            ex.V(Code, "deal with click err: %s", th2.getClass().getSimpleName());
        }
        return false;
    }

    public void I(AdContentData adContentData, Bundle bundle) {
        int i10;
        try {
            i10 = bundle.getInt(com.huawei.openalliance.ad.constant.bk.f.f13265m);
        } catch (Throwable th2) {
            ex.V(Code, "get errCode err: %s", th2.getClass().getSimpleName());
            i10 = -1;
        }
        Code(adContentData, i10);
    }

    public void V(AdContentData adContentData) {
        if (HiAd.getInstance(this.Z).getExtensionActionListener() == null || adContentData == null) {
            if (adContentData != null || HiAd.getInstance(this.Z).getExtensionActionListener() == null) {
                return;
            }
            HiAd.getInstance(this.Z).getExtensionActionListener().V(null);
            return;
        }
        String str = this.B;
        if (str == null || !str.equals(adContentData.Y())) {
            ex.V(Code, "onDismiss");
            this.B = adContentData.Y();
            HiAd.getInstance(this.Z).getExtensionActionListener().V(adContentData.Y());
        }
    }

    public void V(AdContentData adContentData, Bundle bundle) {
        ex.V(Code, "onClose");
        jh.Code(this.Z, adContentData, bundle.getInt(com.huawei.openalliance.ad.constant.bk.f.f13258e), bundle.getInt(com.huawei.openalliance.ad.constant.bk.f.f13259f), "easterEggClose");
        V(adContentData);
    }
}
