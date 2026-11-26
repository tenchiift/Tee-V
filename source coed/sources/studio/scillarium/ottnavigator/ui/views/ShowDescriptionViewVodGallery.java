package studio.scillarium.ottnavigator.ui.views;

import android.content.Context;
import android.util.AttributeSet;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class ShowDescriptionViewVodGallery extends ShowDescriptionView {
    public ShowDescriptionViewVodGallery(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        setPosterAllowedAlways(true);
        setDescriptionManualScrollAllowed(false);
    }

    @Override // studio.scillarium.ottnavigator.ui.views.ShowDescriptionView
    public final void f() {
    }

    @Override // studio.scillarium.ottnavigator.ui.views.ShowDescriptionView
    public final int g() {
        return R.layout.show_desc_view_vod_gallery;
    }

    @Override // studio.scillarium.ottnavigator.ui.views.ShowDescriptionView
    public void setLargePreview(boolean z10) {
    }
}
