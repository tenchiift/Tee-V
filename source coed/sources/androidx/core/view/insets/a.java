package androidx.core.view.insets;

import android.content.ClipData;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.Log;
import android.view.View;
import android.webkit.WebView;
import androidx.appcompat.widget.AppCompatEditText;
import com.applovin.impl.j5;
import com.applovin.impl.sdk.nativeAd.AppLovinNativeAdImpl;
import com.google.android.gms.tasks.OnSuccessListener;
import com.unity3d.services.core.webview.bridge.WebViewBridgeInterface;
import i2.g;
import java.util.ArrayList;
import pc.l;
import t0.i0;
import t0.t;
import t0.x0;
import v0.d;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements t, q.a, OnSuccessListener, g.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Object f2592a;

    public /* synthetic */ a(Object obj) {
        this.f2592a = obj;
    }

    @Override // t0.t
    public x0 a(View view, x0 x0Var) {
        SystemBarStateMonitor systemBarStateMonitor = (SystemBarStateMonitor) this.f2592a;
        ArrayList<SystemBarStateMonitor.b> arrayList = systemBarStateMonitor.f2584b;
        x0.o oVar = x0Var.f33986a;
        l0.b bVarB = l0.b.b(oVar.f(519), oVar.f(64));
        l0.b bVarB2 = l0.b.b(oVar.g(519), oVar.g(64));
        if (!bVarB.equals(systemBarStateMonitor.f2585c) || !bVarB2.equals(systemBarStateMonitor.f2586d)) {
            systemBarStateMonitor.f2585c = bVarB;
            systemBarStateMonitor.f2586d = bVarB2;
            for (int size = arrayList.size() - 1; size >= 0; size--) {
                arrayList.get(size).d(bVarB, bVarB2);
            }
        }
        return x0Var;
    }

    @Override // q.a
    public Object apply(Object obj) {
        return ((AppLovinNativeAdImpl) this.f2592a).lambda$getCustomTabsNavigationFailedPostbacks$5((j5) obj);
    }

    public boolean b(d dVar, int i10, Bundle bundle) {
        t0.d.b aVar;
        AppCompatEditText appCompatEditText = (AppCompatEditText) this.f2592a;
        int i11 = Build.VERSION.SDK_INT;
        if (i11 >= 25 && (i10 & 1) != 0) {
            try {
                dVar.f34892a.c();
                Parcelable parcelable = (Parcelable) dVar.f34892a.a();
                bundle = bundle == null ? new Bundle() : new Bundle(bundle);
                bundle.putParcelable("androidx.core.view.extra.INPUT_CONTENT_INFO", parcelable);
            } catch (Exception e10) {
                Log.w("InputConnectionCompat", "Can't insert content from IME; requestPermission() failed", e10);
                return false;
            }
        }
        d.c cVar = dVar.f34892a;
        ClipData clipData = new ClipData(cVar.getDescription(), new ClipData.Item(cVar.b()));
        if (i11 >= 31) {
            aVar = new t0.d.a(clipData, 2);
        } else {
            t0.d.c cVar2 = new t0.d.c();
            cVar2.f33878a = clipData;
            cVar2.f33879b = 2;
            aVar = cVar2;
        }
        aVar.a(cVar.d());
        aVar.setExtras(bundle);
        return i0.m(appCompatEditText, aVar.build()) == null;
    }

    @Override // i2.g.b
    public void onPostMessage(WebView webView, i2.d dVar, Uri uri, boolean z10, i2.a aVar) throws Exception {
        ((WebViewBridgeInterface) this.f2592a).onHandleCallback(webView, dVar, uri, z10, aVar);
    }

    @Override // com.google.android.gms.tasks.OnSuccessListener
    public void onSuccess(Object obj) {
        ((l) this.f2592a).invoke(obj);
    }
}
