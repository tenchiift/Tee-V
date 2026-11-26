package studio.scillarium.ottnavigator.ui.views;

import android.content.Context;
import android.util.AttributeSet;
import android.view.animation.LinearInterpolator;
import android.widget.Scroller;
import android.widget.TextView;
import androidx.appcompat.widget.r0;
import com.unity3d.services.core.di.ServiceProvider;
import kg.g3;
import kotlin.jvm.internal.l;
import studio.scillarium.ottnavigator.ui.views.ScrollingTextView;

/* JADX INFO: loaded from: classes4.dex */
public final class ScrollingTextView extends OutlineTextView implements Runnable {
    public static final /* synthetic */ int j = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Scroller f33802e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final float f33803f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f33804g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f33805h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f33806i;

    public ScrollingTextView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        this.f33803f = 1.0f;
        int iT = isInEditMode() ? -1 : (int) g3.f26762v0.t(true);
        this.f33803f = iT <= 0 ? 1000.0f : 100.0f / iT;
        Scroller scroller = new Scroller(context, new LinearInterpolator());
        this.f33802e = scroller;
        setScroller(scroller);
    }

    public final void a() {
        int height = (getHeight() - getPaddingBottom()) - getPaddingTop();
        float lineHeight = getLineHeight();
        float f10 = height / lineHeight;
        if (getLineCount() > f10) {
            final int lineCount = (int) ((getLineCount() - f10) * lineHeight);
            float f11 = this.f33803f;
            final int i10 = (int) (lineCount * 25.0f * f11);
            scrollTo(0, 0);
            this.f33804g = true;
            postDelayed(new Runnable() { // from class: rh.n
                @Override // java.lang.Runnable
                public final void run() {
                    ScrollingTextView scrollingTextView = this.f32225a;
                    if (scrollingTextView.f33804g && scrollingTextView.isAttachedToWindow()) {
                        scrollingTextView.f33804g = false;
                        scrollingTextView.scrollBy(0, 1);
                        Scroller scroller = scrollingTextView.f33802e;
                        if (scroller != null) {
                            scroller.startScroll(0, 0, 0, lineCount, i10);
                        }
                    }
                }
            }, (long) (ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT * f11));
        }
    }

    @Override // android.widget.TextView, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        super.onLayout(z10, i10, i11, i12, i13);
        Scroller scroller = this.f33802e;
        if (scroller == null || !scroller.isFinished() || this.f33804g) {
            return;
        }
        a();
        if (this.f33806i) {
            return;
        }
        this.f33806i = true;
        postDelayed(this, 1000L);
    }

    @Override // java.lang.Runnable
    public final void run() {
        if (!isAttachedToWindow()) {
            this.f33806i = false;
            return;
        }
        Scroller scroller = this.f33802e;
        if (scroller != null && scroller.isFinished() && !this.f33804g && getVisibility() == 0 && !this.f33805h) {
            this.f33805h = true;
            postDelayed(new r0(this, 2), (long) (10000 * this.f33803f));
        }
        postDelayed(this, 1000L);
    }

    @Override // android.widget.TextView
    public final void setText(CharSequence charSequence, TextView.BufferType bufferType) {
        String string = getText().toString();
        super.setText(charSequence, bufferType);
        if (l.a(string, charSequence.toString())) {
            return;
        }
        Scroller scroller = this.f33802e;
        if (scroller != null) {
            scroller.abortAnimation();
        }
        this.f33804g = false;
        this.f33805h = false;
        scrollTo(0, 0);
    }
}
