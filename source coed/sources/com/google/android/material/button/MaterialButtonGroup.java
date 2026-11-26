package com.google.android.material.button;

import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.graphics.Canvas;
import android.util.AttributeSet;
import android.util.Log;
import android.util.Xml;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import com.google.android.material.button.MaterialButton;
import com.google.android.material.button.MaterialButtonGroup;
import com.huawei.hms.framework.common.NetworkUtil;
import d9.i;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.TreeMap;
import l9.d;
import l9.k;
import l9.p;
import l9.q;
import l9.r;
import org.xmlpull.v1.XmlPullParserException;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class MaterialButtonGroup extends LinearLayout {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final /* synthetic */ int f11502k = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f11503a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList f11504b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a f11505c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final t8.a f11506d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Integer[] f11507e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public p f11508f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public q f11509g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f11510h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public r f11511i;
    public boolean j;

    public class a implements MaterialButton.c {
        public a() {
        }
    }

    public MaterialButtonGroup(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, R.attr.materialButtonGroupStyle);
    }

    /* JADX WARN: Type inference failed for: r11v5, types: [t8.a] */
    public MaterialButtonGroup(Context context, AttributeSet attributeSet, int i10) {
        p pVarB;
        int next;
        r rVar;
        int next2;
        super(o9.a.a(context, attributeSet, i10, R.style.Widget_Material3_MaterialButtonGroup), attributeSet, i10);
        this.f11503a = new ArrayList();
        this.f11504b = new ArrayList();
        this.f11505c = new a();
        this.f11506d = new Comparator() { // from class: t8.a
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                MaterialButton materialButton = (MaterialButton) obj;
                MaterialButton materialButton2 = (MaterialButton) obj2;
                int i11 = MaterialButtonGroup.f11502k;
                int iCompareTo = Boolean.valueOf(materialButton.f11490o).compareTo(Boolean.valueOf(materialButton2.f11490o));
                if (iCompareTo != 0) {
                    return iCompareTo;
                }
                int iCompareTo2 = Boolean.valueOf(materialButton.isPressed()).compareTo(Boolean.valueOf(materialButton2.isPressed()));
                if (iCompareTo2 != 0) {
                    return iCompareTo2;
                }
                MaterialButtonGroup materialButtonGroup = this.f34389a;
                return Integer.compare(materialButtonGroup.indexOfChild(materialButton), materialButtonGroup.indexOfChild(materialButton2));
            }
        };
        this.j = true;
        Context context2 = getContext();
        TypedArray typedArrayD = i.d(context2, attributeSet, n8.a.f28937n, i10, R.style.Widget_Material3_MaterialButtonGroup, new int[0]);
        if (typedArrayD.hasValue(2)) {
            int resourceId = typedArrayD.getResourceId(2, 0);
            if (resourceId != 0 && context2.getResources().getResourceTypeName(resourceId).equals("xml")) {
                try {
                    XmlResourceParser xml = context2.getResources().getXml(resourceId);
                    try {
                        rVar = new r();
                        rVar.f27655c = new int[10][];
                        rVar.f27656d = new r.a[10];
                        AttributeSet attributeSetAsAttributeSet = Xml.asAttributeSet(xml);
                        do {
                            next2 = xml.next();
                            if (next2 == 2) {
                                break;
                            }
                        } while (next2 != 1);
                        if (next2 != 2) {
                            throw new XmlPullParserException("No start tag found");
                        }
                        if (xml.getName().equals("selector")) {
                            rVar.a(context2, xml, attributeSetAsAttributeSet, context2.getTheme());
                        }
                        xml.close();
                    } catch (Throwable th2) {
                        if (xml == null) {
                            throw th2;
                        }
                        try {
                            xml.close();
                            throw th2;
                        } catch (Throwable th3) {
                            th2.addSuppressed(th3);
                            throw th2;
                        }
                    }
                } catch (Resources.NotFoundException | IOException | XmlPullParserException unused) {
                    rVar = null;
                }
            } else {
                rVar = null;
            }
            this.f11511i = rVar;
        }
        if (typedArrayD.hasValue(4)) {
            q qVarB = q.b(context2, typedArrayD, 4);
            this.f11509g = qVarB;
            if (qVarB == null) {
                q.a aVar = new q.a(k.a(context2, typedArrayD.getResourceId(4, 0), typedArrayD.getResourceId(5, 0)).a());
                this.f11509g = aVar.f27645a != 0 ? new q(aVar) : null;
            }
        }
        if (typedArrayD.hasValue(3)) {
            l9.a aVar2 = new l9.a(0.0f);
            int resourceId2 = typedArrayD.getResourceId(3, 0);
            if (resourceId2 != 0 && context2.getResources().getResourceTypeName(resourceId2).equals("xml")) {
                try {
                    XmlResourceParser xml2 = context2.getResources().getXml(resourceId2);
                    try {
                        p pVar = new p();
                        AttributeSet attributeSetAsAttributeSet2 = Xml.asAttributeSet(xml2);
                        do {
                            next = xml2.next();
                            if (next == 2) {
                                break;
                            }
                        } while (next != 1);
                        if (next != 2) {
                            throw new XmlPullParserException("No start tag found");
                        }
                        if (xml2.getName().equals("selector")) {
                            pVar.d(context2, xml2, attributeSetAsAttributeSet2, context2.getTheme());
                        }
                        xml2.close();
                        pVarB = pVar;
                    } catch (Throwable th4) {
                        if (xml2 == null) {
                            throw th4;
                        }
                        try {
                            xml2.close();
                            throw th4;
                        } catch (Throwable th5) {
                            th4.addSuppressed(th5);
                            throw th4;
                        }
                    }
                } catch (Resources.NotFoundException | IOException | XmlPullParserException unused2) {
                    pVarB = p.b(aVar2);
                }
            } else {
                pVarB = p.b(k.d(typedArrayD, 3, aVar2));
            }
            this.f11508f = pVarB;
        }
        this.f11510h = typedArrayD.getDimensionPixelSize(1, 0);
        setChildrenDrawingOrderEnabled(true);
        setEnabled(typedArrayD.getBoolean(0, true));
        typedArrayD.recycle();
    }

    private int getFirstVisibleChildIndex() {
        int childCount = getChildCount();
        for (int i10 = 0; i10 < childCount; i10++) {
            if (c(i10)) {
                return i10;
            }
        }
        return -1;
    }

    private int getLastVisibleChildIndex() {
        for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
            if (c(childCount)) {
                return childCount;
            }
        }
        return -1;
    }

    private void setGeneratedIdIfNeeded(MaterialButton materialButton) {
        if (materialButton.getId() == -1) {
            materialButton.setId(View.generateViewId());
        }
    }

    public final void a() {
        int iMin;
        int firstVisibleChildIndex = getFirstVisibleChildIndex();
        if (firstVisibleChildIndex == -1) {
            return;
        }
        for (int i10 = firstVisibleChildIndex + 1; i10 < getChildCount(); i10++) {
            MaterialButton materialButton = (MaterialButton) getChildAt(i10);
            MaterialButton materialButton2 = (MaterialButton) getChildAt(i10 - 1);
            if (this.f11510h <= 0) {
                iMin = Math.min(materialButton.getStrokeWidth(), materialButton2.getStrokeWidth());
                materialButton.setShouldDrawSurfaceColorStroke(true);
                materialButton2.setShouldDrawSurfaceColorStroke(true);
            } else {
                materialButton.setShouldDrawSurfaceColorStroke(false);
                materialButton2.setShouldDrawSurfaceColorStroke(false);
                iMin = 0;
            }
            ViewGroup.LayoutParams layoutParams = materialButton.getLayoutParams();
            LinearLayout.LayoutParams layoutParams2 = layoutParams instanceof LinearLayout.LayoutParams ? (LinearLayout.LayoutParams) layoutParams : new LinearLayout.LayoutParams(layoutParams.width, layoutParams.height);
            if (getOrientation() == 0) {
                layoutParams2.setMarginEnd(0);
                layoutParams2.setMarginStart(this.f11510h - iMin);
                layoutParams2.topMargin = 0;
            } else {
                layoutParams2.bottomMargin = 0;
                layoutParams2.topMargin = this.f11510h - iMin;
                layoutParams2.setMarginStart(0);
            }
            materialButton.setLayoutParams(layoutParams2);
        }
        if (getChildCount() == 0 || firstVisibleChildIndex == -1) {
            return;
        }
        LinearLayout.LayoutParams layoutParams3 = (LinearLayout.LayoutParams) ((MaterialButton) getChildAt(firstVisibleChildIndex)).getLayoutParams();
        if (getOrientation() == 1) {
            layoutParams3.topMargin = 0;
            layoutParams3.bottomMargin = 0;
        } else {
            layoutParams3.setMarginEnd(0);
            layoutParams3.setMarginStart(0);
            layoutParams3.leftMargin = 0;
            layoutParams3.rightMargin = 0;
        }
    }

    @Override // android.view.ViewGroup
    public void addView(View view, int i10, ViewGroup.LayoutParams layoutParams) {
        if (!(view instanceof MaterialButton)) {
            Log.e("MButtonGroup", "Child views must be of type MaterialButton.");
            return;
        }
        d();
        this.j = true;
        super.addView(view, i10, layoutParams);
        MaterialButton materialButton = (MaterialButton) view;
        setGeneratedIdIfNeeded(materialButton);
        materialButton.setOnPressedChangeListenerInternal(this.f11505c);
        this.f11503a.add(materialButton.getShapeAppearanceModel());
        this.f11504b.add(materialButton.getStateListShapeAppearanceModel());
        materialButton.setEnabled(isEnabled());
    }

    public final void b() {
        MaterialButton materialButton;
        MaterialButton materialButton2;
        float fMax;
        if (this.f11511i == null || getChildCount() == 0) {
            return;
        }
        int firstVisibleChildIndex = getFirstVisibleChildIndex();
        int lastVisibleChildIndex = getLastVisibleChildIndex();
        int iMin = NetworkUtil.UNAVAILABLE;
        for (int i10 = firstVisibleChildIndex; i10 <= lastVisibleChildIndex; i10++) {
            if (c(i10)) {
                int iMin2 = 0;
                if (c(i10) && this.f11511i != null) {
                    MaterialButton materialButton3 = (MaterialButton) getChildAt(i10);
                    r rVar = this.f11511i;
                    int width = materialButton3.getWidth();
                    int i11 = -width;
                    for (int i12 = 0; i12 < rVar.f27653a; i12++) {
                        r.b bVar = rVar.f27656d[i12].f27657a;
                        r.c cVar = bVar.f27658a;
                        float f10 = bVar.f27659b;
                        if (cVar == r.c.f27661b) {
                            fMax = Math.max(i11, f10);
                        } else {
                            if (cVar == r.c.f27660a) {
                                fMax = Math.max(i11, width * f10);
                            }
                        }
                        i11 = (int) fMax;
                    }
                    int iMax = Math.max(0, i11);
                    int i13 = i10 - 1;
                    while (true) {
                        materialButton = null;
                        if (i13 < 0) {
                            materialButton2 = null;
                            break;
                        } else {
                            if (c(i13)) {
                                materialButton2 = (MaterialButton) getChildAt(i13);
                                break;
                            }
                            i13--;
                        }
                    }
                    int allowedWidthDecrease = materialButton2 == null ? 0 : materialButton2.getAllowedWidthDecrease();
                    int childCount = getChildCount();
                    for (int i14 = i10 + 1; i14 < childCount; i14++) {
                        if (c(i14)) {
                            materialButton = (MaterialButton) getChildAt(i14);
                            break;
                        }
                    }
                    iMin2 = Math.min(iMax, allowedWidthDecrease + (materialButton != null ? materialButton.getAllowedWidthDecrease() : 0));
                }
                if (i10 != firstVisibleChildIndex && i10 != lastVisibleChildIndex) {
                    iMin2 /= 2;
                }
                iMin = Math.min(iMin, iMin2);
            }
        }
        int i15 = firstVisibleChildIndex;
        while (i15 <= lastVisibleChildIndex) {
            if (c(i15)) {
                ((MaterialButton) getChildAt(i15)).setSizeChange(this.f11511i);
                ((MaterialButton) getChildAt(i15)).setWidthChangeMax((i15 == firstVisibleChildIndex || i15 == lastVisibleChildIndex) ? iMin : iMin * 2);
            }
            i15++;
        }
    }

    public final boolean c(int i10) {
        return getChildAt(i10).getVisibility() != 8;
    }

    public final void d() {
        for (int i10 = 0; i10 < getChildCount(); i10++) {
            MaterialButton materialButton = (MaterialButton) getChildAt(i10);
            LinearLayout.LayoutParams layoutParams = materialButton.f11496v;
            if (layoutParams != null) {
                materialButton.setLayoutParams(layoutParams);
                materialButton.f11496v = null;
                materialButton.f11494s = -1.0f;
            }
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void dispatchDraw(Canvas canvas) {
        TreeMap treeMap = new TreeMap(this.f11506d);
        int childCount = getChildCount();
        for (int i10 = 0; i10 < childCount; i10++) {
            treeMap.put((MaterialButton) getChildAt(i10), Integer.valueOf(i10));
        }
        this.f11507e = (Integer[]) treeMap.values().toArray(new Integer[0]);
        super.dispatchDraw(canvas);
    }

    public final void e() {
        q.a aVar;
        int i10;
        if (!(this.f11508f == null && this.f11509g == null) && this.j) {
            this.j = false;
            int childCount = getChildCount();
            int firstVisibleChildIndex = getFirstVisibleChildIndex();
            int lastVisibleChildIndex = getLastVisibleChildIndex();
            int i11 = 0;
            while (i11 < childCount) {
                MaterialButton materialButton = (MaterialButton) getChildAt(i11);
                if (materialButton.getVisibility() != 8) {
                    boolean z10 = i11 == firstVisibleChildIndex;
                    boolean z11 = i11 == lastVisibleChildIndex;
                    q qVar = this.f11509g;
                    if (qVar == null || (!z10 && !z11)) {
                        qVar = (q) this.f11504b.get(i11);
                    }
                    if (qVar == null) {
                        aVar = new q.a((k) this.f11503a.get(i11));
                    } else {
                        q.a aVar2 = new q.a();
                        int i12 = qVar.f27637a;
                        aVar2.f27645a = i12;
                        aVar2.f27646b = qVar.f27638b;
                        int[][] iArr = qVar.f27639c;
                        int[][] iArr2 = new int[iArr.length][];
                        aVar2.f27647c = iArr2;
                        k[] kVarArr = qVar.f27640d;
                        aVar2.f27648d = new k[kVarArr.length];
                        System.arraycopy(iArr, 0, iArr2, 0, i12);
                        System.arraycopy(kVarArr, 0, aVar2.f27648d, 0, aVar2.f27645a);
                        aVar2.f27649e = qVar.f27641e;
                        aVar2.f27650f = qVar.f27642f;
                        aVar2.f27651g = qVar.f27643g;
                        aVar2.f27652h = qVar.f27644h;
                        aVar = aVar2;
                    }
                    boolean z12 = getOrientation() == 0;
                    boolean z13 = getLayoutDirection() == 1;
                    if (z12) {
                        i10 = z10 ? 5 : 0;
                        if (z11) {
                            i10 |= 10;
                        }
                        if (z13) {
                            i10 = ((i10 & 10) >> 1) | ((i10 & 5) << 1);
                        }
                    } else {
                        i10 = z10 ? 3 : 0;
                        if (z11) {
                            i10 |= 12;
                        }
                    }
                    int i13 = ~i10;
                    p pVar = this.f11508f;
                    if ((i13 | 1) == i13) {
                        aVar.f27649e = pVar;
                    }
                    if ((i13 | 2) == i13) {
                        aVar.f27650f = pVar;
                    }
                    if ((i13 | 4) == i13) {
                        aVar.f27651g = pVar;
                    }
                    if ((i13 | 8) == i13) {
                        aVar.f27652h = pVar;
                    }
                    q qVar2 = aVar.f27645a == 0 ? null : new q(aVar);
                    if (qVar2.d()) {
                        materialButton.setStateListShapeAppearanceModel(qVar2);
                    } else {
                        materialButton.setShapeAppearanceModel(qVar2.c());
                    }
                }
                i11++;
            }
        }
    }

    public r getButtonSizeChange() {
        return this.f11511i;
    }

    @Override // android.view.ViewGroup
    public final int getChildDrawingOrder(int i10, int i11) {
        Integer[] numArr = this.f11507e;
        if (numArr != null && i11 < numArr.length) {
            return numArr[i11].intValue();
        }
        Log.w("MButtonGroup", "Child order wasn't updated");
        return i11;
    }

    public d getInnerCornerSize() {
        return this.f11508f.f27634b;
    }

    public p getInnerCornerSizeStateList() {
        return this.f11508f;
    }

    public k getShapeAppearance() {
        q qVar = this.f11509g;
        if (qVar == null) {
            return null;
        }
        return qVar.c();
    }

    public int getSpacing() {
        return this.f11510h;
    }

    public q getStateListShapeAppearance() {
        return this.f11509g;
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        super.onLayout(z10, i10, i11, i12, i13);
        if (z10) {
            d();
            b();
        }
    }

    @Override // android.widget.LinearLayout, android.view.View
    public final void onMeasure(int i10, int i11) {
        e();
        a();
        super.onMeasure(i10, i11);
    }

    @Override // android.view.ViewGroup
    public final void onViewRemoved(View view) {
        super.onViewRemoved(view);
        if (view instanceof MaterialButton) {
            ((MaterialButton) view).setOnPressedChangeListenerInternal(null);
        }
        int iIndexOfChild = indexOfChild(view);
        if (iIndexOfChild >= 0) {
            this.f11503a.remove(iIndexOfChild);
            this.f11504b.remove(iIndexOfChild);
        }
        this.j = true;
        e();
        d();
        a();
    }

    public void setButtonSizeChange(r rVar) {
        if (this.f11511i != rVar) {
            this.f11511i = rVar;
            b();
            requestLayout();
            invalidate();
        }
    }

    @Override // android.view.View
    public void setEnabled(boolean z10) {
        super.setEnabled(z10);
        for (int i10 = 0; i10 < getChildCount(); i10++) {
            ((MaterialButton) getChildAt(i10)).setEnabled(z10);
        }
    }

    public void setInnerCornerSize(d dVar) {
        this.f11508f = p.b(dVar);
        this.j = true;
        e();
        invalidate();
    }

    public void setInnerCornerSizeStateList(p pVar) {
        this.f11508f = pVar;
        this.j = true;
        e();
        invalidate();
    }

    @Override // android.widget.LinearLayout
    public void setOrientation(int i10) {
        if (getOrientation() != i10) {
            this.j = true;
        }
        super.setOrientation(i10);
    }

    public void setShapeAppearance(k kVar) {
        q.a aVar = new q.a(kVar);
        this.f11509g = aVar.f27645a == 0 ? null : new q(aVar);
        this.j = true;
        e();
        invalidate();
    }

    public void setSpacing(int i10) {
        this.f11510h = i10;
        invalidate();
        requestLayout();
    }

    public void setStateListShapeAppearance(q qVar) {
        this.f11509g = qVar;
        this.j = true;
        e();
        invalidate();
    }
}
