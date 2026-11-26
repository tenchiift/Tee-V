package com.huawei.openalliance.ad.ppskit.augreality.view;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.Cdo;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class PPSArHorizontalScrollView extends HorizontalScrollView implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f13956a = "MyHorizontalScrollView";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private LinearLayout f13957b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f13958c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f13959d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private b f13960e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f13961f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private a f13962g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private Map<View, Integer> f13963h;

    public interface a {
        void a(int i10);
    }

    public PPSArHorizontalScrollView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f13963h = new HashMap();
        this.f13961f = Cdo.b(getContext());
        lw.b(f13956a, "outMetrics.widthPixels" + this.f13961f);
    }

    public void a(int i10) {
        LinearLayout linearLayout = (LinearLayout) getChildAt(0);
        this.f13957b = linearLayout;
        linearLayout.removeAllViews();
        this.f13963h.clear();
        if (i10 == 1) {
            View viewA = this.f13960e.a(0, null, this.f13957b);
            viewA.setOnClickListener(this);
            ViewGroup.MarginLayoutParams marginLayoutParams = new ViewGroup.MarginLayoutParams(viewA.getLayoutParams());
            marginLayoutParams.setMargins(((this.f13961f - this.f13958c) + ((int) Cdo.a(getContext(), 8))) / 2, 0, ((this.f13961f - this.f13958c) + ((int) Cdo.a(getContext(), 8))) / 2, 0);
            this.f13957b.addView(viewA, marginLayoutParams);
            this.f13963h.put(viewA, 0);
            return;
        }
        for (final int i11 = 0; i11 < i10; i11++) {
            View viewA2 = this.f13960e.a(i11, null, this.f13957b);
            viewA2.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.augreality.view.PPSArHorizontalScrollView.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    PPSArHorizontalScrollView.this.f13962g.a(i11);
                }
            });
            this.f13957b.addView(viewA2);
            this.f13963h.put(viewA2, Integer.valueOf(i11));
        }
    }

    public void a(b bVar) {
        this.f13960e = bVar;
        LinearLayout linearLayout = (LinearLayout) getChildAt(0);
        this.f13957b = linearLayout;
        View viewA = bVar.a(0, null, linearLayout);
        this.f13957b.addView(viewA);
        if (this.f13958c == 0 && this.f13959d == 0) {
            viewA.measure(View.MeasureSpec.makeMeasureSpec(0, 0), View.MeasureSpec.makeMeasureSpec(0, 0));
            this.f13959d = viewA.getMeasuredHeight();
            this.f13958c = viewA.getMeasuredWidth() + ((int) Cdo.a(getContext(), 8));
            lw.a(f13956a, "%d,%d", Integer.valueOf(viewA.getMeasuredWidth()), Integer.valueOf(viewA.getMeasuredHeight()));
        }
        a(bVar.a());
    }

    public int getmChildViewWidth() {
        return this.f13958c;
    }

    public int getmScreenWitdh() {
        return this.f13961f;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
    }

    @Override // android.widget.HorizontalScrollView, android.widget.FrameLayout, android.view.View
    public void onMeasure(int i10, int i11) {
        super.onMeasure(i10, i11);
        this.f13957b = (LinearLayout) getChildAt(0);
    }

    public void setClickItemKListener(a aVar) {
        this.f13962g = aVar;
    }
}
