package com.google.android.material.datepicker;

import android.view.ContextThemeWrapper;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import java.util.Calendar;
import java.util.Iterator;
import java.util.WeakHashMap;
import studio.scillarium.ottnavigator.R;
import t0.h0;
import t0.i0;
import t0.p0;

/* JADX INFO: loaded from: classes.dex */
public final class x extends RecyclerView.f<a> {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CalendarConstraints f11749i;
    public final DateSelector<?> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final DayViewDecorator f11750k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final g.c f11751l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f11752m;

    public static class a extends RecyclerView.d0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final TextView f11753b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final MaterialCalendarGridView f11754c;

        public a(LinearLayout linearLayout, boolean z10) {
            super(linearLayout);
            TextView textView = (TextView) linearLayout.findViewById(R.id.month_title);
            this.f11753b = textView;
            WeakHashMap<View, p0> weakHashMap = i0.f33904a;
            new h0(R.id.tag_accessibility_heading, Boolean.class, 0, 28).c(textView, Boolean.TRUE);
            this.f11754c = (MaterialCalendarGridView) linearLayout.findViewById(R.id.month_grid);
            if (z10) {
                return;
            }
            textView.setVisibility(8);
        }
    }

    public x(ContextThemeWrapper contextThemeWrapper, DateSelector dateSelector, CalendarConstraints calendarConstraints, DayViewDecorator dayViewDecorator, g.c cVar) {
        Month month = calendarConstraints.f11640a;
        Month month2 = calendarConstraints.f11641b;
        Month month3 = calendarConstraints.f11643d;
        if (month.f11653a.compareTo(month3.f11653a) > 0) {
            throw new IllegalArgumentException("firstPage cannot be after currentPage");
        }
        if (month3.f11653a.compareTo(month2.f11653a) > 0) {
            throw new IllegalArgumentException("currentPage cannot be after lastPage");
        }
        this.f11752m = (contextThemeWrapper.getResources().getDimensionPixelSize(R.dimen.mtrl_calendar_day_height) * v.f11739g) + (s.T(android.R.attr.windowFullscreen, contextThemeWrapper) ? contextThemeWrapper.getResources().getDimensionPixelSize(R.dimen.mtrl_calendar_day_height) : 0);
        this.f11749i = calendarConstraints;
        this.j = dateSelector;
        this.f11750k = dayViewDecorator;
        this.f11751l = cVar;
        setHasStableIds(true);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public final int getItemCount() {
        return this.f11749i.f11646g;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public final long getItemId(int i10) {
        Calendar calendarC = d0.c(this.f11749i.f11640a.f11653a);
        calendarC.add(2, i10);
        return new Month(calendarC).f11653a.getTimeInMillis();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public final void onBindViewHolder(RecyclerView.d0 d0Var, int i10) {
        a aVar = (a) d0Var;
        CalendarConstraints calendarConstraints = this.f11749i;
        Calendar calendarC = d0.c(calendarConstraints.f11640a.f11653a);
        calendarC.add(2, i10);
        Month month = new Month(calendarC);
        aVar.f11753b.setText(month.e());
        MaterialCalendarGridView materialCalendarGridView = (MaterialCalendarGridView) aVar.f11754c.findViewById(R.id.month_grid);
        if (materialCalendarGridView.a() == null || !month.equals(materialCalendarGridView.a().f11741a)) {
            v vVar = new v(month, this.j, calendarConstraints, this.f11750k);
            materialCalendarGridView.setNumColumns(month.f11656d);
            materialCalendarGridView.setAdapter((ListAdapter) vVar);
        } else {
            materialCalendarGridView.invalidate();
            v vVarA = materialCalendarGridView.a();
            DateSelector<?> dateSelector = vVarA.f11742b;
            Iterator<Long> it = vVarA.f11743c.iterator();
            while (it.hasNext()) {
                vVarA.e(materialCalendarGridView, it.next().longValue());
            }
            if (dateSelector != null) {
                Iterator<Long> it2 = dateSelector.C().iterator();
                while (it2.hasNext()) {
                    vVarA.e(materialCalendarGridView, it2.next().longValue());
                }
                vVarA.f11743c = dateSelector.C();
            }
        }
        materialCalendarGridView.setOnItemClickListener(new w(this, materialCalendarGridView));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public final RecyclerView.d0 onCreateViewHolder(ViewGroup viewGroup, int i10) {
        LinearLayout linearLayout = (LinearLayout) LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.mtrl_calendar_month_labeled, viewGroup, false);
        if (!s.T(android.R.attr.windowFullscreen, viewGroup.getContext())) {
            return new a(linearLayout, false);
        }
        linearLayout.setLayoutParams(new RecyclerView.p(-1, this.f11752m));
        return new a(linearLayout, true);
    }
}
