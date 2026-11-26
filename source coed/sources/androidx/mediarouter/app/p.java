package androidx.mediarouter.app;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class p implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ MediaRouteExpandCollapseButton f3342a;

    public p(MediaRouteExpandCollapseButton mediaRouteExpandCollapseButton) {
        this.f3342a = mediaRouteExpandCollapseButton;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        MediaRouteExpandCollapseButton mediaRouteExpandCollapseButton = this.f3342a;
        boolean z10 = mediaRouteExpandCollapseButton.f3134h;
        mediaRouteExpandCollapseButton.f3134h = !z10;
        if (z10) {
            mediaRouteExpandCollapseButton.setImageDrawable(mediaRouteExpandCollapseButton.f3131e);
            mediaRouteExpandCollapseButton.f3131e.start();
            mediaRouteExpandCollapseButton.setContentDescription(mediaRouteExpandCollapseButton.f3132f);
        } else {
            mediaRouteExpandCollapseButton.setImageDrawable(mediaRouteExpandCollapseButton.f3130d);
            mediaRouteExpandCollapseButton.f3130d.start();
            mediaRouteExpandCollapseButton.setContentDescription(mediaRouteExpandCollapseButton.f3133g);
        }
        View.OnClickListener onClickListener = mediaRouteExpandCollapseButton.f3135i;
        if (onClickListener != null) {
            onClickListener.onClick(view);
        }
    }
}
