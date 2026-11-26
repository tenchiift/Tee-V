package com.google.android.material.timepicker;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.os.Handler;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.constraintlayout.widget.ConstraintLayout;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import l9.i;
import l9.k;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
class RadialViewGroup extends ConstraintLayout {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final e f12292q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f12293r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final l9.h f12294s;

    public RadialViewGroup(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    /* JADX WARN: Type inference failed for: r5v2, types: [com.google.android.material.timepicker.e] */
    public RadialViewGroup(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        LayoutInflater.from(context).inflate(R.layout.material_radial_view_group, this);
        l9.h hVar = new l9.h();
        this.f12294s = hVar;
        i iVar = new i(0.5f);
        k.a aVarG = hVar.f27530b.f27555a.g();
        aVarG.f27588e = iVar;
        aVarG.f27589f = iVar;
        aVarG.f27590g = iVar;
        aVarG.f27591h = iVar;
        hVar.setShapeAppearanceModel(aVarG.a());
        this.f12294s.o(ColorStateList.valueOf(-1));
        setBackground(this.f12294s);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, n8.a.f28948z, i10, 0);
        this.f12293r = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, 0);
        this.f12292q = new Runnable() { // from class: com.google.android.material.timepicker.e
            @Override // java.lang.Runnable
            public final void run() {
                this.f12301a.l();
            }
        };
        typedArrayObtainStyledAttributes.recycle();
    }

    @Override // android.view.ViewGroup
    public final void addView(View view, int i10, ViewGroup.LayoutParams layoutParams) {
        super.addView(view, i10, layoutParams);
        if (view.getId() == -1) {
            view.setId(View.generateViewId());
        }
        Handler handler = getHandler();
        if (handler != null) {
            e eVar = this.f12292q;
            handler.removeCallbacks(eVar);
            handler.post(eVar);
        }
    }

    public void l() {
        androidx.constraintlayout.widget.b bVar = new androidx.constraintlayout.widget.b();
        bVar.b(this);
        HashMap map = new HashMap();
        for (int i10 = 0; i10 < getChildCount(); i10++) {
            View childAt = getChildAt(i10);
            if (childAt.getId() != R.id.circle_center && !"skip".equals(childAt.getTag())) {
                int i11 = (Integer) childAt.getTag(R.id.material_clock_level);
                if (i11 == null) {
                    i11 = 1;
                }
                if (!map.containsKey(i11)) {
                    map.put(i11, new ArrayList());
                }
                ((List) map.get(i11)).add(childAt);
            }
        }
        for (Map.Entry entry : map.entrySet()) {
            List list = (List) entry.getValue();
            int iRound = ((Integer) entry.getKey()).intValue() == 2 ? Math.round(this.f12293r * 0.66f) : this.f12293r;
            Iterator it = list.iterator();
            float size = 0.0f;
            while (it.hasNext()) {
                int id2 = ((View) it.next()).getId();
                Integer numValueOf = Integer.valueOf(id2);
                HashMap<Integer, androidx.constraintlayout.widget.b.a> map2 = bVar.f2413c;
                if (!map2.containsKey(numValueOf)) {
                    map2.put(Integer.valueOf(id2), new androidx.constraintlayout.widget.b.a());
                }
                androidx.constraintlayout.widget.b.C0019b c0019b = map2.get(Integer.valueOf(id2)).f2417d;
                c0019b.f2469z = R.id.circle_center;
                c0019b.A = iRound;
                c0019b.B = size;
                size += 360.0f / list.size();
            }
        }
        bVar.a(this);
        setConstraintSet(null);
        requestLayout();
    }

    @Override // android.view.View
    public final void onFinishInflate() {
        super.onFinishInflate();
        l();
    }

    @Override // androidx.constraintlayout.widget.ConstraintLayout, android.view.ViewGroup
    public final void onViewRemoved(View view) {
        super.onViewRemoved(view);
        Handler handler = getHandler();
        if (handler != null) {
            e eVar = this.f12292q;
            handler.removeCallbacks(eVar);
            handler.post(eVar);
        }
    }

    @Override // android.view.View
    public final void setBackgroundColor(int i10) {
        this.f12294s.o(ColorStateList.valueOf(i10));
    }
}
