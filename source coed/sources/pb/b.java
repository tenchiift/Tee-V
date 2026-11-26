package pb;

import android.content.Context;
import com.google.android.gms.ads.AdFormat;
import com.google.android.gms.ads.query.QueryInfo;
import kb.d;
import lb.c;

/* JADX INFO: loaded from: classes3.dex */
public final class b extends c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public nb.a f30931a;

    @Override // lb.b
    public final void a(Context context, String str, d dVar) {
        QueryInfo.generate(context, c(dVar), this.f30931a.a(), new a());
    }

    @Override // lb.b
    public final void b(Context context, d dVar, com.unity3d.scar.adapter.common.a aVar, g4.c cVar) {
        String str;
        int iOrdinal = dVar.ordinal();
        if (iOrdinal == 1) {
            str = "gmaScarBiddingInterstitialSignal";
        } else if (iOrdinal != 2) {
            str = iOrdinal != 3 ? "" : "gmaScarBiddingBannerSignal";
        } else {
            str = "gmaScarBiddingRewardedSignal";
        }
        a(context, str, dVar);
    }

    public final AdFormat c(d dVar) {
        int iOrdinal = dVar.ordinal();
        if (iOrdinal == 1) {
            return AdFormat.INTERSTITIAL;
        }
        if (iOrdinal != 2) {
            return iOrdinal != 3 ? AdFormat.UNKNOWN : AdFormat.BANNER;
        }
        return AdFormat.REWARDED;
    }
}
