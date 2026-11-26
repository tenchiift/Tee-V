package studio.scillarium.ottnavigator.ui;

import android.content.Context;
import android.util.AttributeSet;
import android.widget.FrameLayout;
import androidx.mediarouter.app.MediaRouteButton;
import kg.g3;
import kg.v0;

/* JADX INFO: loaded from: classes4.dex */
public final class CastProxy extends FrameLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final MediaRouteButton f33640a;

    public CastProxy(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        if (isInEditMode() || !v0.a.f26949m || !g3.D1.l(true)) {
            this.f33640a = null;
            return;
        }
        MediaRouteButton mediaRouteButton = new MediaRouteButton(context);
        mediaRouteButton.setClickable(true);
        mediaRouteButton.setFocusable(false);
        this.f33640a = mediaRouteButton;
        addView(mediaRouteButton, new FrameLayout.LayoutParams(-1, -1));
    }

    public final MediaRouteButton getButton() {
        return this.f33640a;
    }
}
