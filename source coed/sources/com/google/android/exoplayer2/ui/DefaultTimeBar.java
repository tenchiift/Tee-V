package com.google.android.exoplayer2.ui;

import android.graphics.Canvas;
import android.graphics.Rect;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public class DefaultTimeBar extends View {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f10112a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f10113b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f10114c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f10115d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f10116e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f10117f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f10118g;

    private long getPositionIncrement() {
        long j = this.f10113b;
        if (j != -9223372036854775807L) {
            return j;
        }
        long j10 = this.f10116e;
        if (j10 == -9223372036854775807L) {
            return 0L;
        }
        return j10 / ((long) this.f10112a);
    }

    private String getProgressText() {
        long j = this.f10117f;
        int i10 = j0.f21513a;
        if (j == -9223372036854775807L) {
            j = 0;
        }
        Math.abs(j);
        throw null;
    }

    private long getScrubberPosition() {
        throw null;
    }

    public final void a(long j) {
        long j10 = this.f10116e;
        if (j10 <= 0) {
            return;
        }
        long j11 = this.f10114c ? this.f10115d : this.f10117f;
        long jL = j0.l(j11 + j, 0L, j10);
        if (jL == j11) {
            return;
        }
        if (this.f10114c) {
            if (this.f10115d == jL) {
                throw null;
            }
            this.f10115d = jL;
            throw null;
        }
        this.f10115d = jL;
        this.f10114c = true;
        setPressed(true);
        ViewParent parent = getParent();
        if (parent == null) {
            throw null;
        }
        parent.requestDisallowInterceptTouchEvent(true);
        throw null;
    }

    public final void b() {
        removeCallbacks(null);
        this.f10114c = false;
        setPressed(false);
        ViewParent parent = getParent();
        if (parent != null) {
            parent.requestDisallowInterceptTouchEvent(false);
        }
        invalidate();
        throw null;
    }

    @Override // android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
    }

    public long getPreferredUpdateDelay() {
        throw null;
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        canvas.save();
        throw null;
    }

    @Override // android.view.View
    public final void onFocusChanged(boolean z10, int i10, Rect rect) {
        super.onFocusChanged(z10, i10, rect);
        if (!this.f10114c || z10) {
            return;
        }
        b();
        throw null;
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(accessibilityEvent);
        if (accessibilityEvent.getEventType() == 4) {
            accessibilityEvent.getText().add(getProgressText());
        }
        accessibilityEvent.setClassName("android.widget.SeekBar");
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setClassName("android.widget.SeekBar");
        accessibilityNodeInfo.setContentDescription(getProgressText());
        if (this.f10116e <= 0) {
            return;
        }
        if (j0.f21513a >= 21) {
            accessibilityNodeInfo.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_FORWARD);
            accessibilityNodeInfo.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_BACKWARD);
        } else {
            accessibilityNodeInfo.addAction(4096);
            accessibilityNodeInfo.addAction(8192);
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:10:0x0017  */
    /* JADX WARN: Code duplicated, block: B:13:0x001c  */
    @Override // android.view.View, android.view.KeyEvent.Callback
    public final boolean onKeyDown(int i10, KeyEvent keyEvent) {
        if (isEnabled()) {
            long positionIncrement = getPositionIncrement();
            if (i10 != 66) {
                switch (i10) {
                    case 21:
                        positionIncrement = -positionIncrement;
                        a(positionIncrement);
                        break;
                    case 22:
                        a(positionIncrement);
                        break;
                    case 23:
                        if (this.f10114c) {
                            b();
                            throw null;
                        }
                        break;
                }
            } else if (this.f10114c) {
                b();
                throw null;
            }
        }
        return super.onKeyDown(i10, keyEvent);
    }

    @Override // android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        getPaddingLeft();
        getPaddingRight();
        throw null;
    }

    @Override // android.view.View
    public final void onMeasure(int i10, int i11) {
        int mode = View.MeasureSpec.getMode(i11);
        int size = View.MeasureSpec.getSize(i11);
        if (mode == 0) {
            size = 0;
        } else if (mode != 1073741824) {
            size = Math.min(0, size);
        }
        setMeasuredDimension(View.MeasureSpec.getSize(i10), size);
    }

    @Override // android.view.View
    public final void onRtlPropertiesChanged(int i10) {
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        if (!isEnabled() || this.f10116e <= 0) {
            return false;
        }
        motionEvent.getX();
        motionEvent.getY();
        throw null;
    }

    @Override // android.view.View
    public final boolean performAccessibilityAction(int i10, Bundle bundle) {
        if (super.performAccessibilityAction(i10, bundle)) {
            return true;
        }
        if (this.f10116e <= 0) {
            return false;
        }
        if (i10 == 8192) {
            a(-getPositionIncrement());
        } else {
            if (i10 != 4096) {
                return false;
            }
            a(getPositionIncrement());
        }
        sendAccessibilityEvent(4);
        return true;
    }

    public void setAdMarkerColor(int i10) {
        throw null;
    }

    public void setBufferedColor(int i10) {
        throw null;
    }

    public void setBufferedPosition(long j) {
        if (this.f10118g == j) {
            return;
        }
        this.f10118g = j;
        throw null;
    }

    public void setDuration(long j) {
        if (this.f10116e == j) {
            return;
        }
        this.f10116e = j;
        if (!this.f10114c || j != -9223372036854775807L) {
            throw null;
        }
        b();
        throw null;
    }

    @Override // android.view.View
    public void setEnabled(boolean z10) {
        super.setEnabled(z10);
        if (!this.f10114c || z10) {
            return;
        }
        b();
        throw null;
    }

    public void setKeyCountIncrement(int i10) {
        d7.a.b(i10 > 0);
        this.f10112a = i10;
        this.f10113b = -9223372036854775807L;
    }

    public void setKeyTimeIncrement(long j) {
        d7.a.b(j > 0);
        this.f10112a = -1;
        this.f10113b = j;
    }

    public void setPlayedAdMarkerColor(int i10) {
        throw null;
    }

    public void setPlayedColor(int i10) {
        throw null;
    }

    public void setPosition(long j) {
        if (this.f10117f == j) {
            return;
        }
        this.f10117f = j;
        setContentDescription(getProgressText());
        throw null;
    }

    public void setScrubberColor(int i10) {
        throw null;
    }

    public void setUnplayedColor(int i10) {
        throw null;
    }
}
