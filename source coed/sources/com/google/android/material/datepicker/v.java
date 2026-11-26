package com.google.android.material.datepicker;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.TextView;
import java.util.Calendar;
import java.util.Collection;
import java.util.Iterator;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class v extends BaseAdapter {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final int f11739g = d0.e(null).getMaximum(4);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final int f11740h = (d0.e(null).getMaximum(7) + d0.e(null).getMaximum(5)) - 1;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Month f11741a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final DateSelector<?> f11742b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Collection<Long> f11743c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public b f11744d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CalendarConstraints f11745e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final DayViewDecorator f11746f;

    public v(Month month, DateSelector<?> dateSelector, CalendarConstraints calendarConstraints, DayViewDecorator dayViewDecorator) {
        this.f11741a = month;
        this.f11742b = dateSelector;
        this.f11745e = calendarConstraints;
        this.f11746f = dayViewDecorator;
        this.f11743c = dateSelector.C();
    }

    public final int a() {
        int firstDayOfWeek = this.f11745e.f11644e;
        Month month = this.f11741a;
        Calendar calendar = month.f11653a;
        int i10 = calendar.get(7);
        if (firstDayOfWeek <= 0) {
            firstDayOfWeek = calendar.getFirstDayOfWeek();
        }
        int i11 = i10 - firstDayOfWeek;
        return i11 < 0 ? i11 + month.f11656d : i11;
    }

    @Override // android.widget.Adapter
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public final Long getItem(int i10) {
        if (i10 < a() || i10 > c()) {
            return null;
        }
        int iA = (i10 - a()) + 1;
        Calendar calendarC = d0.c(this.f11741a.f11653a);
        calendarC.set(5, iA);
        return Long.valueOf(calendarC.getTimeInMillis());
    }

    public final int c() {
        return (a() + this.f11741a.f11657e) - 1;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void d(TextView textView, long j, int i10) {
        boolean z10;
        boolean z11;
        a aVar;
        if (textView == null) {
            return;
        }
        Context context = textView.getContext();
        boolean z12 = true;
        boolean z13 = d0.d().getTimeInMillis() == j;
        DateSelector<?> dateSelector = this.f11742b;
        Iterator<s0.c<Long, Long>> it = dateSelector.x().iterator();
        while (true) {
            if (!it.hasNext()) {
                z10 = false;
                break;
            }
            F f10 = it.next().f32332a;
            if (f10 != 0 && ((Long) f10).longValue() == j) {
                z10 = true;
                break;
            }
        }
        Iterator<s0.c<Long, Long>> it2 = dateSelector.x().iterator();
        while (true) {
            if (!it2.hasNext()) {
                z11 = false;
                break;
            }
            S s10 = it2.next().f32333b;
            if (s10 != 0 && ((Long) s10).longValue() == j) {
                z11 = true;
                break;
            }
        }
        String strA = c.a(context, j, z13, z10, z11);
        textView.setContentDescription(strA);
        if (this.f11745e.f11642c.d(j)) {
            textView.setEnabled(true);
            Iterator<Long> it3 = dateSelector.C().iterator();
            do {
                if (!it3.hasNext()) {
                    z12 = false;
                    break;
                }
            } while (d0.a(j) != d0.a(it3.next().longValue()));
            textView.setSelected(z12);
            if (z12) {
                aVar = this.f11744d.f11667b;
            } else {
                aVar = d0.d().getTimeInMillis() == j ? this.f11744d.f11668c : this.f11744d.f11666a;
            }
        } else {
            textView.setEnabled(false);
            aVar = this.f11744d.f11672g;
        }
        if (this.f11746f == null || i10 == -1) {
            aVar.b(textView);
            return;
        }
        int i11 = this.f11741a.f11655c;
        aVar.b(textView);
        textView.setCompoundDrawables(null, null, null, null);
        textView.setContentDescription(strA);
    }

    public final void e(MaterialCalendarGridView materialCalendarGridView, long j) {
        Month monthC = Month.c(j);
        Month month = this.f11741a;
        if (monthC.equals(month)) {
            Calendar calendarC = d0.c(month.f11653a);
            calendarC.setTimeInMillis(j);
            int i10 = calendarC.get(5);
            d((TextView) materialCalendarGridView.getChildAt((materialCalendarGridView.a().a() + (i10 - 1)) - materialCalendarGridView.getFirstVisiblePosition()), j, i10);
        }
    }

    @Override // android.widget.Adapter
    public final int getCount() {
        return f11740h;
    }

    @Override // android.widget.Adapter
    public final long getItemId(int i10) {
        return i10 / this.f11741a.f11656d;
    }

    /* JADX WARN: Code duplicated, block: B:14:0x005d  */
    @Override // android.widget.Adapter
    public final View getView(int i10, View view, ViewGroup viewGroup) {
        int i11;
        Context context = viewGroup.getContext();
        if (this.f11744d == null) {
            this.f11744d = new b(context);
        }
        TextView textView = (TextView) view;
        if (view == null) {
            textView = (TextView) LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.mtrl_calendar_day, viewGroup, false);
        }
        int iA = i10 - a();
        if (iA >= 0) {
            Month month = this.f11741a;
            if (iA >= month.f11657e) {
                textView.setVisibility(8);
                textView.setEnabled(false);
                i11 = -1;
            } else {
                i11 = iA + 1;
                textView.setTag(month);
                textView.setText(String.format(textView.getResources().getConfiguration().locale, "%d", Integer.valueOf(i11)));
                textView.setVisibility(0);
                textView.setEnabled(true);
            }
        } else {
            textView.setVisibility(8);
            textView.setEnabled(false);
            i11 = -1;
        }
        Long item = getItem(i10);
        if (item == null) {
            return textView;
        }
        d(textView, item.longValue(), i11);
        return textView;
    }

    @Override // android.widget.BaseAdapter, android.widget.Adapter
    public final boolean hasStableIds() {
        return true;
    }
}
