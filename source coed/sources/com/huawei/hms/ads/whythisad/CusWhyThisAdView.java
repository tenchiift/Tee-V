package com.huawei.hms.ads.whythisad;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.nativead.R;
import com.huawei.openalliance.ad.utils.ad;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class CusWhyThisAdView extends RelativeLayout {
    private HorizontalScrollView B;
    private ScrollView C;
    private c D;
    private LinearLayout F;
    private RelativeLayout I;
    private RelativeLayout L;
    private LinearLayout S;
    private RelativeLayout V;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private HorizontalScrollView f12936a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private ScrollView f12937b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private LinearLayout f12938c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private LinearLayout f12939d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private c f12940e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private TextView f12941f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private b f12942g;

    public enum a {
        NONE,
        INIT,
        SHOWN,
        DISLIKED
    }

    public CusWhyThisAdView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        Code(context, attributeSet);
    }

    public CusWhyThisAdView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        Code(context, attributeSet);
    }

    public CusWhyThisAdView(Context context, RelativeLayout relativeLayout) {
        super(context);
        this.V = relativeLayout;
        Code(context, null);
    }

    private void Code(Context context, AttributeSet attributeSet) {
        View.inflate(context, R.layout.hiad_choices_whythisad_root, this);
        RelativeLayout relativeLayout = (RelativeLayout) findViewById(R.id.hiad_whythisad_wrapper);
        this.I = relativeLayout;
        relativeLayout.setVisibility(8);
        this.f12936a = (HorizontalScrollView) findViewById(R.id.hiad_whythisad_horizontal_List);
        this.f12938c = (LinearLayout) findViewById(R.id.hiad_whythisad_horizional_ll_wrapper);
        this.f12936a.setVisibility(8);
        this.f12937b = (ScrollView) findViewById(R.id.hiad_whythisad_vertical_feedback_List);
        this.f12939d = (LinearLayout) findViewById(R.id.hiad_whythisad_vertical_ll_wrapper);
        this.f12937b.setVisibility(8);
        RelativeLayout relativeLayout2 = (RelativeLayout) findViewById(R.id.hiad_feedback_wrapper);
        this.L = relativeLayout2;
        relativeLayout2.setVisibility(8);
        this.B = (HorizontalScrollView) findViewById(R.id.hiad_feedback_horizontal_List);
        this.S = (LinearLayout) findViewById(R.id.hiad_feedback_horizional_ll_wrapper);
        this.B.setVisibility(8);
        this.C = (ScrollView) findViewById(R.id.hiad_feedback_vertical_feedback_List);
        this.F = (LinearLayout) findViewById(R.id.hiad_feedback_vertical_ll_wrapper);
        this.C.setVisibility(8);
        TextView textView = (TextView) findViewById(R.id.hiad_closed_hint);
        this.f12941f = textView;
        textView.setVisibility(8);
    }

    public void B() {
        Z();
    }

    public void Code() {
        this.I.setVisibility(8);
        this.f12936a.setVisibility(8);
        this.f12937b.setVisibility(8);
        this.B.setVisibility(8);
        this.C.setVisibility(8);
        this.L.setVisibility(8);
        this.f12941f.setVisibility(8);
    }

    public void Code(String str) {
        HorizontalScrollView horizontalScrollView = this.B;
        if (horizontalScrollView != null) {
            horizontalScrollView.setVisibility(8);
        }
        ScrollView scrollView = this.C;
        if (scrollView != null) {
            scrollView.setVisibility(8);
        }
        HorizontalScrollView horizontalScrollView2 = this.f12936a;
        if (horizontalScrollView2 != null) {
            horizontalScrollView2.setVisibility(8);
        }
        ScrollView scrollView2 = this.f12937b;
        if (scrollView2 != null) {
            scrollView2.setVisibility(8);
        }
        RelativeLayout relativeLayout = this.L;
        if (relativeLayout != null) {
            relativeLayout.setVisibility(0);
        }
        TextView textView = this.f12941f;
        if (textView != null) {
            textView.setVisibility(0);
        }
        this.f12942g.Code(str);
        ex.Code("CusWhyView", "SDK processCloseEvent");
    }

    public void I() {
        b bVar = this.f12942g;
        if (bVar != null) {
            bVar.V();
        }
    }

    public void V() {
        RelativeLayout relativeLayout = this.L;
        if (relativeLayout != null) {
            relativeLayout.setVisibility(8);
        }
        boolean z10 = false;
        this.I.setVisibility(0);
        d dVar = new d(getContext().getString(R.string.hiad_choices_hide), com.huawei.hms.ads.whythisad.a.HIDE_AD);
        d dVar2 = new d(getContext().getString(R.string.hiad_choices_whythisad), com.huawei.hms.ads.whythisad.a.WHY_THIS_AD);
        ArrayList arrayList = new ArrayList();
        arrayList.add(dVar);
        arrayList.add(dVar2);
        if (this.V.getWidth() > this.V.getHeight()) {
            this.f12940e = new c(getContext(), this, this.f12938c);
            this.f12936a.setVisibility(0);
            this.f12937b.setVisibility(8);
            z10 = true;
        } else {
            this.f12940e = new c(getContext(), this, this.f12939d);
            this.f12936a.setVisibility(8);
            this.f12937b.setVisibility(0);
        }
        this.f12940e.Code(arrayList, z10);
        ex.Code("CusWhyView", "SDK showWhyThisAd end");
    }

    public void Z() {
        b bVar = this.f12942g;
        if (bVar != null) {
            bVar.Code();
        }
        TextView textView = this.f12941f;
        if (textView != null) {
            textView.setVisibility(8);
        }
        RelativeLayout relativeLayout = this.I;
        if (relativeLayout != null) {
            relativeLayout.setVisibility(8);
        }
        RelativeLayout relativeLayout2 = this.L;
        boolean z10 = false;
        if (relativeLayout2 != null) {
            relativeLayout2.setVisibility(0);
        }
        HorizontalScrollView horizontalScrollView = this.B;
        if (horizontalScrollView != null) {
            horizontalScrollView.setVisibility(0);
        }
        List<String> arrayList = new ArrayList<>();
        b bVar2 = this.f12942g;
        if (bVar2 != null) {
            arrayList = bVar2.I();
        }
        ArrayList arrayList2 = new ArrayList();
        if (ad.Code(arrayList)) {
            Code(null);
            return;
        }
        arrayList2.add(new d(getContext().getString(R.string.hiad_choices_ad_no_interest), com.huawei.hms.ads.whythisad.a.NOT_INTEREST));
        Iterator<String> it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(new d(it.next(), com.huawei.hms.ads.whythisad.a.CLOSE_AD));
        }
        if (this.V.getWidth() > this.V.getHeight()) {
            this.D = new c(getContext(), this, this.S);
            this.B.setVisibility(0);
            this.C.setVisibility(8);
            z10 = true;
        } else {
            this.D = new c(getContext(), this, this.F);
            this.B.setVisibility(8);
            this.C.setVisibility(0);
        }
        this.D.Code(arrayList2, z10);
        ex.Code("CusWhyView", "SDK showFeedBackList end");
    }

    public void setOnCloseCallBack(b bVar) {
        this.f12942g = bVar;
    }
}
