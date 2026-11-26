package com.huawei.hms.ads;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.View;
import com.huawei.hms.ads.dynamic.IObjectWrapper;
import com.huawei.hms.ads.dynamic.ObjectWrapper;
import com.huawei.hms.ads.template.downloadbuttonstyle.RemoteButtonStyleAttr;
import com.huawei.hms.ads.template.downloadbuttonstyle.d;
import com.huawei.hms.ads.uiengine.IPPSUiEngineCallback;
import com.huawei.hms.ads.uiengine.c;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.views.PPSNativeView;
import java.lang.ref.WeakReference;
import java.util.concurrent.Callable;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class cf extends c.b {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private Context f12699m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private WeakReference<Context> f12700n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private WeakReference<PPSNativeView> f12701o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private AdContentData f12702p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private com.huawei.openalliance.ad.inter.data.m f12703q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private IPPSUiEngineCallback f12704r;

    public cf(Context context, PPSNativeView pPSNativeView, com.huawei.openalliance.ad.inter.data.m mVar) {
        this.f12699m = context.getApplicationContext();
        this.f12700n = new WeakReference<>(context);
        this.f12701o = new WeakReference<>(pPSNativeView);
        this.f12703q = mVar;
        this.f12702p = mVar != null ? mVar.m() : null;
    }

    private RemoteButtonStyleAttr Code(Bundle bundle) {
        RemoteButtonStyleAttr remoteButtonStyleAttr = (RemoteButtonStyleAttr) com.huawei.openalliance.ad.utils.aa.V(bundle.getString(com.huawei.openalliance.ad.constant.bk.a.V), RemoteButtonStyleAttr.class, new Class[0]);
        if (remoteButtonStyleAttr != null) {
            IObjectWrapper binder = bundle.getBinder(com.huawei.openalliance.ad.constant.bk.a.I);
            if (binder != null) {
                remoteButtonStyleAttr.Code((Drawable) ObjectWrapper.unwrap(binder));
            }
            IObjectWrapper binder2 = bundle.getBinder(com.huawei.openalliance.ad.constant.bk.a.Z);
            if (binder2 != null) {
                remoteButtonStyleAttr.V((Drawable) ObjectWrapper.unwrap(binder2));
            }
            IObjectWrapper binder3 = bundle.getBinder(com.huawei.openalliance.ad.constant.bk.a.B);
            if (binder3 != null) {
                remoteButtonStyleAttr.I((Drawable) ObjectWrapper.unwrap(binder3));
            }
            IObjectWrapper binder4 = bundle.getBinder(com.huawei.openalliance.ad.constant.bk.a.C);
            if (binder4 != null) {
                remoteButtonStyleAttr.Z((Drawable) ObjectWrapper.unwrap(binder4));
            }
            IObjectWrapper binder5 = bundle.getBinder(com.huawei.openalliance.ad.constant.bk.a.S);
            if (binder5 != null) {
                remoteButtonStyleAttr.B((Drawable) ObjectWrapper.unwrap(binder5));
            }
            IObjectWrapper binder6 = bundle.getBinder(com.huawei.openalliance.ad.constant.bk.a.F);
            if (binder6 != null) {
                remoteButtonStyleAttr.C((Drawable) ObjectWrapper.unwrap(binder6));
            }
            IObjectWrapper binder7 = bundle.getBinder(com.huawei.openalliance.ad.constant.bk.a.D);
            if (binder7 != null) {
                remoteButtonStyleAttr.S((Drawable) ObjectWrapper.unwrap(binder7));
            }
            IObjectWrapper binder8 = bundle.getBinder(com.huawei.openalliance.ad.constant.bk.a.L);
            if (binder8 != null) {
                remoteButtonStyleAttr.F((Drawable) ObjectWrapper.unwrap(binder8));
            }
        }
        return remoteButtonStyleAttr;
    }

    private com.huawei.hms.ads.template.downloadbuttonstyle.a Code(int i10, com.huawei.openalliance.ad.views.AppDownloadButton appDownloadButton, RemoteButtonStyleAttr remoteButtonStyleAttr) {
        ex.Code("NativeProxy", "btnStyle: %s", Integer.valueOf(i10));
        if (1 == i10) {
            return new d(this.f12699m, appDownloadButton);
        }
        if (2 == i10) {
            return new com.huawei.hms.ads.template.downloadbuttonstyle.c(this.f12699m, appDownloadButton);
        }
        return 3 == i10 ? new com.huawei.hms.ads.template.downloadbuttonstyle.e(this.f12699m, appDownloadButton, remoteButtonStyleAttr) : new com.huawei.hms.ads.template.downloadbuttonstyle.b(this.f12699m, appDownloadButton);
    }

    private void Code(IObjectWrapper iObjectWrapper, String str, int i10, RemoteButtonStyleAttr remoteButtonStyleAttr) {
        if (iObjectWrapper != null) {
            View view = (View) ObjectWrapper.unwrap(iObjectWrapper);
            if (view instanceof com.huawei.openalliance.ad.views.AppDownloadButton) {
                ex.V("NativeProxy", "registerDownloadBtn");
                final com.huawei.openalliance.ad.views.AppDownloadButton appDownloadButton = (com.huawei.openalliance.ad.views.AppDownloadButton) view;
                final PPSNativeView pPSNativeView = this.f12701o.get();
                com.huawei.hms.ads.template.downloadbuttonstyle.a aVarCode = Code(i10, appDownloadButton, remoteButtonStyleAttr);
                if (pPSNativeView != null) {
                    if (Z()) {
                        if (!pPSNativeView.Code((js) appDownloadButton)) {
                            view.setVisibility(8);
                            return;
                        }
                        ex.Code("NativeProxy", "register succ");
                        if (V(str)) {
                            appDownloadButton.setAfDlBtnText(str);
                        }
                        appDownloadButton.setNeedAppendProgress(true);
                        aVarCode.Code(this.f12699m);
                    } else if (this.f12703q.j_() == 0) {
                        view.setVisibility(8);
                        return;
                    } else {
                        ex.Code("NativeProxy", "show btn");
                        appDownloadButton.Code(new View.OnClickListener() { // from class: com.huawei.hms.ads.cf.2
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view2) {
                                PPSNativeView pPSNativeView2 = pPSNativeView;
                                if (pPSNativeView2 != null) {
                                    pPSNativeView2.Code(appDownloadButton, 1);
                                }
                            }
                        });
                        aVarCode.Code(str);
                    }
                    appDownloadButton.I();
                }
            }
        }
    }

    private boolean V(String str) {
        if (this.f12703q.w() != null) {
            return (this.f12703q.j_() == 4 || this.f12703q.j_() == 8) && !TextUtils.isEmpty(str);
        }
        return false;
    }

    private boolean Z() {
        return this.f12703q.j_() == 2 || this.f12703q.j_() == 5 || this.f12703q.j_() == 4 || this.f12703q.j_() == 8;
    }

    @Override // com.huawei.hms.ads.uiengine.c
    public void Code(int i10) {
        com.huawei.openalliance.ad.inter.data.m mVar = this.f12703q;
        if (mVar == null || mVar.w() == null) {
            return;
        }
        if (i10 == 0) {
            ex.V("NativeProxy", " decouple's AIDL: onAdClickSixElementsBtn: DESC");
            Context context = this.f12700n.get();
            if (context == null) {
                ex.V("NativeProxy", "jump context is null.");
                return;
            } else {
                this.f12703q.V(context);
                return;
            }
        }
        if (i10 == 1) {
            ex.V("NativeProxy", " decouple's AIDL: onAdClickSixElementsBtn: Privacy");
            this.f12703q.w().Code(this.f12699m);
        } else {
            if (i10 != 2) {
                return;
            }
            ex.V("NativeProxy", " decouple's AIDL: onAdClickSixElementsBtn: Permission");
            if (!TextUtils.isEmpty(this.f12703q.w().r())) {
                this.f12703q.w().V(this.f12699m);
                return;
            }
            PPSNativeView pPSNativeView = this.f12701o.get();
            if (pPSNativeView != null) {
                com.huawei.openalliance.ad.download.app.j.Code(pPSNativeView.getContext(), this.f12703q.w());
            }
        }
    }

    public void Code(long j) {
        ex.Code("NativeProxy", "updateStartShowTime: %s", Long.valueOf(j));
        com.huawei.openalliance.ad.inter.data.m mVar = this.f12703q;
        if (mVar != null) {
            mVar.Code(j);
        }
        AdContentData adContentData = this.f12702p;
        if (adContentData == null) {
            return;
        }
        adContentData.Z(j);
    }

    @Override // com.huawei.hms.ads.uiengine.c
    public void Code(long j, long j10) {
        cz.Code(this.f12699m, this.f12702p, j, j10);
    }

    @Override // com.huawei.hms.ads.uiengine.c
    public void Code(IObjectWrapper iObjectWrapper) {
        if (iObjectWrapper != null) {
            View view = (View) ObjectWrapper.unwrap(iObjectWrapper);
            PPSNativeView pPSNativeView = this.f12701o.get();
            if (view == null || pPSNativeView == null) {
                return;
            }
            pPSNativeView.showFeedback(view);
        }
    }

    @Override // com.huawei.hms.ads.uiengine.c
    public void Code(IObjectWrapper iObjectWrapper, int i10) {
        if (iObjectWrapper != null) {
            View view = (View) ObjectWrapper.unwrap(iObjectWrapper);
            PPSNativeView pPSNativeView = this.f12701o.get();
            if (pPSNativeView != null) {
                pPSNativeView.Code(view, i10);
            }
        }
    }

    @Override // com.huawei.hms.ads.uiengine.c
    public void Code(IObjectWrapper iObjectWrapper, Bundle bundle) {
        if (iObjectWrapper != null) {
            View view = (View) ObjectWrapper.unwrap(iObjectWrapper);
            PPSNativeView pPSNativeView = this.f12701o.get();
            int i10 = bundle.getInt(com.huawei.openalliance.ad.constant.bk.c.Code);
            MaterialClickInfo materialClickInfo = (MaterialClickInfo) com.huawei.openalliance.ad.utils.aa.V(bundle.getString(com.huawei.openalliance.ad.constant.bk.c.V), MaterialClickInfo.class, new Class[0]);
            if (pPSNativeView != null) {
                pPSNativeView.setMaterialClickInfo(materialClickInfo);
                pPSNativeView.Code(view, i10);
            }
        }
    }

    @Override // com.huawei.hms.ads.uiengine.c
    public void Code(IObjectWrapper iObjectWrapper, String str) {
        Code(iObjectWrapper, str, 0, null);
    }

    @Override // com.huawei.hms.ads.uiengine.c
    public void Code(IObjectWrapper iObjectWrapper, String str, Bundle bundle) {
        int i10 = bundle.getInt(com.huawei.openalliance.ad.constant.bk.a.Code);
        if (3 == i10) {
            RemoteButtonStyleAttr remoteButtonStyleAttrCode = Code(bundle);
            if (remoteButtonStyleAttrCode != null) {
                Code(iObjectWrapper, str, i10, remoteButtonStyleAttrCode);
                return;
            }
            i10 = 2;
        }
        Code(iObjectWrapper, str, i10, null);
    }

    @Override // com.huawei.hms.ads.uiengine.c
    public void Code(IPPSUiEngineCallback iPPSUiEngineCallback) {
        this.f12704r = iPPSUiEngineCallback;
    }

    public void Code(String str) {
        ex.Code("NativeProxy", "updateContent: %s", str);
        com.huawei.openalliance.ad.inter.data.m mVar = this.f12703q;
        if (mVar != null) {
            mVar.B(str);
        }
        AdContentData adContentData = this.f12702p;
        if (adContentData == null) {
            return;
        }
        adContentData.I(str);
    }

    @Override // com.huawei.hms.ads.uiengine.c
    public void Code(String str, int i10) {
        PPSNativeView pPSNativeView = this.f12701o.get();
        if (!"interactImp".equals(str)) {
            if (pPSNativeView != null) {
                pPSNativeView.Code(Integer.valueOf(i10), false);
                return;
            }
            return;
        }
        jg.a aVar = new jg.a();
        aVar.V(Integer.valueOf(i10));
        String strCode = com.huawei.openalliance.ad.utils.bb.Code((gb) pPSNativeView);
        com.huawei.openalliance.ad.inter.data.m mVar = this.f12703q;
        if (mVar != null) {
            ex.Code("NativeProxy", "slotId: %s, contentId: %s, slot pos: %s", mVar.n(), this.f12703q.L(), strCode);
        }
        if (!com.huawei.openalliance.ad.utils.ax.Code(strCode)) {
            aVar.I(strCode);
        }
        if (pPSNativeView != null) {
            aVar.Code(com.huawei.openalliance.ad.utils.b.Code(pPSNativeView));
        }
        jh.Code(this.f12699m, this.f12702p, aVar.Code(), "interactImp");
    }

    @Override // com.huawei.hms.ads.uiengine.c
    public void Code(String str, long j, long j10, int i10, int i11) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        str.getClass();
        switch (str) {
            case "playPause":
                jh.Code(this.f12699m, this.f12702p, "playPause", Long.valueOf(j), Long.valueOf(j10), Integer.valueOf(i10), Integer.valueOf(i11));
                break;
            case "playStart":
                jh.Code(this.f12699m, this.f12702p, "playStart", (Long) null, (Long) null, (Integer) null, (Integer) null);
                break;
            case "playEnd":
                jh.Code(this.f12699m, this.f12702p, "playEnd", Long.valueOf(j), Long.valueOf(j10), Integer.valueOf(i10), Integer.valueOf(i11));
                break;
            case "playResume":
                jh.Code(this.f12699m, this.f12702p, "playResume", (Long) null, (Long) null, (Integer) null, (Integer) null);
                break;
        }
    }

    public void Code(String str, Bundle bundle) {
        if (this.f12704r == null) {
            ex.I("NativeProxy", "on call back, call back is null");
            return;
        }
        ex.V("NativeProxy", "onCallback, method: %s", str);
        try {
            this.f12704r.onCallResult(str, bundle);
        } catch (Throwable th2) {
            ex.I("NativeProxy", "onCallback ex: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.hms.ads.uiengine.c
    public void Code(boolean z10) {
        jh.Code(this.f12699m, this.f12702p, z10);
    }

    @Override // com.huawei.hms.ads.uiengine.c
    public boolean Code() {
        return this.f12703q.aa();
    }

    @Override // com.huawei.hms.ads.uiengine.c
    public void V(String str, long j, long j10, int i10, int i11) {
        jh.Code(this.f12699m, this.f12702p, "interactEnd", Long.valueOf(j), Long.valueOf(j10), Integer.valueOf(i10), Integer.valueOf(i11), str);
    }

    @Override // com.huawei.hms.ads.uiengine.c
    public boolean V() {
        try {
            Boolean bool = (Boolean) com.huawei.openalliance.ad.utils.az.Code(new Callable<Boolean>() { // from class: com.huawei.hms.ads.cf.1
                @Override // java.util.concurrent.Callable
                /* JADX INFO: renamed from: Code, reason: merged with bridge method [inline-methods] */
                public Boolean call() {
                    if (cf.this.f12702p == null) {
                        return Boolean.FALSE;
                    }
                    JSONObject jSONObject = new JSONObject();
                    try {
                        jSONObject.put("apiVer", cf.this.f12702p.aE());
                        jSONObject.put("content_id", cf.this.f12702p.L());
                        jSONObject.put("templateId", cf.this.f12702p.aD());
                        jSONObject.put("slotid", cf.this.f12702p.D());
                    } catch (Throwable th2) {
                        ex.V("NativeProxy", "construct json err: %s", th2.getClass().getSimpleName());
                    }
                    return Boolean.valueOf(Boolean.TRUE.toString().equals(com.huawei.openalliance.ad.ipc.b.Code(cf.this.f12699m).Code("downTContent", jSONObject.toString(), String.class).getData()));
                }
            }, Boolean.FALSE);
            boolean zBooleanValue = bool.booleanValue();
            ex.Code("NativeProxy", "result = %s", bool);
            return zBooleanValue;
        } catch (Throwable th2) {
            ex.V("NativeProxy", "downloadVideos err: %s", th2.getClass().getSimpleName());
            return false;
        }
    }
}
