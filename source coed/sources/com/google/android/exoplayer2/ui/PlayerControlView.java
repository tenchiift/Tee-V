package com.google.android.exoplayer2.ui;

import android.os.Looper;
import android.os.SystemClock;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import c5.g1;
import c5.n0;
import c5.q1;
import d7.j0;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public class PlayerControlView extends FrameLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public g1 f10119a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public c5.g f10120b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f10121c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f10122d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f10123e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f10124f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f10125g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f10126h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f10127i;
    public long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f10128k;

    public interface a {
    }

    public interface b {
    }

    static {
        n0.a("goog.exo.ui");
    }

    public final void a(g1 g1Var) {
        int iK = g1Var.k();
        if (iK == 1) {
            this.f10120b.c(g1Var);
        } else if (iK == 4) {
            this.f10120b.e(g1Var, g1Var.h());
        }
        this.f10120b.f(g1Var, true);
    }

    public final void b() {
        removeCallbacks(null);
        if (this.f10124f <= 0) {
            this.j = -9223372036854775807L;
            return;
        }
        long jUptimeMillis = SystemClock.uptimeMillis();
        long j = this.f10124f;
        this.j = jUptimeMillis + j;
        if (this.f10121c) {
            postDelayed(null, j);
        }
    }

    public final boolean c() {
        return getVisibility() == 0;
    }

    public final void d() {
        g1 g1Var;
        if (c() && this.f10121c && (g1Var = this.f10119a) != null) {
            g1Var.p(4);
            g1Var.p(6);
            if (g1Var.p(10)) {
                this.f10120b.h();
            }
            if (g1Var.p(11)) {
                this.f10120b.k();
            }
            g1Var.p(8);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        int keyCode = keyEvent.getKeyCode();
        g1 g1Var = this.f10119a;
        if (g1Var == null || !(keyCode == 90 || keyCode == 89 || keyCode == 85 || keyCode == 79 || keyCode == 126 || keyCode == 127 || keyCode == 87 || keyCode == 88)) {
            if (!super.dispatchKeyEvent(keyEvent)) {
                return false;
            }
        } else if (keyEvent.getAction() == 0) {
            if (keyCode == 90) {
                if (g1Var.k() != 4) {
                    this.f10120b.d(g1Var);
                }
            } else if (keyCode == 89) {
                this.f10120b.i(g1Var);
            } else if (keyEvent.getRepeatCount() == 0) {
                if (keyCode == 79 || keyCode == 85) {
                    int iK = g1Var.k();
                    if (iK == 1 || iK == 4 || !g1Var.B()) {
                        a(g1Var);
                    } else {
                        this.f10120b.f(g1Var, false);
                    }
                } else if (keyCode == 87) {
                    this.f10120b.g(g1Var);
                } else if (keyCode == 88) {
                    this.f10120b.b(g1Var);
                } else if (keyCode == 126) {
                    a(g1Var);
                } else if (keyCode == 127) {
                    this.f10120b.f(g1Var, false);
                }
            }
        }
        return true;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getAction() == 0) {
            removeCallbacks(null);
        } else if (motionEvent.getAction() == 1) {
            b();
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0038 A[EDGE_INSN: B:17:0x0038->B:18:0x0039 BREAK  A[LOOP:0: B:11:0x0021->B:15:0x0033]] */
    public final void e() {
        boolean z10;
        g1 g1Var = this.f10119a;
        if (g1Var == null) {
            return;
        }
        long J = 0;
        if (!this.f10122d) {
            z10 = false;
            break;
        }
        q1 q1VarT = g1Var.t();
        if (q1VarT.o() <= 100) {
            int iO = q1VarT.o();
            int i10 = 0;
            while (true) {
                if (i10 >= iO) {
                    z10 = true;
                    break;
                } else {
                    if (q1VarT.m(i10, null, 0L).f5235n == -9223372036854775807L) {
                        z10 = false;
                        break;
                    }
                    i10++;
                }
            }
        } else {
            z10 = false;
            break;
        }
        this.f10123e = z10;
        this.f10128k = 0L;
        q1 q1VarT2 = g1Var.t();
        if (!q1VarT2.p()) {
            int iH = g1Var.h();
            boolean z11 = this.f10123e;
            int i11 = z11 ? 0 : iH;
            if (i11 <= (z11 ? q1VarT2.o() - 1 : iH)) {
                if (i11 == iH) {
                    this.f10128k = c5.f.c(0L);
                }
                q1VarT2.n(i11, null);
                throw null;
            }
        }
        UUID uuid = c5.f.f4985a;
        if (c() && this.f10121c) {
            g1 g1Var2 = this.f10119a;
            if (g1Var2 != null) {
                J = g1Var2.J() + this.f10128k;
                g1Var2.M();
            }
            removeCallbacks(null);
            int iK = g1Var2 == null ? 1 : g1Var2.k();
            if (g1Var2 != null && g1Var2.isPlaying()) {
                long jMin = Math.min(1000L, 1000 - (J % 1000));
                float f10 = g1Var2.getPlaybackParameters().f4993a;
                postDelayed(null, j0.l(f10 > 0.0f ? (long) (jMin / f10) : 1000L, this.f10125g, 1000L));
            } else {
                if (iK == 4 || iK == 1) {
                    return;
                }
                postDelayed(null, 1000L);
            }
        }
    }

    public g1 getPlayer() {
        return this.f10119a;
    }

    public int getRepeatToggleModes() {
        return this.f10126h;
    }

    public boolean getShowShuffleButton() {
        return this.f10127i;
    }

    public int getShowTimeoutMs() {
        return this.f10124f;
    }

    public boolean getShowVrButton() {
        return false;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        g1 g1Var;
        super.onAttachedToWindow();
        this.f10121c = true;
        long j = this.j;
        if (j != -9223372036854775807L) {
            long jUptimeMillis = j - SystemClock.uptimeMillis();
            if (jUptimeMillis > 0) {
                postDelayed(null, jUptimeMillis);
            } else if (c()) {
                setVisibility(8);
                throw null;
            }
        } else if (c()) {
            b();
        }
        if (c() && this.f10121c && (g1Var = this.f10119a) != null && g1Var.k() != 4 && this.f10119a.k() != 1) {
            this.f10119a.B();
        }
        d();
        c();
        c();
        e();
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        this.f10121c = false;
        removeCallbacks(null);
        removeCallbacks(null);
    }

    @Deprecated
    public void setControlDispatcher(c5.g gVar) {
        if (this.f10120b != gVar) {
            this.f10120b = gVar;
            d();
        }
    }

    public void setPlayer(g1 g1Var) {
        g1 g1Var2;
        d7.a.d(Looper.myLooper() == Looper.getMainLooper());
        d7.a.b(g1Var == null || g1Var.v() == Looper.getMainLooper());
        g1 g1Var3 = this.f10119a;
        if (g1Var3 == g1Var) {
            return;
        }
        if (g1Var3 != null) {
            g1Var3.n(null);
        }
        this.f10119a = g1Var;
        if (g1Var != null) {
            g1Var.d(null);
        }
        if (c() && this.f10121c && (g1Var2 = this.f10119a) != null && g1Var2.k() != 4 && this.f10119a.k() != 1) {
            this.f10119a.B();
        }
        d();
        c();
        c();
        e();
    }

    public void setProgressUpdateListener(a aVar) {
    }

    public void setRepeatToggleModes(int i10) {
        this.f10126h = i10;
        g1 g1Var = this.f10119a;
        if (g1Var != null) {
            int iW = g1Var.w();
            if (i10 == 0 && iW != 0) {
                this.f10120b.j(this.f10119a, 0);
            } else if (i10 == 1 && iW == 2) {
                this.f10120b.j(this.f10119a, 1);
            } else if (i10 == 2 && iW == 1) {
                this.f10120b.j(this.f10119a, 2);
            }
        }
        c();
    }

    public void setShowFastForwardButton(boolean z10) {
        d();
    }

    public void setShowMultiWindowTimeBar(boolean z10) {
        this.f10122d = z10;
        e();
    }

    public void setShowNextButton(boolean z10) {
        d();
    }

    public void setShowPreviousButton(boolean z10) {
        d();
    }

    public void setShowRewindButton(boolean z10) {
        d();
    }

    public void setShowShuffleButton(boolean z10) {
        this.f10127i = z10;
        c();
    }

    public void setShowTimeoutMs(int i10) {
        this.f10124f = i10;
        if (c()) {
            b();
        }
    }

    public void setShowVrButton(boolean z10) {
    }

    public void setTimeBarMinUpdateInterval(int i10) {
        this.f10125g = j0.k(i10, 16, 1000);
    }

    public void setVrButtonListener(View.OnClickListener onClickListener) {
    }
}
