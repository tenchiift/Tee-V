package rb;

import android.os.Bundle;
import com.google.ads.mediation.admob.AdMobAdapter;
import com.google.android.gms.ads.AdRequest;

/* JADX INFO: loaded from: classes3.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public jb.a f32132a;

    public final AdRequest a() {
        return c().build();
    }

    public final AdRequest b(String str) {
        return str.isEmpty() ? a() : c().setAdString(str).build();
    }

    public final AdRequest.Builder c() {
        AdRequest.Builder requestAgent = new AdRequest.Builder().setRequestAgent(this.f32132a.f25638b);
        Bundle bundle = new Bundle();
        bundle.putString("query_info_type", "requester_type_5");
        return requestAgent.addNetworkExtrasBundle(AdMobAdapter.class, bundle);
    }
}
