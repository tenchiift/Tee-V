package androidx.core.view.insets;

import android.content.Context;
import android.net.Uri;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import com.applovin.adview.AppLovinFullscreenActivity;
import com.applovin.impl.c2;
import com.applovin.impl.h4;
import com.applovin.impl.mediation.ads.MaxAdViewImpl;
import com.applovin.impl.n4;
import java.io.File;
import java.io.IOException;
import kotlin.jvm.internal.l;
import nc.d;
import qf.c;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f2593a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f2594b;

    public /* synthetic */ b(Object obj, int i10) {
        this.f2593a = i10;
        this.f2594b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() throws IOException {
        String str;
        switch (this.f2593a) {
            case 0:
                View view = ((SystemBarStateMonitor) this.f2594b).f2583a;
                ViewParent parent = view.getParent();
                if (parent instanceof ViewGroup) {
                    ((ViewGroup) parent).removeView(view);
                    return;
                }
                return;
            case 1:
                ((AppLovinFullscreenActivity) this.f2594b).c();
                return;
            case 2:
                ((com.applovin.impl.adview.a) this.f2594b).o();
                return;
            case 3:
                ((c2) this.f2594b).O();
                return;
            case 4:
                ((h4) this.f2594b).b();
                return;
            case 5:
                ((MaxAdViewImpl) this.f2594b).c();
                return;
            case 6:
                ((n4) this.f2594b).q();
                return;
            case 7:
                try {
                    super/*android.app.Activity*/.onBackPressed();
                    return;
                } catch (IllegalStateException e10) {
                    if (!l.a(e10.getMessage(), "Can not perform this action after onSaveInstanceState")) {
                        throw e10;
                    }
                    return;
                } catch (NullPointerException e11) {
                    if (!l.a(e11.getMessage(), "Attempt to invoke virtual method 'android.os.Handler android.app.FragmentHostCallback.getHandler()' on a null object reference")) {
                        throw e11;
                    }
                    return;
                }
            default:
                c cVar = (c) this.f2594b;
                cVar.a(c.b.f31799b);
                try {
                    Context context = cVar.f31793a;
                    String strA = jf.a.a();
                    if (strA.equals(context.getPackageName())) {
                        str = "tracer";
                    } else {
                        str = "tracer-" + Uri.encode(strA.replace(':', '-'));
                    }
                    File file = new File(context.getCacheDir(), str);
                    gf.a.b(file);
                    a4.c.b(d.B(file, "tags"), cVar.c());
                    return;
                } catch (Exception unused) {
                    return;
                }
        }
    }
}
