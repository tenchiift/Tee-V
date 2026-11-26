package studio.scillarium.ottnavigator.ui.views;

import android.content.Context;
import android.util.AttributeSet;
import android.view.SurfaceView;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import kotlin.jvm.internal.l;
import studio.scillarium.ottnavigator.R;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class ShowDescriptionViewHor extends ShowDescriptionView {
    public int V;
    public int W;

    public ShowDescriptionViewHor(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        this.V = 220;
        this.W = 120;
        setPosterAllowedAlways(true);
    }

    @Override // studio.scillarium.ottnavigator.ui.views.ShowDescriptionView
    public final void f() {
        ViewGroup.LayoutParams layoutParams;
        SurfaceView surfaceView;
        if (getVideoPreviewAllowed() && l.a(getShowVideoPreview(), Boolean.TRUE) && !getMediaVideoSizeInitialized()) {
            setMediaVideoSizeInitialized(true);
            ViewGroup viewGroup = (ViewGroup) findViewById(R.id.media_holder);
            ViewGroup.LayoutParams layoutParams2 = viewGroup.getLayoutParams();
            boolean z10 = m1.f35931a;
            layoutParams2.width = m1.m(this.V);
            int codecForPreview = getCodecForPreview();
            if (codecForPreview == 1 || codecForPreview == 3) {
                surfaceView = new SurfaceView(getContext());
            } else {
                surfaceView = new SafeVideoView(getContext(), null, 6);
                surfaceView.setClickable(false);
                surfaceView.setFocusable(false);
                surfaceView.setEnabled(false);
            }
            surfaceView.setZOrderMediaOverlay(true);
            surfaceView.setAlpha(0.0f);
            setVideoPreview(surfaceView);
            viewGroup.addView(surfaceView, new FrameLayout.LayoutParams(-1, m1.m(this.W), 17));
        }
        if (!getMediaSizeInitialized()) {
            ImageView poster = getPoster();
            if (poster != null && (layoutParams = poster.getLayoutParams()) != null) {
                boolean z11 = m1.f35931a;
                layoutParams.width = m1.m(this.V);
                layoutParams.height = m1.m(this.W);
            }
            setMediaSizeInitialized(true);
        }
        super.f();
    }

    @Override // studio.scillarium.ottnavigator.ui.views.ShowDescriptionView
    public final int g() {
        return R.layout.show_desc_view_h;
    }

    @Override // studio.scillarium.ottnavigator.ui.views.ShowDescriptionView
    public void setLargePreview(boolean z10) {
        ViewGroup.LayoutParams layoutParams;
        set_largePreview(z10);
        this.V = get_largePreview() ? 352 : 220;
        this.W = get_largePreview() ? 192 : 120;
        ViewGroup.LayoutParams layoutParams2 = getHolder().getLayoutParams();
        if (layoutParams2 != null) {
            boolean z11 = m1.f35931a;
            layoutParams2.height = m1.m(this.W);
        }
        ImageView poster = getPoster();
        if (poster == null || (layoutParams = poster.getLayoutParams()) == null) {
            return;
        }
        boolean z12 = m1.f35931a;
        layoutParams.width = m1.m(this.V);
        layoutParams.height = m1.m(this.W);
    }
}
