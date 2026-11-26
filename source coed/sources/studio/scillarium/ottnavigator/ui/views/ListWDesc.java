package studio.scillarium.ottnavigator.ui.views;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import kg.f3;
import kg.g3;
import studio.scillarium.ottnavigator.R;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class ListWDesc extends FrameLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ShowDescriptionView f33732a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ShowDescriptionView f33733b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final View f33734c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final RecyclerView f33735d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final View f33736e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final View f33737f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final View f33738g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final View f33739h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TextView f33740i;

    public ListWDesc(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        View.inflate(context, R.layout.list_w_desc, this);
        ShowDescriptionView showDescriptionView = (ShowDescriptionView) findViewById(R.id.item_desc_l);
        this.f33732a = showDescriptionView;
        ShowDescriptionView showDescriptionView2 = (ShowDescriptionView) findViewById(R.id.item_desc_r);
        this.f33733b = showDescriptionView2;
        View viewFindViewById = findViewById(R.id.list_holder_int);
        this.f33734c = viewFindViewById;
        this.f33735d = (RecyclerView) findViewById(R.id.grid);
        this.f33736e = findViewById(R.id.progress_arrow);
        this.f33737f = findViewById(R.id.list_holder_heading);
        this.f33738g = findViewById(R.id.list_holder_heading_left);
        this.f33739h = findViewById(R.id.list_holder_heading_right);
        this.f33740i = (TextView) findViewById(R.id.list_holder_heading_text);
        boolean z10 = m1.f35931a;
        boolean zY = m1.y(m1.l(context));
        int iD = isInEditMode() ? 55 : zY ? 100 : f3.K.d();
        int iD2 = (isInEditMode() || zY) ? -1 : f3.J.d();
        LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) viewFindViewById.getLayoutParams();
        LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) showDescriptionView.getLayoutParams();
        LinearLayout.LayoutParams layoutParams3 = (LinearLayout.LayoutParams) showDescriptionView2.getLayoutParams();
        if (iD2 == -1) {
            layoutParams2.weight = 0.0f;
            float f10 = iD;
            layoutParams3.weight = 100.0f - f10;
            layoutParams.weight = f10;
        } else if (iD2 == 0) {
            float f11 = iD;
            float f12 = (100.0f - f11) / 2.0f;
            layoutParams2.weight = f12;
            layoutParams3.weight = f12;
            layoutParams.weight = f11;
        } else if (iD2 == 1) {
            float f13 = iD;
            layoutParams2.weight = 100.0f - f13;
            layoutParams3.weight = 0.0f;
            layoutParams.weight = f13;
        }
        if (!isInEditMode() && (!g3.f26734q1.l(true) || zY)) {
            showDescriptionView.setVisibility(4);
            showDescriptionView2.setVisibility(4);
        } else if (layoutParams2.weight < 30.0f && layoutParams3.weight < 30.0f) {
            showDescriptionView.setVisibility(4);
            showDescriptionView2.setVisibility(4);
        } else if (layoutParams3.weight >= 30.0f) {
            showDescriptionView.setVisibility(4);
            showDescriptionView2.setVisibility(0);
        } else {
            showDescriptionView.setVisibility(0);
            showDescriptionView2.setVisibility(4);
        }
        viewFindViewById.setLayoutParams(layoutParams);
        showDescriptionView.setLayoutParams(layoutParams2);
        showDescriptionView2.setLayoutParams(layoutParams3);
    }

    public final RecyclerView getGrid() {
        return this.f33735d;
    }

    public final View getListHeading() {
        return this.f33737f;
    }

    public final View getListHeadingLeft() {
        return this.f33738g;
    }

    public final View getListHeadingRight() {
        return this.f33739h;
    }

    public final TextView getListHeadingText() {
        return this.f33740i;
    }
}
