package androidx.appcompat.widget;

import android.webkit.WebView;
import androidx.activity.ComponentActivity;
import com.applovin.impl.c2;
import com.applovin.impl.z1;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class x0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f2174a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f2175b;

    public /* synthetic */ x0(Object obj, int i10) {
        this.f2174a = i10;
        this.f2175b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i10 = this.f2174a;
        Object obj = this.f2175b;
        switch (i10) {
            case 0:
                ((z0) obj).c(false);
                break;
            case 1:
                ((c2) obj).J();
                break;
            case 2:
                ((WebView) obj).destroy();
                break;
            case 3:
                ((com.applovin.impl.sdk.l) obj).K0();
                break;
            case 4:
                ((z1) obj).H();
                break;
            case 5:
                ComponentActivity.f fVar = (ComponentActivity.f) obj;
                Runnable runnable = fVar.f1243b;
                if (runnable != null) {
                    runnable.run();
                    fVar.f1243b = null;
                }
                break;
            default:
                int andSet = ((mf.e) obj).f28300g.getAndSet(8) - 8;
                ze.i iVar = ze.i.f37618a;
                ef.a aVarB = ze.i.b();
                aVarB.getClass();
                aVarB.a(Collections.singletonList(new ef.b("non_fatal", "max_non_fatals_per_session_reached", andSet)));
                break;
        }
    }
}
