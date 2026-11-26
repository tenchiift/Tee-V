package n7;

import android.annotation.TargetApi;
import android.graphics.Bitmap;
import android.widget.ImageView;
import android.widget.TextView;
import com.google.android.gms.cast.framework.media.widget.ExpandedControllerActivity;

/* JADX INFO: loaded from: classes.dex */
public final class e implements l7.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ExpandedControllerActivity f28919a;

    public e(ExpandedControllerActivity expandedControllerActivity) {
        this.f28919a = expandedControllerActivity;
    }

    @Override // l7.a
    @TargetApi(23)
    public final void f(Bitmap bitmap) {
        if (bitmap != null) {
            ExpandedControllerActivity expandedControllerActivity = this.f28919a;
            TextView textView = expandedControllerActivity.K;
            if (textView != null) {
                textView.setVisibility(8);
            }
            ImageView imageView = expandedControllerActivity.J;
            if (imageView != null) {
                imageView.setVisibility(0);
                expandedControllerActivity.J.setImageBitmap(bitmap);
            }
        }
    }
}
