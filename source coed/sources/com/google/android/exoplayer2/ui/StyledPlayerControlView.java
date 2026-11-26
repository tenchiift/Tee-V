package com.google.android.exoplayer2.ui;

import android.os.Looper;
import android.view.KeyEvent;
import android.view.View;
import android.widget.FrameLayout;
import c5.f1;
import c5.g1;
import c5.n;
import c5.n0;
import c5.q0;
import c5.q1;
import d7.j0;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public class StyledPlayerControlView extends FrameLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public g1 f10139a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public c5.g f10140b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f10141c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f10142d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f10143e;

    public interface a {
    }

    public interface b {
    }

    public interface c {
    }

    static {
        n0.a("goog.exo.ui");
    }

    private void setPlaybackSpeed(float f10) {
        g1 g1Var = this.f10139a;
        if (g1Var == null) {
            return;
        }
        this.f10140b.a(g1Var, new f1(f10, g1Var.getPlaybackParameters().f4994b));
    }

    public final void a(g1 g1Var) {
        int iK = g1Var.k();
        if (iK == 1) {
            this.f10140b.c(g1Var);
        } else if (iK == 4) {
            this.f10140b.e(g1Var, g1Var.h());
        }
        this.f10140b.f(g1Var, true);
    }

    public final boolean b() {
        return getVisibility() == 0;
    }

    public final void c() {
        if (b()) {
            throw null;
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        int keyCode = keyEvent.getKeyCode();
        g1 g1Var = this.f10139a;
        if (g1Var == null || !(keyCode == 90 || keyCode == 89 || keyCode == 85 || keyCode == 79 || keyCode == 126 || keyCode == 127 || keyCode == 87 || keyCode == 88)) {
            if (!super.dispatchKeyEvent(keyEvent)) {
                return false;
            }
        } else if (keyEvent.getAction() == 0) {
            if (keyCode == 90) {
                if (g1Var.k() != 4) {
                    this.f10140b.d(g1Var);
                }
            } else if (keyCode == 89) {
                this.f10140b.i(g1Var);
            } else if (keyEvent.getRepeatCount() == 0) {
                if (keyCode == 79 || keyCode == 85) {
                    int iK = g1Var.k();
                    if (iK == 1 || iK == 4 || !g1Var.B()) {
                        a(g1Var);
                    } else {
                        this.f10140b.f(g1Var, false);
                    }
                } else if (keyCode == 87) {
                    this.f10140b.g(g1Var);
                } else if (keyCode == 88) {
                    this.f10140b.b(g1Var);
                } else if (keyCode == 126) {
                    a(g1Var);
                } else if (keyCode == 127) {
                    this.f10140b.f(g1Var, false);
                }
            }
        }
        return true;
    }

    public g1 getPlayer() {
        return this.f10139a;
    }

    public int getRepeatToggleModes() {
        return this.f10143e;
    }

    public boolean getShowShuffleButton() {
        throw null;
    }

    public boolean getShowSubtitleButton() {
        throw null;
    }

    public int getShowTimeoutMs() {
        return this.f10142d;
    }

    public boolean getShowVrButton() {
        throw null;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        throw null;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        throw null;
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        super.onLayout(z10, i10, i11, i12, i13);
        throw null;
    }

    public void setAnimationEnabled(boolean z10) {
        throw null;
    }

    @Deprecated
    public void setControlDispatcher(c5.g gVar) {
        if (this.f10140b != gVar) {
            this.f10140b = gVar;
            c();
        }
    }

    public void setOnFullScreenModeChangedListener(a aVar) {
    }

    public void setPlayer(g1 g1Var) {
        d7.a.d(Looper.myLooper() == Looper.getMainLooper());
        d7.a.b(g1Var == null || g1Var.v() == Looper.getMainLooper());
        g1 g1Var2 = this.f10139a;
        if (g1Var2 == g1Var) {
            return;
        }
        if (g1Var2 != null) {
            g1Var2.n(null);
        }
        this.f10139a = g1Var;
        if (g1Var != null) {
            g1Var.d(null);
        }
        if (g1Var instanceof q0) {
            g1Var = null;
        }
        if (g1Var instanceof n) {
            ((n) g1Var).e();
        }
        b();
        c();
        b();
        b();
        throw null;
    }

    public void setProgressUpdateListener(b bVar) {
    }

    public void setRepeatToggleModes(int i10) {
        this.f10143e = i10;
        g1 g1Var = this.f10139a;
        if (g1Var != null) {
            int iW = g1Var.w();
            if (i10 == 0 && iW != 0) {
                this.f10140b.j(this.f10139a, 0);
            } else if (i10 == 1 && iW == 2) {
                this.f10140b.j(this.f10139a, 1);
            } else if (i10 == 2 && iW == 1) {
                this.f10140b.j(this.f10139a, 2);
            }
        }
        throw null;
    }

    public void setShowFastForwardButton(boolean z10) {
        throw null;
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0035 A[EDGE_INSN: B:17:0x0035->B:18:0x0036 BREAK  A[LOOP:0: B:11:0x001c->B:15:0x0030]] */
    public void setShowMultiWindowTimeBar(boolean z10) {
        boolean z11;
        g1 g1Var = this.f10139a;
        if (g1Var == null) {
            return;
        }
        if (!z10) {
            z11 = false;
            break;
        }
        q1 q1VarT = g1Var.t();
        if (q1VarT.o() <= 100) {
            int iO = q1VarT.o();
            int i10 = 0;
            while (true) {
                if (i10 >= iO) {
                    z11 = true;
                    break;
                } else {
                    if (q1VarT.m(i10, null, 0L).f5235n == -9223372036854775807L) {
                        z11 = false;
                        break;
                    }
                    i10++;
                }
            }
        } else {
            z11 = false;
            break;
        }
        this.f10141c = z11;
        q1 q1VarT2 = g1Var.t();
        if (!q1VarT2.p()) {
            int iH = g1Var.h();
            boolean z12 = this.f10141c;
            int i11 = z12 ? 0 : iH;
            if (i11 <= (z12 ? q1VarT2.o() - 1 : iH)) {
                if (i11 == iH) {
                    UUID uuid = c5.f.f4985a;
                }
                q1VarT2.n(i11, null);
                throw null;
            }
        }
        UUID uuid2 = c5.f.f4985a;
        if (b()) {
            throw null;
        }
    }

    public void setShowNextButton(boolean z10) {
        throw null;
    }

    public void setShowPreviousButton(boolean z10) {
        throw null;
    }

    public void setShowRewindButton(boolean z10) {
        throw null;
    }

    public void setShowShuffleButton(boolean z10) {
        throw null;
    }

    public void setShowSubtitleButton(boolean z10) {
        throw null;
    }

    public void setShowTimeoutMs(int i10) {
        this.f10142d = i10;
        throw null;
    }

    public void setShowVrButton(boolean z10) {
        throw null;
    }

    public void setTimeBarMinUpdateInterval(int i10) {
        j0.k(i10, 16, 1000);
    }

    public void setVrButtonListener(View.OnClickListener onClickListener) {
    }
}
