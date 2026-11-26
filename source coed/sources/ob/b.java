package ob;

import android.content.Context;
import android.widget.RelativeLayout;
import com.TryRoom;
import com.google.android.gms.ads.AdRequest;
import com.google.android.gms.ads.AdSize;
import com.google.android.gms.ads.AdView;
import d7.j;

/* JADX INFO: loaded from: classes3.dex */
public final class b extends a {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final RelativeLayout f29802g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f29803h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f29804i;
    public final AdView j;

    public b(Context context, RelativeLayout relativeLayout, nb.a aVar, kb.c cVar, int i10, int i11, com.unity3d.scar.adapter.common.d dVar) {
        super(context, cVar, aVar, dVar, 0);
        this.f29802g = relativeLayout;
        this.f29803h = i10;
        this.f29804i = i11;
        this.j = new AdView(context);
        this.f29801f = new c();
    }

    @Override // ob.a
    public final void b(AdRequest adRequest) {
        AdView adView;
        RelativeLayout relativeLayout = this.f29802g;
        if (relativeLayout == null || (adView = this.j) == null) {
            return;
        }
        relativeLayout.addView(adView);
        this.j.setAdSize(new AdSize(this.f29803h, this.f29804i));
        this.j.setAdUnitId(this.f29798c.f26434c);
        this.j.setAdListener(((c) ((j) this.f29801f)).f29805e);
        AdView adView2 = this.j;
        TryRoom.DianePie();
    }
}
