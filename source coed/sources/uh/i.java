package uh;

import android.app.Dialog;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import dc.m;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import sh.w4;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;

/* JADX INFO: loaded from: classes4.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Dialog f34837a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final TextView f34838b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final View f34839c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final LinearLayout f34840d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f34841e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final c f34842f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ArrayList f34843g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final View f34844h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final View f34845i;
    public final ShowDescriptionView j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final View f34846k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final View f34847l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final TextView f34848m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final View f34849n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final View f34850o;

    public i(w4 w4Var) {
        this.f34837a = w4Var;
        this.f34838b = (TextView) w4Var.findViewById(R.id.current_date_time);
        this.f34839c = w4Var.findViewById(R.id.tvg_holder);
        this.f34840d = (LinearLayout) w4Var.findViewById(R.id.time_frame_headers);
        List listAsList = Arrays.asList(Integer.valueOf(R.id.item_m1), Integer.valueOf(R.id.item_m2), Integer.valueOf(R.id.item_m3), Integer.valueOf(R.id.item_m4));
        ArrayList arrayList = new ArrayList(m.O(listAsList));
        Iterator it = listAsList.iterator();
        while (it.hasNext()) {
            arrayList.add(new b(this.f34837a, ((Number) it.next()).intValue()));
        }
        this.f34841e = arrayList;
        this.f34842f = new c(this.f34837a);
        List listAsList2 = Arrays.asList(Integer.valueOf(R.id.item_p1), Integer.valueOf(R.id.item_p2), Integer.valueOf(R.id.item_p3), Integer.valueOf(R.id.item_p4), Integer.valueOf(R.id.item_p5), Integer.valueOf(R.id.item_p6), Integer.valueOf(R.id.item_p7), Integer.valueOf(R.id.item_p8), Integer.valueOf(R.id.item_p9));
        ArrayList arrayList2 = new ArrayList(m.O(listAsList2));
        Iterator it2 = listAsList2.iterator();
        while (it2.hasNext()) {
            arrayList2.add(new b(this.f34837a, ((Number) it2.next()).intValue()));
        }
        this.f34843g = arrayList2;
        this.f34844h = this.f34837a.findViewById(R.id.guide_current_marker);
        this.f34845i = this.f34837a.findViewById(R.id.guide_current_highlight);
        this.j = (ShowDescriptionView) this.f34837a.findViewById(R.id.guide_desc);
        this.f34846k = this.f34837a.findViewById(R.id.tvg_shift_left);
        this.f34847l = this.f34837a.findViewById(R.id.tvg_shift_right);
        this.f34848m = (TextView) this.f34837a.findViewById(R.id.tvg_category);
        this.f34849n = this.f34837a.findViewById(R.id.tvg_pg_up);
        this.f34850o = this.f34837a.findViewById(R.id.tvg_pg_down);
    }
}
