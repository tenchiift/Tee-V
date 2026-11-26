package studio.scillarium.ottnavigator.ui.views;

import ag.g0;
import ah.b5;
import android.os.Handler;
import android.view.SurfaceView;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.TextView;
import cc.n;
import fg.c;
import hg.b;
import java.lang.ref.WeakReference;
import kg.g3;
import ng.e;
import rh.w;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.StudioActivity;
import tg.a;
import tg.f;
import tg.h;
import vh.p;

/* JADX INFO: loaded from: classes4.dex */
public class StudioVideoView extends FrameLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final SurfaceView f33846a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final SafeVideoView f33847b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final TextView f33848c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final View f33849d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ChannelIconView f33850e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final TextView f33851f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final TextView f33852g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final h f33853h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public e f33854i;
    public c j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f33855k;

    public StudioVideoView(StudioActivity studioActivity) {
        h hVarA;
        h fVar;
        super(studioActivity, null, 0);
        View.inflate(studioActivity, R.layout.studio_screen_video, this);
        this.f33846a = (SurfaceView) findViewById(R.id.surface_view);
        this.f33847b = (SafeVideoView) findViewById(R.id.video_view);
        this.f33848c = (TextView) findViewById(R.id.text_index);
        this.f33849d = findViewById(R.id.text_holder);
        this.f33850e = (ChannelIconView) findViewById(R.id.channel_icon_view);
        this.f33851f = (TextView) findViewById(R.id.channel_title);
        this.f33852g = (TextView) findViewById(R.id.broadcast_title);
        int iP = g3.A3.p();
        if (iP == 0) {
            n nVar = p.f35950a;
            iP = !p.k() ? 1 : 0;
        }
        if (iP == 3 && !b.b()) {
            iP = 1;
        }
        if (iP != 1) {
            if (iP == 3) {
                fVar = new f(studioActivity);
            } else if (iP == 5) {
                fVar = new tg.e(studioActivity);
            } else if (iP != 6) {
                hVarA = h.a.a(studioActivity);
            } else {
                fVar = new a(studioActivity);
            }
            hVarA = fVar;
        } else {
            hVarA = h.a.a(studioActivity);
        }
        this.f33853h = hVarA;
        hVarA.f34465e = false;
    }

    public final void a(e eVar, c cVar, b5 b5Var) {
        e eVar2 = this.f33854i;
        boolean z10 = (eVar2 == null || eVar2.equals(eVar)) ? false : true;
        this.f33854i = eVar;
        this.j = cVar;
        n nVar = g0.f588c;
        Integer num = 50;
        long jLongValue = num.longValue();
        w wVar = new w(new WeakReference(this), this, z10, b5Var, cVar, eVar);
        if (jLongValue <= 0) {
            ((Handler) g0.f588c.getValue()).post(wVar);
        } else {
            ((Handler) g0.f588c.getValue()).postDelayed(wVar, jLongValue);
        }
    }

    public final e getChannel() {
        return this.f33854i;
    }

    public final ChannelIconView getChannelIcon() {
        return this.f33850e;
    }

    public final TextView getChannelTitle() {
        return this.f33851f;
    }

    public final c getEpg() {
        return this.j;
    }

    public final h getPlayer() {
        return this.f33853h;
    }

    public final TextView getShowTitle() {
        return this.f33852g;
    }

    public final View getTextHolder() {
        return this.f33849d;
    }

    public final TextView getTextIndex() {
        return this.f33848c;
    }
}
