package androidx.mediarouter.app;

import android.content.Context;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.drawable.AnimationDrawable;
import android.util.AttributeSet;
import android.view.View;
import androidx.appcompat.widget.AppCompatImageButton;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
class MediaRouteExpandCollapseButton extends AppCompatImageButton {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final AnimationDrawable f3130d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final AnimationDrawable f3131e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f3132f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f3133g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f3134h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public View.OnClickListener f3135i;

    public MediaRouteExpandCollapseButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        AnimationDrawable animationDrawable = (AnimationDrawable) context.getDrawable(R.drawable.mr_group_expand);
        this.f3130d = animationDrawable;
        AnimationDrawable animationDrawable2 = (AnimationDrawable) context.getDrawable(R.drawable.mr_group_collapse);
        this.f3131e = animationDrawable2;
        PorterDuffColorFilter porterDuffColorFilter = new PorterDuffColorFilter(q.b(context), PorterDuff.Mode.SRC_IN);
        animationDrawable.setColorFilter(porterDuffColorFilter);
        animationDrawable2.setColorFilter(porterDuffColorFilter);
        String string = context.getString(R.string.mr_controller_expand_group);
        this.f3132f = string;
        this.f3133g = context.getString(R.string.mr_controller_collapse_group);
        setImageDrawable(animationDrawable.getFrame(0));
        setContentDescription(string);
        super.setOnClickListener(new p(this));
    }

    @Override // android.view.View
    public final void setOnClickListener(View.OnClickListener onClickListener) {
        this.f3135i = onClickListener;
    }
}
