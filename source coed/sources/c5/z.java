package c5;

import android.graphics.Bitmap;
import android.webkit.WebView;
import android.widget.ImageView;
import com.applovin.impl.h4;
import com.applovin.impl.mediation.MediationServiceImpl;
import com.applovin.mediation.MaxAd;
import com.unity3d.ads.IUnityAdsInitializationListener;
import com.unity3d.services.core.properties.SdkProperties;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class z implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5353a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5354b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f5355c;

    public /* synthetic */ z(int i10, Object obj, Object obj2) {
        this.f5353a = i10;
        this.f5354b = obj;
        this.f5355c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        long j;
        boolean z10;
        switch (this.f5353a) {
            case 0:
                i0 i0Var = (i0) this.f5354b;
                m0.d dVar = (m0.d) this.f5355c;
                int i10 = i0Var.f5056w - dVar.f5129c;
                i0Var.f5056w = i10;
                boolean z11 = true;
                if (dVar.f5130d) {
                    i0Var.f5057x = dVar.f5131e;
                    i0Var.f5058y = true;
                }
                if (dVar.f5132f) {
                    i0Var.f5059z = dVar.f5133g;
                }
                if (i10 == 0) {
                    q1 q1Var = dVar.f5128b.f4967a;
                    if (!i0Var.E.f4967a.p() && q1Var.p()) {
                        i0Var.F = -1;
                        i0Var.G = 0L;
                    }
                    if (!q1Var.p()) {
                        List listAsList = Arrays.asList(((i1) q1Var).f5066i);
                        d7.a.d(listAsList.size() == i0Var.f5046l.size());
                        for (int i11 = 0; i11 < listAsList.size(); i11++) {
                            ((i0.a) i0Var.f5046l.get(i11)).f5061b = (q1) listAsList.get(i11);
                        }
                    }
                    long j10 = -9223372036854775807L;
                    if (i0Var.f5058y) {
                        if (dVar.f5128b.f4968b.equals(i0Var.E.f4968b) && dVar.f5128b.f4970d == i0Var.E.f4984s) {
                            z11 = false;
                        }
                        if (z11) {
                            if (q1Var.p() || dVar.f5128b.f4968b.a()) {
                                j10 = dVar.f5128b.f4970d;
                            } else {
                                e1 e1Var = dVar.f5128b;
                                g6.q.a aVar = e1Var.f4968b;
                                long j11 = e1Var.f4970d;
                                Object obj = aVar.f23253a;
                                q1.b bVar = i0Var.f5045k;
                                q1Var.g(obj, bVar);
                                j10 = j11 + bVar.f5218e;
                            }
                        }
                        j = j10;
                        z10 = z11;
                    } else {
                        j = -9223372036854775807L;
                        z10 = false;
                    }
                    i0Var.f5058y = false;
                    i0Var.f0(dVar.f5128b, 1, i0Var.f5059z, false, z10, i0Var.f5057x, j, -1);
                }
                break;
            case 1:
                ((com.applovin.impl.adview.a) this.f5354b).b((WebView) this.f5355c);
                break;
            case 2:
                ((h4) this.f5354b).b((WebView) this.f5355c);
                break;
            case 3:
                ((MediationServiceImpl.b) this.f5354b).a((MaxAd) this.f5355c);
                break;
            case 4:
                ((ImageView) this.f5354b).setImageBitmap((Bitmap) this.f5355c);
                break;
            default:
                SdkProperties.lambda$notifyInitializationFailed$2((IUnityAdsInitializationListener) this.f5354b, (String) this.f5355c);
                break;
        }
    }
}
