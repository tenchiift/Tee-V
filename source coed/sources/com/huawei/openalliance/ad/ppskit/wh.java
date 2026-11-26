package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.os.Bundle;
import android.os.RemoteException;
import android.webkit.WebViewClient;
import com.huawei.hms.ads.dynamic.IObjectWrapper;
import com.huawei.hms.ads.dynamic.ObjectWrapper;

/* JADX INFO: loaded from: classes3.dex */
public class wh {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20053a = "RemoteLoader";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Context f20054b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f20055c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private String f20056d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private f f20057e;

    public wh(Context context) {
        this.f20054b = context;
    }

    public void a() {
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.wh.1
            @Override // java.lang.Runnable
            public void run() {
                as.a(wh.this.f20054b);
                wg.a(wh.this.f20054b);
            }
        });
    }

    public void a(n nVar, String str) {
        String str2;
        e eVarA = wg.a(this.f20054b);
        if (eVarA != null) {
            try {
                Bundle bundle = new Bundle();
                bundle.putString("accessToken", this.f20055c);
                bundle.putString(com.huawei.openalliance.ad.ppskit.constant.di.aX, this.f20056d);
                bundle.putString(com.huawei.openalliance.ad.ppskit.constant.di.aY, str);
                f fVarA = eVarA.a(ObjectWrapper.wrap(nVar), bundle);
                this.f20057e = fVarA;
                if (fVarA == null) {
                    str2 = "delegate is null";
                } else if (fVarA.b()) {
                    IObjectWrapper iObjectWrapperA = this.f20057e.a();
                    if (iObjectWrapperA != null) {
                        WebViewClient webViewClient = (WebViewClient) ObjectWrapper.unwrap(iObjectWrapperA);
                        StringBuilder sb2 = new StringBuilder("webViewClient is null ?  ");
                        sb2.append(webViewClient == null);
                        lw.b(f20053a, sb2.toString());
                        if (nVar != null) {
                            nVar.a(webViewClient);
                            return;
                        }
                        return;
                    }
                    str2 = "remoteWrapper is null";
                } else {
                    str2 = "delegate shouldOverrideUrlLoading false";
                }
                lw.c(f20053a, str2);
            } catch (Throwable th2) {
                lw.c(f20053a, "create VmallWebView err: %s", th2.getClass().getSimpleName());
            }
        }
    }

    public void a(String str) {
        this.f20055c = str;
    }

    public void b() {
        f fVar = this.f20057e;
        if (fVar != null) {
            try {
                fVar.c();
            } catch (RemoteException e10) {
                lw.c(f20053a, "onResume err: %s", e10.getClass().getSimpleName());
            }
        }
    }

    public void b(String str) {
        this.f20056d = str;
    }

    public void c() {
        f fVar = this.f20057e;
        if (fVar != null) {
            try {
                fVar.d();
            } catch (RemoteException e10) {
                lw.c(f20053a, "onPause err: %s", e10.getClass().getSimpleName());
            }
        }
    }

    public void d() {
        f fVar = this.f20057e;
        if (fVar != null) {
            try {
                fVar.e();
            } catch (RemoteException e10) {
                lw.c(f20053a, "onDestroy err: %s", e10.getClass().getSimpleName());
            }
        }
    }
}
