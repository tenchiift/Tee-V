package com.google.android.material.datepicker;

import android.view.View;
import android.widget.AdapterView;
import androidx.recyclerview.widget.RecyclerView;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class w implements AdapterView.OnItemClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ MaterialCalendarGridView f11747a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ x f11748b;

    public w(x xVar, MaterialCalendarGridView materialCalendarGridView) {
        this.f11748b = xVar;
        this.f11747a = materialCalendarGridView;
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public final void onItemClick(AdapterView<?> adapterView, View view, int i10, long j) {
        MaterialCalendarGridView materialCalendarGridView = this.f11747a;
        v vVarA = materialCalendarGridView.a();
        if (i10 < vVarA.a() || i10 > vVarA.c()) {
            return;
        }
        g.c cVar = this.f11748b.f11751l;
        long jLongValue = materialCalendarGridView.a().getItem(i10).longValue();
        g gVar = g.this;
        if (gVar.Y.f11642c.d(jLongValue)) {
            gVar.X.k();
            Iterator it = gVar.V.iterator();
            while (it.hasNext()) {
                ((y) it.next()).a(gVar.X.E());
            }
            gVar.f11692e0.getAdapter().notifyDataSetChanged();
            RecyclerView recyclerView = gVar.f11691d0;
            if (recyclerView != null) {
                recyclerView.getAdapter().notifyDataSetChanged();
            }
        }
    }
}
