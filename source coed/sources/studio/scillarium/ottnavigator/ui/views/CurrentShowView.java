package studio.scillarium.ottnavigator.ui.views;

import android.annotation.SuppressLint;
import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import ng.h;
import studio.scillarium.ottnavigator.R;
import vh.j1;

/* JADX INFO: loaded from: classes4.dex */
public class CurrentShowView extends LinearLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TextView f33697a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final LiveProgressView f33698b;

    public CurrentShowView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public CurrentShowView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, 0);
        setOrientation(0);
        View.inflate(context, a(), this);
        this.f33697a = (TextView) findViewById(R.id.current_show_at);
        this.f33698b = (LiveProgressView) findViewById(R.id.live_progress_line);
    }

    public int a() {
        return R.layout.current_show_view;
    }

    @SuppressLint({"SetTextI18n"})
    public final void b(h hVar, boolean z10) {
        if (hVar == null || hVar.x()) {
            setVisibility(8);
            return;
        }
        setVisibility(0);
        this.f33697a.setText(j1.f(hVar.u(), j1.f35898a) + aw.ky + j1.f(hVar.v(), j1.f35898a));
        if (!z10) {
            this.f33698b.setVisibility(8);
        } else {
            this.f33698b.b(hVar, 0L);
            this.f33698b.setVisibility(0);
        }
    }
}
