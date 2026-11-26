package com.google.android.exoplayer2.ui;

import android.graphics.BitmapFactory;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Looper;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import c5.d1;
import c5.g1;
import d7.s;
import e7.q;
import java.util.ArrayList;
import java.util.List;
import org.checkerframework.checker.nullness.qual.EnsuresNonNullIf;
import q9.r;

/* JADX INFO: loaded from: classes.dex */
public class StyledPlayerView extends FrameLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public g1 f10144a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f10145b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f10146c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Drawable f10147d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f10148e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f10149f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f10150g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f10151h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f10152i;
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f10153k;

    public final void a() {
        g1 g1Var = this.f10144a;
        if (!(g1Var != null && g1Var.a() && this.f10144a.B() && this.f10152i) && c()) {
            throw null;
        }
    }

    public final void b() {
        g1 g1Var = this.f10144a;
        if (g1Var == null || g1Var.r().f9692a == 0) {
            return;
        }
        b7.g gVarY = g1Var.y();
        for (int i10 = 0; i10 < gVarY.f4556a; i10++) {
            b7.f fVar = gVarY.f4557b[i10];
            if (fVar != null) {
                for (int i11 = 0; i11 < fVar.length(); i11++) {
                    if (s.h(fVar.b(i11).f9425l) == 2) {
                        return;
                    }
                }
            }
        }
        if (this.f10146c) {
            d7.a.e(null);
            byte[] bArr = g1Var.P().f5279f;
            if (bArr != null) {
                BitmapDrawable bitmapDrawable = new BitmapDrawable(getResources(), BitmapFactory.decodeByteArray(bArr, 0, bArr.length));
                int intrinsicWidth = bitmapDrawable.getIntrinsicWidth();
                int intrinsicHeight = bitmapDrawable.getIntrinsicHeight();
                if (intrinsicWidth > 0 && intrinsicHeight > 0) {
                    throw null;
                }
            }
            Drawable drawable = this.f10147d;
            if (drawable != null) {
                int intrinsicWidth2 = drawable.getIntrinsicWidth();
                int intrinsicHeight2 = drawable.getIntrinsicHeight();
                if (intrinsicWidth2 > 0 && intrinsicHeight2 > 0) {
                    throw null;
                }
            }
        }
    }

    @EnsuresNonNullIf(expression = {"controller"}, result = true)
    public final boolean c() {
        if (!this.f10145b) {
            return false;
        }
        d7.a.e(null);
        return true;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        g1 g1Var = this.f10144a;
        if (g1Var != null && g1Var.a()) {
            return super.dispatchKeyEvent(keyEvent);
        }
        int keyCode = keyEvent.getKeyCode();
        boolean z10 = keyCode == 19 || keyCode == 270 || keyCode == 22 || keyCode == 271 || keyCode == 20 || keyCode == 269 || keyCode == 21 || keyCode == 268 || keyCode == 23;
        if ((z10 && c()) || c()) {
            throw null;
        }
        if (super.dispatchKeyEvent(keyEvent)) {
            a();
            return true;
        }
        if (z10 && c()) {
            a();
        }
        return false;
    }

    public List<Object> getAdOverlayInfos() {
        return r.H(new ArrayList());
    }

    public ViewGroup getAdViewGroup() {
        d7.a.f(null, "exo_ad_overlay must be present for ad playback");
        return null;
    }

    public boolean getControllerAutoShow() {
        return this.f10151h;
    }

    public boolean getControllerHideOnTouch() {
        return this.j;
    }

    public int getControllerShowTimeoutMs() {
        return this.f10150g;
    }

    public Drawable getDefaultArtwork() {
        return this.f10147d;
    }

    public FrameLayout getOverlayFrameLayout() {
        return null;
    }

    public g1 getPlayer() {
        return this.f10144a;
    }

    public int getResizeMode() {
        d7.a.e(null);
        throw null;
    }

    public SubtitleView getSubtitleView() {
        return null;
    }

    public boolean getUseArtwork() {
        return this.f10146c;
    }

    public boolean getUseController() {
        return this.f10145b;
    }

    public View getVideoSurfaceView() {
        return null;
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        if (c() && this.f10144a != null) {
            int action = motionEvent.getAction();
            if (action == 0) {
                this.f10153k = true;
                return true;
            }
            if (action == 1 && this.f10153k) {
                this.f10153k = false;
                performClick();
                return false;
            }
        }
        return false;
    }

    @Override // android.view.View
    public final boolean onTrackballEvent(MotionEvent motionEvent) {
        if (!c() || this.f10144a == null) {
            return false;
        }
        a();
        return true;
    }

    @Override // android.view.View
    public final boolean performClick() {
        super.performClick();
        if (!c() || this.f10144a == null) {
            return false;
        }
        throw null;
    }

    public void setAspectRatioListener(AspectRatioFrameLayout.a aVar) {
        d7.a.e(null);
        throw null;
    }

    @Deprecated
    public void setControlDispatcher(c5.g gVar) {
        d7.a.e(null);
        throw null;
    }

    public void setControllerAutoShow(boolean z10) {
        this.f10151h = z10;
    }

    public void setControllerHideDuringAds(boolean z10) {
        this.f10152i = z10;
    }

    public void setControllerHideOnTouch(boolean z10) {
        d7.a.e(null);
        this.j = z10;
        setContentDescription(null);
    }

    public void setControllerOnFullScreenModeChangedListener(StyledPlayerControlView.a aVar) {
        d7.a.e(null);
        throw null;
    }

    public void setControllerShowTimeoutMs(int i10) {
        d7.a.e(null);
        this.f10150g = i10;
        throw null;
    }

    public void setControllerVisibilityListener(StyledPlayerControlView.c cVar) {
        d7.a.e(null);
        if (cVar != null) {
            throw null;
        }
    }

    public void setCustomErrorMessage(CharSequence charSequence) {
        d7.a.d(false);
    }

    public void setDefaultArtwork(Drawable drawable) {
        if (this.f10147d != drawable) {
            this.f10147d = drawable;
            b();
        }
    }

    public void setErrorMessageProvider(d7.h<? super d1> hVar) {
    }

    public void setKeepContentOnPlayerReset(boolean z10) {
        if (this.f10149f != z10) {
            this.f10149f = z10;
            b();
        }
    }

    public void setPlayer(g1 g1Var) {
        d7.a.d(Looper.myLooper() == Looper.getMainLooper());
        d7.a.b(g1Var == null || g1Var.v() == Looper.getMainLooper());
        g1 g1Var2 = this.f10144a;
        if (g1Var2 == g1Var) {
            return;
        }
        if (g1Var2 != null) {
            g1Var2.n(null);
        }
        this.f10144a = g1Var;
        if (c()) {
            throw null;
        }
        b();
        if (g1Var != null) {
            if (g1Var.p(26)) {
                g1 g1Var3 = this.f10144a;
                int i10 = (g1Var3 != null ? g1Var3.G() : q.f22432e).f22433a;
            }
            g1Var.d(null);
            a();
        }
    }

    public void setRepeatToggleModes(int i10) {
        d7.a.e(null);
        throw null;
    }

    public void setResizeMode(int i10) {
        d7.a.e(null);
        throw null;
    }

    public void setShowBuffering(int i10) {
        if (this.f10148e != i10) {
            this.f10148e = i10;
        }
    }

    public void setShowFastForwardButton(boolean z10) {
        d7.a.e(null);
        throw null;
    }

    public void setShowMultiWindowTimeBar(boolean z10) {
        d7.a.e(null);
        throw null;
    }

    public void setShowNextButton(boolean z10) {
        d7.a.e(null);
        throw null;
    }

    public void setShowPreviousButton(boolean z10) {
        d7.a.e(null);
        throw null;
    }

    public void setShowRewindButton(boolean z10) {
        d7.a.e(null);
        throw null;
    }

    public void setShowShuffleButton(boolean z10) {
        d7.a.e(null);
        throw null;
    }

    public void setShowSubtitleButton(boolean z10) {
        d7.a.e(null);
        throw null;
    }

    public void setShowVrButton(boolean z10) {
        d7.a.e(null);
        throw null;
    }

    public void setShutterBackgroundColor(int i10) {
    }

    public void setUseArtwork(boolean z10) {
        d7.a.d(!z10);
        if (this.f10146c != z10) {
            this.f10146c = z10;
            b();
        }
    }

    public void setUseController(boolean z10) {
        d7.a.d(!z10);
        if (this.f10145b == z10) {
            return;
        }
        this.f10145b = z10;
        if (c()) {
            throw null;
        }
        setContentDescription(null);
    }

    @Override // android.view.View
    public void setVisibility(int i10) {
        super.setVisibility(i10);
    }
}
