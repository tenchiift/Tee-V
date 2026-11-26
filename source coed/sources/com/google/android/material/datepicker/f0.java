package com.google.android.material.datepicker;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import java.util.Calendar;
import java.util.Iterator;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class f0 extends RecyclerView.f<a> {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final g<?> f11686i;

    public static class a extends RecyclerView.d0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final TextView f11687b;

        public a(TextView textView) {
            super(textView);
            this.f11687b = textView;
        }
    }

    public f0(g<?> gVar) {
        this.f11686i = gVar;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public final int getItemCount() {
        return this.f11686i.Y.f11645f;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public final void onBindViewHolder(RecyclerView.d0 d0Var, int i10) {
        a aVar = (a) d0Var;
        g<?> gVar = this.f11686i;
        int i11 = gVar.Y.f11640a.f11655c + i10;
        aVar.f11687b.setText(String.format(Locale.getDefault(), "%d", Integer.valueOf(i11)));
        TextView textView = aVar.f11687b;
        Context context = textView.getContext();
        textView.setContentDescription(d0.d().get(1) == i11 ? String.format(context.getString(R.string.mtrl_picker_navigate_to_current_year_description), Integer.valueOf(i11)) : String.format(context.getString(R.string.mtrl_picker_navigate_to_year_description), Integer.valueOf(i11)));
        b bVar = gVar.f11690c0;
        Calendar calendarD = d0.d();
        com.google.android.material.datepicker.a aVar2 = calendarD.get(1) == i11 ? bVar.f11671f : bVar.f11669d;
        Iterator<Long> it = gVar.X.C().iterator();
        while (it.hasNext()) {
            calendarD.setTimeInMillis(it.next().longValue());
            if (calendarD.get(1) == i11) {
                aVar2 = bVar.f11670e;
            }
        }
        aVar2.b(textView);
        textView.setSelected(aVar2 == bVar.f11670e);
        textView.setOnClickListener(new e0(this, i11));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public final RecyclerView.d0 onCreateViewHolder(ViewGroup viewGroup, int i10) {
        return new a((TextView) LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.mtrl_calendar_year, viewGroup, false));
    }
}
