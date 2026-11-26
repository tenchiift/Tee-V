package com.google.android.material.datepicker;

import android.R;
import android.content.res.Resources;
import android.os.Bundle;
import android.view.ContextThemeWrapper;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityManager;
import android.widget.GridView;
import android.widget.ListAdapter;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.material.button.MaterialButton;
import t0.i0;

/* JADX INFO: loaded from: classes.dex */
public final class g<S> extends z<S> {
    public int W;
    public DateSelector<S> X;
    public CalendarConstraints Y;
    public DayViewDecorator Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public Month f11688a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public d f11689b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public com.google.android.material.datepicker.b f11690c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public RecyclerView f11691d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public RecyclerView f11692e0;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public View f11693f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public View f11694g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public View f11695h0;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public View f11696i0;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public MaterialButton f11697j0;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public AccessibilityManager f11698k0;

    public class a extends t0.a {
        @Override // t0.a
        public final void d(View view, u0.b bVar) {
            this.f33862a.onInitializeAccessibilityNodeInfo(view, bVar.f34539a);
            bVar.k(null);
        }
    }

    public class b extends b0 {
        public final /* synthetic */ int E;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public b(int i10, int i11) {
            super(i10);
            this.E = i11;
        }

        @Override // androidx.recyclerview.widget.LinearLayoutManager
        public final void P0(RecyclerView.z zVar, int[] iArr) {
            int i10 = this.E;
            g gVar = g.this;
            if (i10 == 0) {
                iArr[0] = gVar.f11692e0.getWidth();
                iArr[1] = gVar.f11692e0.getWidth();
            } else {
                iArr[0] = gVar.f11692e0.getHeight();
                iArr[1] = gVar.f11692e0.getHeight();
            }
        }
    }

    public class c {
        public c() {
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final d f11700a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final d f11701b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final /* synthetic */ d[] f11702c;

        static {
            d dVar = new d("DAY", 0);
            f11700a = dVar;
            d dVar2 = new d("YEAR", 1);
            f11701b = dVar2;
            f11702c = new d[]{dVar, dVar2};
        }

        public d() {
            throw null;
        }

        public static d valueOf(String str) {
            return (d) Enum.valueOf(d.class, str);
        }

        public static d[] values() {
            return (d[]) f11702c.clone();
        }
    }

    @Override // androidx.fragment.app.c
    public final void E(Bundle bundle) {
        bundle.putInt("THEME_RES_ID_KEY", this.W);
        bundle.putParcelable("GRID_SELECTOR_KEY", this.X);
        bundle.putParcelable("CALENDAR_CONSTRAINTS_KEY", this.Y);
        bundle.putParcelable("DAY_VIEW_DECORATOR_KEY", this.Z);
        bundle.putParcelable("CURRENT_MONTH_KEY", this.f11688a0);
    }

    @Override // com.google.android.material.datepicker.z
    public final void P(s.a aVar) {
        this.V.add(aVar);
    }

    public final void Q(Month month) {
        x xVar = (x) this.f11692e0.getAdapter();
        int iF = xVar.f11749i.f11640a.f(month);
        AccessibilityManager accessibilityManager = this.f11698k0;
        if (accessibilityManager == null || !accessibilityManager.isEnabled()) {
            int iF2 = iF - xVar.f11749i.f11640a.f(this.f11688a0);
            boolean z10 = Math.abs(iF2) > 3;
            boolean z11 = iF2 > 0;
            this.f11688a0 = month;
            if (z10 && z11) {
                this.f11692e0.k0(iF - 3);
                this.f11692e0.post(new f(iF, 0, this));
            } else if (z10) {
                this.f11692e0.k0(iF + 3);
                this.f11692e0.post(new f(iF, 0, this));
            } else {
                this.f11692e0.post(new f(iF, 0, this));
            }
        } else {
            this.f11688a0 = month;
            this.f11692e0.k0(iF);
        }
        S(iF);
    }

    public final void R(d dVar) {
        this.f11689b0 = dVar;
        if (dVar == d.f11701b) {
            this.f11691d0.getLayoutManager().C0(this.f11688a0.f11655c - ((f0) this.f11691d0.getAdapter()).f11686i.Y.f11640a.f11655c);
            this.f11695h0.setVisibility(0);
            this.f11696i0.setVisibility(8);
            this.f11693f0.setVisibility(8);
            this.f11694g0.setVisibility(8);
            return;
        }
        if (dVar == d.f11700a) {
            this.f11695h0.setVisibility(8);
            this.f11696i0.setVisibility(0);
            this.f11693f0.setVisibility(0);
            this.f11694g0.setVisibility(0);
            Q(this.f11688a0);
        }
    }

    public final void S(int i10) {
        this.f11694g0.setEnabled(i10 + 1 < this.f11692e0.getAdapter().getItemCount());
        this.f11693f0.setEnabled(i10 - 1 >= 0);
    }

    @Override // androidx.fragment.app.c
    public final void w(Bundle bundle) {
        super.w(bundle);
        if (bundle == null) {
            bundle = this.f2809f;
        }
        this.W = bundle.getInt("THEME_RES_ID_KEY");
        this.X = (DateSelector) bundle.getParcelable("GRID_SELECTOR_KEY");
        this.Y = (CalendarConstraints) bundle.getParcelable("CALENDAR_CONSTRAINTS_KEY");
        this.Z = (DayViewDecorator) bundle.getParcelable("DAY_VIEW_DECORATOR_KEY");
        this.f11688a0 = (Month) bundle.getParcelable("CURRENT_MONTH_KEY");
    }

    @Override // androidx.fragment.app.c
    public final View x(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        int i10;
        int i11;
        ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(j(), this.W);
        this.f11690c0 = new com.google.android.material.datepicker.b(contextThemeWrapper);
        LayoutInflater layoutInflaterCloneInContext = layoutInflater.cloneInContext(contextThemeWrapper);
        this.f11698k0 = (AccessibilityManager) L().getSystemService("accessibility");
        Month month = this.Y.f11640a;
        if (s.T(R.attr.windowFullscreen, contextThemeWrapper)) {
            i10 = studio.scillarium.ottnavigator.R.layout.mtrl_calendar_vertical;
            i11 = 1;
        } else {
            i10 = studio.scillarium.ottnavigator.R.layout.mtrl_calendar_horizontal;
            i11 = 0;
        }
        View viewInflate = layoutInflaterCloneInContext.inflate(i10, viewGroup, false);
        Resources resources = L().getResources();
        int dimensionPixelOffset = resources.getDimensionPixelOffset(studio.scillarium.ottnavigator.R.dimen.mtrl_calendar_navigation_bottom_padding) + resources.getDimensionPixelOffset(studio.scillarium.ottnavigator.R.dimen.mtrl_calendar_navigation_top_padding) + resources.getDimensionPixelSize(studio.scillarium.ottnavigator.R.dimen.mtrl_calendar_navigation_height);
        int dimensionPixelSize = resources.getDimensionPixelSize(studio.scillarium.ottnavigator.R.dimen.mtrl_calendar_days_of_week_height);
        int i12 = v.f11739g;
        viewInflate.setMinimumHeight(dimensionPixelOffset + dimensionPixelSize + (resources.getDimensionPixelOffset(studio.scillarium.ottnavigator.R.dimen.mtrl_calendar_month_vertical_padding) * (i12 - 1)) + (resources.getDimensionPixelSize(studio.scillarium.ottnavigator.R.dimen.mtrl_calendar_day_height) * i12) + resources.getDimensionPixelOffset(studio.scillarium.ottnavigator.R.dimen.mtrl_calendar_bottom_padding));
        GridView gridView = (GridView) viewInflate.findViewById(studio.scillarium.ottnavigator.R.id.mtrl_calendar_days_of_week);
        i0.q(gridView, new a());
        int i13 = this.Y.f11644e;
        gridView.setAdapter((ListAdapter) (i13 > 0 ? new com.google.android.material.datepicker.d(i13) : new com.google.android.material.datepicker.d()));
        gridView.setNumColumns(month.f11656d);
        gridView.setEnabled(false);
        this.f11692e0 = (RecyclerView) viewInflate.findViewById(studio.scillarium.ottnavigator.R.id.mtrl_calendar_months);
        this.f11692e0.setLayoutManager(new b(i11, i11));
        this.f11692e0.setTag("MONTHS_VIEW_GROUP_TAG");
        x xVar = new x(contextThemeWrapper, this.X, this.Y, this.Z, new c());
        this.f11692e0.setAdapter(xVar);
        int integer = contextThemeWrapper.getResources().getInteger(studio.scillarium.ottnavigator.R.integer.mtrl_calendar_year_selector_span);
        RecyclerView recyclerView = (RecyclerView) viewInflate.findViewById(studio.scillarium.ottnavigator.R.id.mtrl_calendar_year_selector_frame);
        this.f11691d0 = recyclerView;
        if (recyclerView != null) {
            recyclerView.setHasFixedSize(true);
            this.f11691d0.setLayoutManager(new GridLayoutManager(integer, 1));
            this.f11691d0.setAdapter(new f0(this));
            this.f11691d0.i(new i(this));
        }
        View viewFindViewById = viewInflate.findViewById(studio.scillarium.ottnavigator.R.id.month_navigation_fragment_toggle);
        CalendarConstraints calendarConstraints = xVar.f11749i;
        if (viewFindViewById != null) {
            MaterialButton materialButton = (MaterialButton) viewInflate.findViewById(studio.scillarium.ottnavigator.R.id.month_navigation_fragment_toggle);
            this.f11697j0 = materialButton;
            materialButton.setTag("SELECTOR_TOGGLE_TAG");
            i0.q(this.f11697j0, new j(this));
            View viewFindViewById2 = viewInflate.findViewById(studio.scillarium.ottnavigator.R.id.month_navigation_previous);
            this.f11693f0 = viewFindViewById2;
            viewFindViewById2.setTag("NAVIGATION_PREV_TAG");
            View viewFindViewById3 = viewInflate.findViewById(studio.scillarium.ottnavigator.R.id.month_navigation_next);
            this.f11694g0 = viewFindViewById3;
            viewFindViewById3.setTag("NAVIGATION_NEXT_TAG");
            this.f11695h0 = viewInflate.findViewById(studio.scillarium.ottnavigator.R.id.mtrl_calendar_year_selector_frame);
            this.f11696i0 = viewInflate.findViewById(studio.scillarium.ottnavigator.R.id.mtrl_calendar_day_selector_frame);
            R(d.f11700a);
            this.f11697j0.setText(this.f11688a0.e());
            this.f11692e0.j(new k(this, xVar));
            this.f11697j0.setOnClickListener(new l(this));
            this.f11694g0.setOnClickListener(new m(this, xVar));
            this.f11693f0.setOnClickListener(new e(this, xVar));
            S(calendarConstraints.f11640a.f(this.f11688a0));
        }
        if (!s.T(R.attr.windowFullscreen, contextThemeWrapper)) {
            new androidx.recyclerview.widget.u().a(this.f11692e0);
        }
        this.f11692e0.k0(calendarConstraints.f11640a.f(this.f11688a0));
        i0.q(this.f11692e0, new h());
        return viewInflate;
    }
}
