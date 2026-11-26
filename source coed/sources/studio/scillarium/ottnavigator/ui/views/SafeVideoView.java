package studio.scillarium.ottnavigator.ui.views;

import ag.g0;
import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.VideoView;

/* JADX INFO: loaded from: classes4.dex */
public final class SafeVideoView extends VideoView {
    public SafeVideoView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 4);
    }

    public SafeVideoView(Context context, AttributeSet attributeSet, int i10) {
        super(context, (i10 & 2) != 0 ? null : attributeSet, 0);
    }

    @Override // android.widget.VideoView, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        try {
            super.onLayout(z10, i10, i11, i12, i13);
        } catch (IllegalArgumentException e10) {
            g0.b(e10, null);
        }
    }

    @Override // android.widget.VideoView, android.view.SurfaceView, android.view.View
    public final void onMeasure(int i10, int i11) {
        try {
            super.onMeasure(i10, i11);
        } catch (IllegalArgumentException e10) {
            g0.b(e10, null);
            setMeasuredDimension(View.MeasureSpec.getSize(i10), View.MeasureSpec.getSize(i11));
        }
    }
}
