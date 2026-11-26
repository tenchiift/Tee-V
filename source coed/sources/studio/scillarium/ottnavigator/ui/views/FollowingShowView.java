package studio.scillarium.ottnavigator.ui.views;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.applovin.impl.ya;
import nh.u;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class FollowingShowView extends LinearLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TextView f33699a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final TextView f33700b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final TextView f33701c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public u f33702d;

    public FollowingShowView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        setOrientation(0);
        View.inflate(context, R.layout.following_show_view, this);
        this.f33699a = (TextView) findViewById(R.id.following_show_at);
        TextView textView = (TextView) findViewById(R.id.following_show_title);
        this.f33700b = textView;
        textView.setOnClickListener(new ya(this, 3));
        this.f33701c = (TextView) findViewById(R.id.following_show_after);
    }
}
