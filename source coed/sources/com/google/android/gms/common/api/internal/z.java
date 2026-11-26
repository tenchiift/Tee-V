package com.google.android.gms.common.api.internal;

import android.graphics.Bitmap;
import android.webkit.WebView;
import com.google.android.exoplayer.MediaFormat;
import org.chromium.support_lib_boundary.DropDataContentProviderBoundaryInterface;
import org.chromium.support_lib_boundary.WebViewProviderBoundaryInterface;
import org.chromium.support_lib_boundary.WebViewProviderFactoryBoundaryInterface;
import org.chromium.support_lib_boundary.WebkitToCompatConverterBoundaryInterface;

/* JADX INFO: loaded from: classes.dex */
public final class z implements j2.t, l7.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f10801a;

    public z(i4.m mVar) {
        this.f10801a = mVar;
        mVar.h(MediaFormat.g(-1, -1L, Long.MAX_VALUE, null, "application/eia-608", null));
    }

    public /* synthetic */ z(Object obj) {
        this.f10801a = obj;
    }

    public static z c(d7.x xVar) {
        String str;
        xVar.B(2);
        int iQ = xVar.q();
        int i10 = iQ >> 1;
        int iQ2 = ((xVar.q() >> 3) & 31) | ((iQ & 1) << 5);
        if (i10 == 4 || i10 == 5 || i10 == 7) {
            str = "dvhe";
        } else if (i10 == 8) {
            str = "hev1";
        } else {
            if (i10 != 9) {
                return null;
            }
            str = "avc3";
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append(str);
        sb2.append(".0");
        sb2.append(i10);
        sb2.append(iQ2 >= 10 ? "." : ".0");
        sb2.append(iQ2);
        return new z(sb2.toString());
    }

    @Override // j2.t
    public String[] a() {
        return ((WebViewProviderFactoryBoundaryInterface) this.f10801a).getSupportedFeatures();
    }

    /* JADX WARN: Code duplicated, block: B:23:0x005b  */
    public void b(long j, b5.m mVar) {
        int iN;
        int i10;
        long j10;
        while (mVar.a() > 1) {
            int i11 = 0;
            int i12 = 0;
            do {
                iN = mVar.n();
                i12 += iN;
            } while (iN == 255);
            while (true) {
                int iN2 = mVar.n();
                i10 = i11 + iN2;
                if (iN2 != 255) {
                    break;
                } else {
                    i11 = i10;
                }
            }
            if (i12 != 4 || i10 < 8) {
                j10 = j;
                mVar.x(i10);
            } else {
                int i13 = mVar.f4524b;
                int iN3 = mVar.n();
                int iS = mVar.s();
                int iE = mVar.e();
                int iN4 = mVar.n();
                mVar.w(i13);
                if (iN3 == 181 && iS == 49 && iE == 1195456820 && iN4 == 3) {
                    ((i4.m) this.f10801a).i(i10, mVar);
                    j10 = j;
                    ((i4.m) this.f10801a).g(j10, 1, i10, 0, null);
                } else {
                    j10 = j;
                    mVar.x(i10);
                }
            }
            j = j10;
        }
    }

    @Override // j2.t
    public WebViewProviderBoundaryInterface createWebView(WebView webView) {
        return (WebViewProviderBoundaryInterface) xd.a.a(WebViewProviderBoundaryInterface.class, ((WebViewProviderFactoryBoundaryInterface) this.f10801a).createWebView(webView));
    }

    @Override // l7.a
    public void f(Bitmap bitmap) {
        ((l7.i) this.f10801a).i(bitmap, 3);
    }

    @Override // j2.t
    public DropDataContentProviderBoundaryInterface getDropDataProvider() {
        return (DropDataContentProviderBoundaryInterface) xd.a.a(DropDataContentProviderBoundaryInterface.class, ((WebViewProviderFactoryBoundaryInterface) this.f10801a).getDropDataProvider());
    }

    @Override // j2.t
    public WebkitToCompatConverterBoundaryInterface getWebkitToCompatConverter() {
        return (WebkitToCompatConverterBoundaryInterface) xd.a.a(WebkitToCompatConverterBoundaryInterface.class, ((WebViewProviderFactoryBoundaryInterface) this.f10801a).getWebkitToCompatConverter());
    }
}
