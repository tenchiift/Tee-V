package androidx.mediarouter.app;

import android.R;
import android.content.Context;
import android.graphics.Color;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.util.AttributeSet;
import android.util.Log;
import androidx.appcompat.widget.AppCompatSeekBar;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
class MediaRouteVolumeSlider extends AppCompatSeekBar {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final float f3136b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f3137c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Drawable f3138d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f3139e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f3140f;

    public MediaRouteVolumeSlider(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        this.f3136b = q.c(context);
    }

    public final void a(int i10, int i11) {
        if (this.f3139e != i10) {
            if (Color.alpha(i10) != 255) {
                Log.e("MediaRouteVolumeSlider", "Volume slider progress and thumb color cannot be translucent: #" + Integer.toHexString(i10));
            }
            this.f3139e = i10;
        }
        if (this.f3140f != i11) {
            if (Color.alpha(i11) != 255) {
                Log.e("MediaRouteVolumeSlider", "Volume slider background color cannot be translucent: #" + Integer.toHexString(i11));
            }
            this.f3140f = i11;
        }
    }

    public final void b(boolean z10) {
        if (this.f3137c == z10) {
            return;
        }
        this.f3137c = z10;
        super.setThumb(z10 ? null : this.f3138d);
    }

    @Override // androidx.appcompat.widget.AppCompatSeekBar, android.widget.AbsSeekBar, android.widget.ProgressBar, android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        int i10 = isEnabled() ? SnappyFramed.STREAM_IDENTIFIER_FLAG : (int) (this.f3136b * 255.0f);
        Drawable drawable = this.f3138d;
        int i11 = this.f3139e;
        PorterDuff.Mode mode = PorterDuff.Mode.SRC_IN;
        drawable.setColorFilter(i11, mode);
        this.f3138d.setAlpha(i10);
        Drawable progressDrawable = getProgressDrawable();
        if (progressDrawable instanceof LayerDrawable) {
            LayerDrawable layerDrawable = (LayerDrawable) getProgressDrawable();
            Drawable drawableFindDrawableByLayerId = layerDrawable.findDrawableByLayerId(R.id.progress);
            layerDrawable.findDrawableByLayerId(R.id.background).setColorFilter(this.f3140f, mode);
            progressDrawable = drawableFindDrawableByLayerId;
        }
        progressDrawable.setColorFilter(this.f3139e, mode);
        progressDrawable.setAlpha(i10);
    }

    @Override // android.widget.AbsSeekBar
    public final void setThumb(Drawable drawable) {
        this.f3138d = drawable;
        if (this.f3137c) {
            drawable = null;
        }
        super.setThumb(drawable);
    }
}
