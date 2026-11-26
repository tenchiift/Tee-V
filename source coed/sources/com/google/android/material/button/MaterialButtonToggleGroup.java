package com.google.android.material.button;

import android.content.Context;
import android.content.res.TypedArray;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.RadioButton;
import android.widget.ToggleButton;
import d9.i;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import l9.p;
import studio.scillarium.ottnavigator.R;
import t0.i0;

/* JADX INFO: loaded from: classes.dex */
public class MaterialButtonToggleGroup extends MaterialButtonGroup {

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final /* synthetic */ int f11513r = 0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final LinkedHashSet<b> f11514l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f11515m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f11516n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f11517o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f11518p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public HashSet f11519q;

    public class a extends t0.a {
        public a() {
        }

        @Override // t0.a
        public final void d(View view, u0.b bVar) {
            this.f33862a.onInitializeAccessibilityNodeInfo(view, bVar.f34539a);
            int i10 = MaterialButtonToggleGroup.f11513r;
            int i11 = -1;
            if (view instanceof MaterialButton) {
                int i12 = 0;
                int i13 = 0;
                while (true) {
                    MaterialButtonToggleGroup materialButtonToggleGroup = MaterialButtonToggleGroup.this;
                    if (i12 >= materialButtonToggleGroup.getChildCount()) {
                        break;
                    }
                    if (materialButtonToggleGroup.getChildAt(i12) == view) {
                        i11 = i13;
                        break;
                    }
                    if ((materialButtonToggleGroup.getChildAt(i12) instanceof MaterialButton) && materialButtonToggleGroup.getChildAt(i12).getVisibility() != 8) {
                        i13++;
                    }
                    i12++;
                }
            }
            bVar.l(u0.b.g.a(0, 1, i11, 1, ((MaterialButton) view).f11490o));
        }
    }

    public interface b {
        void a();
    }

    public MaterialButtonToggleGroup(Context context, AttributeSet attributeSet) {
        super(o9.a.a(context, attributeSet, R.attr.materialButtonToggleGroupStyle, R.style.Widget_MaterialComponents_MaterialButtonToggleGroup), attributeSet, R.attr.materialButtonToggleGroupStyle);
        this.f11514l = new LinkedHashSet<>();
        this.f11515m = false;
        this.f11519q = new HashSet();
        TypedArray typedArrayD = i.d(getContext(), attributeSet, n8.a.f28938o, R.attr.materialButtonToggleGroupStyle, R.style.Widget_MaterialComponents_MaterialButtonToggleGroup, new int[0]);
        setSingleSelection(typedArrayD.getBoolean(7, false));
        this.f11518p = typedArrayD.getResourceId(2, -1);
        this.f11517o = typedArrayD.getBoolean(4, false);
        if (this.f11508f == null) {
            this.f11508f = p.b(new l9.a(0.0f));
        }
        setEnabled(typedArrayD.getBoolean(0, true));
        typedArrayD.recycle();
        setImportantForAccessibility(1);
    }

    private String getChildrenA11yClassName() {
        return (this.f11516n ? RadioButton.class : ToggleButton.class).getName();
    }

    private int getVisibleButtonCount() {
        int i10 = 0;
        for (int i11 = 0; i11 < getChildCount(); i11++) {
            if ((getChildAt(i11) instanceof MaterialButton) && getChildAt(i11).getVisibility() != 8) {
                i10++;
            }
        }
        return i10;
    }

    private void setupButtonChild(MaterialButton materialButton) {
        materialButton.setMaxLines(1);
        materialButton.setEllipsize(TextUtils.TruncateAt.END);
        materialButton.setCheckable(true);
        materialButton.setA11yClassName(getChildrenA11yClassName());
    }

    @Override // com.google.android.material.button.MaterialButtonGroup, android.view.ViewGroup
    public final void addView(View view, int i10, ViewGroup.LayoutParams layoutParams) {
        if (!(view instanceof MaterialButton)) {
            Log.e("MButtonToggleGroup", "Child views must be of type MaterialButton.");
            return;
        }
        super.addView(view, i10, layoutParams);
        MaterialButton materialButton = (MaterialButton) view;
        setupButtonChild(materialButton);
        f(materialButton.getId(), materialButton.f11490o);
        i0.q(materialButton, new a());
    }

    public final void f(int i10, boolean z10) {
        if (i10 == -1) {
            Log.e("MButtonToggleGroup", "Button ID is not valid: " + i10);
            return;
        }
        HashSet hashSet = new HashSet(this.f11519q);
        if (z10 && !hashSet.contains(Integer.valueOf(i10))) {
            if (this.f11516n && !hashSet.isEmpty()) {
                hashSet.clear();
            }
            hashSet.add(Integer.valueOf(i10));
        } else {
            if (z10 || !hashSet.contains(Integer.valueOf(i10))) {
                return;
            }
            if (!this.f11517o || hashSet.size() > 1) {
                hashSet.remove(Integer.valueOf(i10));
            }
        }
        g(hashSet);
    }

    public final void g(Set<Integer> set) {
        HashSet hashSet = this.f11519q;
        this.f11519q = new HashSet(set);
        for (int i10 = 0; i10 < getChildCount(); i10++) {
            int id2 = ((MaterialButton) getChildAt(i10)).getId();
            boolean zContains = set.contains(Integer.valueOf(id2));
            View viewFindViewById = findViewById(id2);
            if (viewFindViewById instanceof MaterialButton) {
                this.f11515m = true;
                ((MaterialButton) viewFindViewById).setChecked(zContains);
                this.f11515m = false;
            }
            if (hashSet.contains(Integer.valueOf(id2)) != set.contains(Integer.valueOf(id2))) {
                set.contains(Integer.valueOf(id2));
                Iterator<b> it = this.f11514l.iterator();
                while (it.hasNext()) {
                    it.next().a();
                }
            }
        }
        invalidate();
    }

    public int getCheckedButtonId() {
        if (!this.f11516n || this.f11519q.isEmpty()) {
            return -1;
        }
        return ((Integer) this.f11519q.iterator().next()).intValue();
    }

    public List<Integer> getCheckedButtonIds() {
        ArrayList arrayList = new ArrayList();
        for (int i10 = 0; i10 < getChildCount(); i10++) {
            int id2 = ((MaterialButton) getChildAt(i10)).getId();
            if (this.f11519q.contains(Integer.valueOf(id2))) {
                arrayList.add(Integer.valueOf(id2));
            }
        }
        return arrayList;
    }

    @Override // android.view.View
    public final void onFinishInflate() {
        super.onFinishInflate();
        int i10 = this.f11518p;
        if (i10 != -1) {
            g(Collections.singleton(Integer.valueOf(i10)));
        }
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setCollectionInfo((AccessibilityNodeInfo.CollectionInfo) u0.b.f.a(1, getVisibleButtonCount(), this.f11516n ? 1 : 2).f34556a);
    }

    public void setSelectionRequired(boolean z10) {
        this.f11517o = z10;
    }

    public void setSingleSelection(int i10) {
        setSingleSelection(getResources().getBoolean(i10));
    }

    public void setSingleSelection(boolean z10) {
        if (this.f11516n != z10) {
            this.f11516n = z10;
            g(new HashSet());
        }
        String childrenA11yClassName = getChildrenA11yClassName();
        for (int i10 = 0; i10 < getChildCount(); i10++) {
            ((MaterialButton) getChildAt(i10)).setA11yClassName(childrenA11yClassName);
        }
    }
}
