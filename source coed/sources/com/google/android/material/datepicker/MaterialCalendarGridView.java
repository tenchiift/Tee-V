package com.google.android.material.datepicker;

import android.R;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.View;
import android.widget.Adapter;
import android.widget.GridView;
import android.widget.ListAdapter;
import java.util.Calendar;
import java.util.Iterator;
import t0.i0;

/* JADX INFO: loaded from: classes.dex */
final class MaterialCalendarGridView extends GridView {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Calendar f11651a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f11652b;

    public MaterialCalendarGridView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        this.f11651a = d0.e(null);
        if (s.T(R.attr.windowFullscreen, getContext())) {
            setNextFocusLeftId(studio.scillarium.ottnavigator.R.id.cancel_button);
            setNextFocusRightId(studio.scillarium.ottnavigator.R.id.confirm_button);
        }
        this.f11652b = s.T(studio.scillarium.ottnavigator.R.attr.nestedScrollable, getContext());
        i0.q(this, new n());
    }

    public final v a() {
        return (v) super.getAdapter();
    }

    public final View b(int i10) {
        return getChildAt(i10 - getFirstVisiblePosition());
    }

    @Override // android.widget.GridView, android.widget.AdapterView
    public final Adapter getAdapter() {
        return (v) super.getAdapter();
    }

    @Override // android.widget.GridView, android.widget.AdapterView
    public final ListAdapter getAdapter() {
        return (v) super.getAdapter();
    }

    @Override // android.widget.AbsListView, android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        ((v) super.getAdapter()).notifyDataSetChanged();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        int iA;
        int width;
        int iA2;
        int width2;
        int i10;
        int width3;
        MaterialCalendarGridView materialCalendarGridView = this;
        super.onDraw(canvas);
        v vVar = (v) super.getAdapter();
        DateSelector<?> dateSelector = vVar.f11742b;
        Month month = vVar.f11741a;
        b bVar = vVar.f11744d;
        int iMax = Math.max(vVar.a(), materialCalendarGridView.getFirstVisiblePosition());
        int iMin = Math.min(vVar.c(), materialCalendarGridView.getLastVisiblePosition());
        Long item = vVar.getItem(iMax);
        Long item2 = vVar.getItem(iMin);
        Iterator<s0.c<Long, Long>> it = dateSelector.x().iterator();
        while (it.hasNext()) {
            s0.c<Long, Long> next = it.next();
            F f10 = next.f32332a;
            S s10 = next.f32333b;
            if (f10 == 0) {
                materialCalendarGridView = this;
            } else if (s10 != 0) {
                Long l10 = (Long) f10;
                long jLongValue = l10.longValue();
                Long l11 = (Long) s10;
                long jLongValue2 = l11.longValue();
                if (item == null || item2 == null || l10.longValue() > item2.longValue() || l11.longValue() < item.longValue()) {
                    materialCalendarGridView = this;
                    month = month;
                    it = it;
                    vVar = vVar;
                } else {
                    boolean z10 = materialCalendarGridView.getLayoutDirection() == 1;
                    long jLongValue3 = item.longValue();
                    Calendar calendar = materialCalendarGridView.f11651a;
                    if (jLongValue < jLongValue3) {
                        if (iMax % month.f11656d == 0) {
                            width = 0;
                        } else {
                            width = !z10 ? materialCalendarGridView.b(iMax - 1).getRight() : materialCalendarGridView.b(iMax - 1).getLeft();
                        }
                        iA = iMax;
                    } else {
                        calendar.setTimeInMillis(jLongValue);
                        iA = vVar.a() + (calendar.get(5) - 1);
                        View viewB = materialCalendarGridView.b(iA);
                        width = (viewB.getWidth() / 2) + viewB.getLeft();
                    }
                    if (jLongValue2 > item2.longValue()) {
                        if ((iMin + 1) % month.f11656d == 0) {
                            width2 = materialCalendarGridView.getWidth();
                        } else {
                            width2 = !z10 ? materialCalendarGridView.b(iMin).getRight() : materialCalendarGridView.b(iMin).getLeft();
                        }
                        iA2 = iMin;
                    } else {
                        calendar.setTimeInMillis(jLongValue2);
                        iA2 = vVar.a() + (calendar.get(5) - 1);
                        View viewB2 = materialCalendarGridView.b(iA2);
                        width2 = (viewB2.getWidth() / 2) + viewB2.getLeft();
                    }
                    int itemId = (int) vVar.getItemId(iA);
                    Iterator<s0.c<Long, Long>> it2 = it;
                    Month month2 = month;
                    int itemId2 = (int) vVar.getItemId(iA2);
                    while (itemId <= itemId2) {
                        int numColumns = materialCalendarGridView.getNumColumns() * itemId;
                        v vVar2 = vVar;
                        int numColumns2 = (materialCalendarGridView.getNumColumns() + numColumns) - 1;
                        View viewB3 = materialCalendarGridView.b(numColumns);
                        int top = viewB3.getTop() + bVar.f11666a.f11660a.top;
                        int i11 = itemId2;
                        int bottom = viewB3.getBottom() - bVar.f11666a.f11660a.bottom;
                        if (z10) {
                            int i12 = iA2 > numColumns2 ? 0 : width2;
                            int width4 = numColumns > iA ? getWidth() : width;
                            i10 = i12;
                            width3 = width4;
                        } else {
                            i10 = numColumns > iA ? 0 : width;
                            width3 = iA2 > numColumns2 ? getWidth() : width2;
                        }
                        canvas.drawRect(i10, top, width3, bottom, bVar.f11673h);
                        itemId++;
                        materialCalendarGridView = this;
                        vVar = vVar2;
                        itemId2 = i11;
                    }
                    materialCalendarGridView = this;
                    month = month2;
                    it = it2;
                }
            }
        }
    }

    @Override // android.widget.GridView, android.widget.AbsListView, android.view.View
    public final void onFocusChanged(boolean z10, int i10, Rect rect) {
        if (!z10) {
            super.onFocusChanged(false, i10, rect);
            return;
        }
        if (i10 == 33) {
            setSelection(((v) super.getAdapter()).c());
        } else if (i10 == 130) {
            setSelection(((v) super.getAdapter()).a());
        } else {
            super.onFocusChanged(true, i10, rect);
        }
    }

    @Override // android.widget.GridView, android.widget.AbsListView, android.view.View, android.view.KeyEvent.Callback
    public final boolean onKeyDown(int i10, KeyEvent keyEvent) {
        if (!super.onKeyDown(i10, keyEvent)) {
            return false;
        }
        int selectedItemPosition = getSelectedItemPosition();
        if (selectedItemPosition == -1 || (selectedItemPosition >= ((v) super.getAdapter()).a() && selectedItemPosition <= ((v) super.getAdapter()).c())) {
            return true;
        }
        if (19 != i10) {
            return false;
        }
        setSelection(((v) super.getAdapter()).a());
        return true;
    }

    @Override // android.widget.GridView, android.widget.AbsListView, android.view.View
    public final void onMeasure(int i10, int i11) {
        if (!this.f11652b) {
            super.onMeasure(i10, i11);
            return;
        }
        super.onMeasure(i10, View.MeasureSpec.makeMeasureSpec(16777215, Integer.MIN_VALUE));
        getLayoutParams().height = getMeasuredHeight();
    }

    @Override // android.widget.AdapterView
    public final void setAdapter(ListAdapter listAdapter) {
        if (!(listAdapter instanceof v)) {
            throw new IllegalArgumentException(String.format("%1$s must have its Adapter set to a %2$s", MaterialCalendarGridView.class.getCanonicalName(), v.class.getCanonicalName()));
        }
        super.setAdapter(listAdapter);
    }

    @Override // android.widget.GridView, android.widget.AdapterView
    public final void setSelection(int i10) {
        if (i10 < ((v) super.getAdapter()).a()) {
            super.setSelection(((v) super.getAdapter()).a());
        } else {
            super.setSelection(i10);
        }
    }
}
