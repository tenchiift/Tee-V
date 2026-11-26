package androidx.constraintlayout.widget;

import android.annotation.SuppressLint;
import android.graphics.Canvas;
import android.view.View;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;

/* JADX INFO: loaded from: classes.dex */
public class ReactiveGuide extends View implements c.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f2388a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f2389b;

    @Override // android.view.View
    @SuppressLint({"MissingSuperCall"})
    public final void draw(Canvas canvas) {
    }

    public int getApplyToConstraintSetId() {
        return this.f2389b;
    }

    public int getAttributeId() {
        return this.f2388a;
    }

    @Override // android.view.View
    public final void onMeasure(int i10, int i11) {
        setMeasuredDimension(0, 0);
    }

    public void setAnimateChange(boolean z10) {
    }

    public void setApplyToConstraintSetId(int i10) {
        this.f2389b = i10;
    }

    public void setAttributeId(int i10) {
        HashSet<WeakReference<c.a>> hashSet;
        c sharedValues = ConstraintLayout.getSharedValues();
        int i11 = this.f2388a;
        if (i11 != -1 && (hashSet = sharedValues.f2496a.get(Integer.valueOf(i11))) != null) {
            ArrayList arrayList = new ArrayList();
            for (WeakReference<c.a> weakReference : hashSet) {
                c.a aVar = weakReference.get();
                if (aVar == null || aVar == this) {
                    arrayList.add(weakReference);
                }
            }
            hashSet.removeAll(arrayList);
        }
        this.f2388a = i10;
        if (i10 != -1) {
            HashMap<Integer, HashSet<WeakReference<c.a>>> map = sharedValues.f2496a;
            HashSet<WeakReference<c.a>> hashSet2 = map.get(Integer.valueOf(i10));
            if (hashSet2 == null) {
                hashSet2 = new HashSet<>();
                map.put(Integer.valueOf(i10), hashSet2);
            }
            hashSet2.add(new WeakReference<>(this));
        }
    }

    public void setGuidelineBegin(int i10) {
        ConstraintLayout.a aVar = (ConstraintLayout.a) getLayoutParams();
        aVar.f2326a = i10;
        setLayoutParams(aVar);
    }

    public void setGuidelineEnd(int i10) {
        ConstraintLayout.a aVar = (ConstraintLayout.a) getLayoutParams();
        aVar.f2328b = i10;
        setLayoutParams(aVar);
    }

    public void setGuidelinePercent(float f10) {
        ConstraintLayout.a aVar = (ConstraintLayout.a) getLayoutParams();
        aVar.f2330c = f10;
        setLayoutParams(aVar);
    }

    @Override // android.view.View
    public void setVisibility(int i10) {
    }
}
