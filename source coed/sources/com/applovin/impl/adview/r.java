package com.applovin.impl.adview;

import android.app.Activity;
import android.app.Application;
import android.os.Build;
import android.os.Handler;
import com.applovin.impl.c2;
import com.applovin.impl.f1;
import com.applovin.impl.h4;
import com.applovin.impl.mediation.ads.MaxAdViewImpl;
import com.applovin.impl.z1;
import com.google.android.material.textfield.TextInputLayout;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class r implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6222a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f6223b;

    public /* synthetic */ r(Object obj, int i10) {
        this.f6222a = i10;
        this.f6223b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        Object obj;
        int i10 = this.f6222a;
        Object obj2 = this.f6223b;
        switch (i10) {
            case 0:
                ((a) obj2).q();
                return;
            case 1:
                ((c2) obj2).I();
                return;
            case 2:
                ((f1) obj2).e();
                return;
            case 3:
                ((h4) obj2).d();
                return;
            case 4:
                ((MaxAdViewImpl) obj2).g();
                return;
            case 5:
                ((com.applovin.impl.sdk.l) obj2).N0();
                return;
            case 6:
                ((z1) obj2).G();
                return;
            case 7:
                ((TextInputLayout) obj2).f12147e.requestLayout();
                return;
            case 8:
                g6.w wVar = (g6.w) obj2;
                if (wVar.K) {
                    return;
                }
                g6.o.a aVar = wVar.f23292p;
                aVar.getClass();
                aVar.a(wVar);
                return;
            case 9:
                Activity activity = (Activity) obj2;
                if (activity.isFinishing()) {
                    return;
                }
                Handler handler = h0.e.f23604g;
                Method method = h0.e.f23603f;
                int i11 = Build.VERSION.SDK_INT;
                if (i11 >= 28) {
                    activity.recreate();
                    return;
                }
                if (((i11 != 26 && i11 != 27) || method != null) && (h0.e.f23602e != null || h0.e.f23601d != null)) {
                    try {
                        Object obj3 = h0.e.f23600c.get(activity);
                        if (obj3 != null && (obj = h0.e.f23599b.get(activity)) != null) {
                            Application application = activity.getApplication();
                            h0.e.a aVar2 = new h0.e.a(activity);
                            application.registerActivityLifecycleCallbacks(aVar2);
                            handler.post(new h0.b(aVar2, obj3));
                            try {
                                if (i11 == 26 || i11 == 27) {
                                    Boolean bool = Boolean.FALSE;
                                    method.invoke(obj, obj3, null, null, 0, bool, null, null, bool, bool);
                                } else {
                                    activity.recreate();
                                }
                                handler.post(new h0.c(application, aVar2));
                                return;
                            } catch (Throwable th2) {
                                handler.post(new h0.c(application, aVar2));
                                throw th2;
                            }
                        }
                    } catch (Throwable unused) {
                    }
                }
                activity.recreate();
                return;
            default:
                androidx.fragment.app.c cVar = (androidx.fragment.app.c) obj2;
                cVar.P.f25488e.b(cVar.f2807d);
                cVar.f2807d = null;
                return;
        }
    }
}
