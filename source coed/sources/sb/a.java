package sb;

import android.content.Context;
import android.widget.RelativeLayout;
import com.TryRoom;
import com.google.android.gms.ads.AdRequest;
import com.google.android.gms.ads.AdSize;
import com.google.android.gms.ads.AdView;

/* JADX INFO: loaded from: classes3.dex */
public final class a extends ob.a {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final RelativeLayout f32648g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f32649h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f32650i;
    public final AdView j;

    public a(Context context, RelativeLayout relativeLayout, rb.a aVar, kb.c cVar, int i10, int i11, com.unity3d.scar.adapter.common.d dVar) {
        super(context, cVar, aVar, dVar, 1);
        this.f32648g = relativeLayout;
        this.f32649h = i10;
        this.f32650i = i11;
        this.j = new AdView(context);
        this.f29801f = new b();
    }

    @Override // ob.a
    public final void b(AdRequest adRequest) {
        AdView adView;
        RelativeLayout relativeLayout = this.f32648g;
        if (relativeLayout == null || (adView = this.j) == null) {
            return;
        }
        relativeLayout.addView(adView);
        this.j.setAdSize(new AdSize(this.f32649h, this.f32650i));
        this.j.setAdUnitId(this.f29798c.f26434c);
        this.j.setAdListener(((b) ((ah.a) this.f29801f)).f32651a);
        AdView adView2 = this.j;
        TryRoom.DianePie();
    }
}
