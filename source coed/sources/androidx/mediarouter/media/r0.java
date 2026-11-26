package androidx.mediarouter.media;

import ah.e2;
import ah.p2;
import android.media.AudioManager;
import c5.e1;
import c5.g1;
import com.applovin.impl.j5;
import com.huawei.openalliance.ad.ppskit.am;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;
import studio.scillarium.ottnavigator.ui.widget.VerticalSeekBar;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class r0 implements d7.o.a, q.a, VerticalSeekBar.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Object f3509a;

    public /* synthetic */ r0(t0 t0Var, q0 q0Var) {
        this.f3509a = t0Var;
    }

    public /* synthetic */ r0(Object obj) {
        this.f3509a = obj;
    }

    @Override // q.a
    public Object apply(Object obj) {
        return ((com.applovin.impl.sdk.ad.b) this.f3509a).d((j5) obj);
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        e1 e1Var = (e1) this.f3509a;
        g1.b bVar = (g1.b) obj;
        bVar.h(e1Var.f4973g);
        bVar.J(e1Var.f4973g);
    }

    @Override // studio.scillarium.ottnavigator.ui.widget.VerticalSeekBar.a
    public void onProgress(int i10) {
        PlayerLayerOverlayView playerLayerOverlayView = (PlayerLayerOverlayView) this.f3509a;
        AudioManager audioManager = null;
        if (playerLayerOverlayView.f33783o) {
            int iMax = Math.max(0, Math.min(100, i10));
            e2.f761a.getClass();
            p2 p2Var = e2.f764d;
            Integer numValueOf = Integer.valueOf(iMax);
            p2Var.getClass();
            cg.k.l(am.f13885be, numValueOf.toString());
            nh.u uVar = playerLayerOverlayView.j;
            if (uVar == null) {
                uVar = null;
            }
            og.i0 i0Var = uVar.f29189a.f33405s;
            (i0Var != null ? i0Var : null).s();
        } else {
            try {
                AudioManager audioManager2 = playerLayerOverlayView.f33778i;
                if (audioManager2 == null) {
                    audioManager2 = null;
                }
                int iMax2 = Math.max(0, Math.min(i10, audioManager2.getStreamMaxVolume(3)));
                AudioManager audioManager3 = playerLayerOverlayView.f33778i;
                if (audioManager3 != null) {
                    audioManager = audioManager3;
                }
                audioManager.setStreamVolume(3, iMax2, 0);
            } catch (SecurityException unused) {
            }
        }
        PlayerLayerOverlayView.b(playerLayerOverlayView.f33771b, playerLayerOverlayView.f33787s);
        playerLayerOverlayView.a(PlayerLayerOverlayView.b.f33791a);
    }
}
