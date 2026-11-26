package sh;

import android.app.Activity;
import android.net.Uri;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.ChannelIconView;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;

/* JADX INFO: loaded from: classes4.dex */
public final class n extends d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Object f33038e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final fg.c f33039f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f33040g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f33041h;

    public n(Object obj, fg.c cVar, boolean z10) {
        super(19);
        this.f33038e = obj;
        this.f33039f = cVar;
        this.f33040g = z10;
        this.f33041h = R.layout.epg_info_widget;
    }

    @Override // sh.d
    public final int h() {
        return this.f33041h;
    }

    /* JADX WARN: Code duplicated, block: B:22:0x005d  */
    /* JADX WARN: Code duplicated, block: B:24:0x0067  */
    /* JADX WARN: Code duplicated, block: B:25:0x006c  */
    @Override // sh.d
    public final void m(Activity activity) {
        View view;
        ViewGroup.LayoutParams layoutParams;
        String string;
        boolean z10 = vh.m1.f35931a;
        if (vh.m1.y(activity)) {
            this.f33041h = R.layout.epg_info_widget_vert;
        }
        super.m(activity);
        w4 w4Var = this.f32751b;
        if (w4Var == null) {
            w4Var = null;
        }
        int i10 = 1;
        w4Var.findViewById(R.id.click_catcher).setOnClickListener(new oh.o2(this, 1));
        w4 w4Var2 = this.f32751b;
        if (w4Var2 == null) {
            w4Var2 = null;
        }
        ShowDescriptionView showDescriptionView = (ShowDescriptionView) w4Var2.findViewById(R.id.epg_info_widget_h);
        w4 w4Var3 = this.f32751b;
        if (w4Var3 == null) {
            w4Var3 = null;
        }
        ShowDescriptionView showDescriptionView2 = (ShowDescriptionView) w4Var3.findViewById(R.id.epg_info_widget_v);
        Object obj = this.f33038e;
        if (obj instanceof jh.j) {
            cc.n nVar = vh.p.f35950a;
            if (vh.p.k()) {
                showDescriptionView.setVisibility(0);
                showDescriptionView2.setVisibility(8);
            } else {
                showDescriptionView.setVisibility(8);
                showDescriptionView2.setVisibility(0);
                view = showDescriptionView2.f33817l;
                if (view != null) {
                    layoutParams = view.getLayoutParams();
                } else {
                    layoutParams = null;
                }
                ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
                marginLayoutParams.setMargins(0, 0, 0, 0);
                marginLayoutParams.width = -1;
                marginLayoutParams.height = -1;
                showDescriptionView2.setPosterAllowed(false);
                showDescriptionView = showDescriptionView2;
            }
        } else {
            showDescriptionView.setVisibility(8);
            showDescriptionView2.setVisibility(0);
            view = showDescriptionView2.f33817l;
            if (view != null) {
                layoutParams = view.getLayoutParams();
            } else {
                layoutParams = null;
            }
            ViewGroup.MarginLayoutParams marginLayoutParams2 = (ViewGroup.MarginLayoutParams) layoutParams;
            marginLayoutParams2.setMargins(0, 0, 0, 0);
            marginLayoutParams2.width = -1;
            marginLayoutParams2.height = -1;
            showDescriptionView2.setPosterAllowed(false);
            showDescriptionView = showDescriptionView2;
        }
        showDescriptionView.setMaxPrevShows(0);
        showDescriptionView.setMaxNextShows(0);
        showDescriptionView.setWithHints(false);
        showDescriptionView.setVideoPreviewAllowed(false);
        ShowDescriptionView.b(showDescriptionView, obj, null, 14);
        w4 w4Var4 = this.f32751b;
        if (w4Var4 == null) {
            w4Var4 = null;
        }
        ImageView imageView = (ImageView) w4Var4.findViewById(R.id.epg_info_poster);
        fg.c cVar = this.f33039f;
        if (imageView != null) {
            if ((cVar != null ? cVar.f22882p : null) == null || kg.g3.f26767w0.l(true)) {
                imageView.setVisibility(8);
            } else {
                imageView.setVisibility(0);
                if (jg.d.f25667a) {
                    Uri uriB = lh.b0.b();
                    string = uriB != null ? uriB.toString() : null;
                } else {
                    string = cVar.f22882p;
                }
                y2.d dVarA = y2.a.a(imageView.getContext());
                h3.g.a aVar = new h3.g.a(imageView.getContext());
                aVar.f23766c = string;
                aVar.d(imageView);
                aVar.b(true);
                aVar.f23769f = m3.b.a(dc.k.C(new k3.b[]{new lh.c()}));
                dVarA.a(aVar.a());
            }
        }
        w4 w4Var5 = this.f32751b;
        if (w4Var5 == null) {
            w4Var5 = null;
        }
        View viewFindViewById = w4Var5.findViewById(R.id.epg_info_buttons_row);
        if (this.f33040g && (activity instanceof PlayerActivity)) {
            w4 w4Var6 = this.f32751b;
            if (w4Var6 == null) {
                w4Var6 = null;
            }
            View viewFindViewById2 = w4Var6.findViewById(R.id.btn_ar);
            vh.m1.a(viewFindViewById2);
            viewFindViewById2.setOnClickListener(new com.applovin.impl.mediation.debugger.ui.testmode.b(activity, 2));
            w4 w4Var7 = this.f32751b;
            if (w4Var7 == null) {
                w4Var7 = null;
            }
            View viewFindViewById3 = w4Var7.findViewById(R.id.btn_tracks);
            vh.m1.a(viewFindViewById3);
            viewFindViewById3.setOnClickListener(new com.applovin.impl.mediation.debugger.ui.testmode.c(activity, i10));
            w4 w4Var8 = this.f32751b;
            if (w4Var8 == null) {
                w4Var8 = null;
            }
            View viewFindViewById4 = w4Var8.findViewById(R.id.btn_codecs);
            vh.m1.a(viewFindViewById4);
            viewFindViewById4.setOnClickListener(new com.applovin.impl.mediation.debugger.ui.testmode.d(activity, 4));
            w4 w4Var9 = this.f32751b;
            if (w4Var9 == null) {
                w4Var9 = null;
            }
            View viewFindViewById5 = w4Var9.findViewById(R.id.btn_props);
            if (cVar != null) {
                vh.m1.a(viewFindViewById5);
                viewFindViewById5.setOnClickListener(new oh.q3(i10, activity, this));
            } else {
                viewFindViewById5.setVisibility(8);
            }
            w4 w4Var10 = this.f32751b;
            if (w4Var10 == null) {
                w4Var10 = null;
            }
            ChannelIconView channelIconView = (ChannelIconView) w4Var10.findViewById(R.id.btn_ch);
            if (cVar == null) {
                channelIconView.setVisibility(8);
            } else {
                ah.e2.f761a.getClass();
                ng.e eVarH = ah.i0.h(ah.e2.f765e, cVar.f22876i);
                if (eVarH == null) {
                    channelIconView.setVisibility(8);
                } else {
                    vh.m1.a(channelIconView);
                    channelIconView.c(eVarH);
                    channelIconView.setOnClickListener(new oh.x1(i10, eVarH, activity));
                }
            }
        } else {
            viewFindViewById.setVisibility(8);
        }
        w4 w4Var11 = this.f32751b;
        (w4Var11 != null ? w4Var11 : null).show();
    }
}
