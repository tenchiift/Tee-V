package com.unity3d.ads.core.data.manager;

import android.app.ActivityManager;
import android.app.Application;
import android.app.UiModeManager;
import android.content.Context;
import android.content.IntentFilter;
import android.os.Handler;
import android.view.WindowManager;
import android.webkit.WebView;
import androidx.lifecycle.s;
import b5.i;
import cd.f;
import oa.c;
import oa.e;
import oa.g;
import oa.j;
import oa.l;
import qa.d;
import qa.h;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidOmidManager implements OmidManager {
    @Override // com.unity3d.ads.core.data.manager.OmidManager
    public void activate(Context context) {
        Context applicationContext = context.getApplicationContext();
        f.a(applicationContext, "Application Context cannot be null");
        na.b bVar = na.a.f28956a;
        if (bVar.f28957a) {
            return;
        }
        bVar.f28957a = true;
        h hVarB = h.b();
        jd.a aVar = hVarB.f31622b;
        hVarB.f31623c = new pa.a(new Handler(), applicationContext, new s(), hVarB);
        boolean z10 = applicationContext instanceof Application;
        if (z10) {
            ((Application) applicationContext).registerActivityLifecycleCallbacks(qa.b.f31610d);
        }
        i.f4488b = (UiModeManager) applicationContext.getSystemService("uimode");
        WindowManager windowManager = ta.a.f34412a;
        ta.a.f34414c = applicationContext.getResources().getDisplayMetrics().density;
        ta.a.f34412a = (WindowManager) applicationContext.getSystemService("window");
        applicationContext.registerReceiver(new ta.b(), new IntentFilter("android.media.action.HDMI_AUDIO_PLUG"));
        qa.f.f31617b.f31618a = applicationContext.getApplicationContext();
        qa.a aVar2 = qa.a.f31604f;
        d dVar = aVar2.f31608d;
        if (aVar2.f31607c) {
            return;
        }
        dVar.getClass();
        if (z10) {
            ((Application) applicationContext).registerActivityLifecycleCallbacks(dVar);
        }
        dVar.f31616c = aVar2;
        dVar.f31614a = true;
        ActivityManager.RunningAppProcessInfo runningAppProcessInfo = new ActivityManager.RunningAppProcessInfo();
        ActivityManager.getMyMemoryState(runningAppProcessInfo);
        dVar.f31615b = runningAppProcessInfo.importance == 100;
        aVar2.f31609e = dVar.f31615b;
        aVar2.f31607c = true;
    }

    @Override // com.unity3d.ads.core.data.manager.OmidManager
    public oa.a createAdEvents(oa.b bVar) {
        l lVar = (l) bVar;
        f.a(bVar, "AdSession is null");
        sa.a aVar = lVar.f29791e;
        if (aVar.f32636c != null) {
            throw new IllegalStateException("AdEvents already exists for AdSession");
        }
        if (lVar.f29793g) {
            throw new IllegalStateException("AdSession is finished");
        }
        oa.a aVar2 = new oa.a(lVar);
        aVar.f32636c = aVar2;
        return aVar2;
    }

    @Override // com.unity3d.ads.core.data.manager.OmidManager
    public oa.b createAdSession(c cVar, oa.d dVar) {
        if (!na.a.f28956a.f28957a) {
            throw new IllegalStateException("Method called before OM SDK activation");
        }
        f.a(cVar, "AdSessionConfiguration is null");
        f.a(dVar, "AdSessionContext is null");
        return new l(cVar, dVar);
    }

    @Override // com.unity3d.ads.core.data.manager.OmidManager
    public c createAdSessionConfiguration(oa.f fVar, g gVar, oa.i iVar, oa.i iVar2, boolean z10) {
        f.a(fVar, "CreativeType is null");
        f.a(gVar, "ImpressionType is null");
        f.a(iVar, "Impression owner is null");
        if (iVar == oa.i.NONE) {
            throw new IllegalArgumentException("Impression owner is none");
        }
        oa.f fVar2 = oa.f.DEFINED_BY_JAVASCRIPT;
        oa.i iVar3 = oa.i.NATIVE;
        if (fVar == fVar2 && iVar == iVar3) {
            throw new IllegalArgumentException("ImpressionType/CreativeType can only be defined as DEFINED_BY_JAVASCRIPT if Impression Owner is JavaScript");
        }
        if (gVar == g.DEFINED_BY_JAVASCRIPT && iVar == iVar3) {
            throw new IllegalArgumentException("ImpressionType/CreativeType can only be defined as DEFINED_BY_JAVASCRIPT if Impression Owner is JavaScript");
        }
        return new c(fVar, gVar, iVar, iVar2, z10);
    }

    @Override // com.unity3d.ads.core.data.manager.OmidManager
    public oa.d createHtmlAdSessionContext(j jVar, WebView webView, String str, String str2) {
        f.a(jVar, "Partner is null");
        f.a(webView, "WebView is null");
        if (str2 == null || str2.length() <= 256) {
            return new oa.d(jVar, webView, str, str2, e.HTML);
        }
        throw new IllegalArgumentException("CustomReferenceData is greater than 256 characters");
    }

    @Override // com.unity3d.ads.core.data.manager.OmidManager
    public oa.d createJavaScriptAdSessionContext(j jVar, WebView webView, String str, String str2) {
        f.a(jVar, "Partner is null");
        f.a(webView, "WebView is null");
        if (str2 == null || str2.length() <= 256) {
            return new oa.d(jVar, webView, str, str2, e.JAVASCRIPT);
        }
        throw new IllegalArgumentException("CustomReferenceData is greater than 256 characters");
    }

    @Override // com.unity3d.ads.core.data.manager.OmidManager
    public String getVersion() {
        return "1.4.9-Unity3d";
    }

    @Override // com.unity3d.ads.core.data.manager.OmidManager
    public boolean isActive() {
        return na.a.f28956a.f28957a;
    }
}
