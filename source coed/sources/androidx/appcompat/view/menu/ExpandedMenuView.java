package androidx.appcompat.view.menu;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.View;
import android.widget.AdapterView;
import android.widget.ListView;
import androidx.appcompat.widget.q0;

/* JADX INFO: loaded from: classes.dex */
public final class ExpandedMenuView extends ListView implements h.b, n, AdapterView.OnItemClickListener {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int[] f1496b = {R.attr.background, R.attr.divider};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public h f1497a;

    public ExpandedMenuView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        setOnItemClickListener(this);
        q0 q0VarE = q0.e(context, attributeSet, f1496b, R.attr.listViewStyle);
        TypedArray typedArray = q0VarE.f2114b;
        if (typedArray.hasValue(0)) {
            setBackgroundDrawable(q0VarE.b(0));
        }
        if (typedArray.hasValue(1)) {
            setDivider(q0VarE.b(1));
        }
        q0VarE.f();
    }

    @Override // androidx.appcompat.view.menu.n
    public final void a(h hVar) {
        this.f1497a = hVar;
    }

    @Override // androidx.appcompat.view.menu.h.b
    public final boolean b(j jVar) {
        return this.f1497a.q(jVar, null, 0);
    }

    public int getWindowAnimations() {
        return 0;
    }

    @Override // android.widget.ListView, android.widget.AbsListView, android.widget.AdapterView, android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        setChildrenDrawingCacheEnabled(false);
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public final void onItemClick(AdapterView adapterView, View view, int i10, long j) {
        b((j) getAdapter().getItem(i10));
    }
}
