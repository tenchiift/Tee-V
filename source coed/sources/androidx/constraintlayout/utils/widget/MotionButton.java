package androidx.constraintlayout.utils.widget;

import androidx.appcompat.widget.AppCompatButton;

/* JADX INFO: loaded from: classes.dex */
public class MotionButton extends AppCompatButton {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f2280d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f2281e;

    public float getRound() {
        return this.f2281e;
    }

    public float getRoundPercent() {
        return this.f2280d;
    }

    public void setRound(float f10) {
        if (Float.isNaN(f10)) {
            this.f2281e = f10;
            float f11 = this.f2280d;
            this.f2280d = -1.0f;
            setRoundPercent(f11);
            return;
        }
        boolean z10 = this.f2281e != f10;
        this.f2281e = f10;
        if (f10 != 0.0f) {
            setClipToOutline(true);
            getWidth();
            getHeight();
            throw null;
        }
        setClipToOutline(false);
        if (z10) {
            invalidateOutline();
        }
    }

    public void setRoundPercent(float f10) {
        boolean z10 = this.f2280d != f10;
        this.f2280d = f10;
        if (f10 != 0.0f) {
            setClipToOutline(true);
            Math.min(getWidth(), getHeight());
            throw null;
        }
        setClipToOutline(false);
        if (z10) {
            invalidateOutline();
        }
    }
}
