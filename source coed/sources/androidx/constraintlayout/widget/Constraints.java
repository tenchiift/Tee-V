package androidx.constraintlayout.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.ViewGroup;
import d0.d;

/* JADX INFO: loaded from: classes.dex */
public class Constraints extends ViewGroup {

    public static class a extends ConstraintLayout.a {
        public float A0;
        public float B0;
        public float C0;
        public float D0;

        /* JADX INFO: renamed from: r0, reason: collision with root package name */
        public float f2375r0;

        /* JADX INFO: renamed from: s0, reason: collision with root package name */
        public boolean f2376s0;

        /* JADX INFO: renamed from: t0, reason: collision with root package name */
        public float f2377t0;

        /* JADX INFO: renamed from: u0, reason: collision with root package name */
        public float f2378u0;

        /* JADX INFO: renamed from: v0, reason: collision with root package name */
        public float f2379v0;

        /* JADX INFO: renamed from: w0, reason: collision with root package name */
        public float f2380w0;

        /* JADX INFO: renamed from: x0, reason: collision with root package name */
        public float f2381x0;

        /* JADX INFO: renamed from: y0, reason: collision with root package name */
        public float f2382y0;

        /* JADX INFO: renamed from: z0, reason: collision with root package name */
        public float f2383z0;
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateDefaultLayoutParams() {
        a aVar = new a(-2, -2);
        aVar.f2375r0 = 1.0f;
        aVar.f2376s0 = false;
        aVar.f2377t0 = 0.0f;
        aVar.f2378u0 = 0.0f;
        aVar.f2379v0 = 0.0f;
        aVar.f2380w0 = 0.0f;
        aVar.f2381x0 = 1.0f;
        aVar.f2382y0 = 1.0f;
        aVar.f2383z0 = 0.0f;
        aVar.A0 = 0.0f;
        aVar.B0 = 0.0f;
        aVar.C0 = 0.0f;
        aVar.D0 = 0.0f;
        return aVar;
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        Context context = getContext();
        a aVar = new a(context, attributeSet);
        aVar.f2375r0 = 1.0f;
        aVar.f2376s0 = false;
        aVar.f2377t0 = 0.0f;
        aVar.f2378u0 = 0.0f;
        aVar.f2379v0 = 0.0f;
        aVar.f2380w0 = 0.0f;
        aVar.f2381x0 = 1.0f;
        aVar.f2382y0 = 1.0f;
        aVar.f2383z0 = 0.0f;
        aVar.A0 = 0.0f;
        aVar.B0 = 0.0f;
        aVar.C0 = 0.0f;
        aVar.D0 = 0.0f;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d.f21239d);
        int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
        for (int i10 = 0; i10 < indexCount; i10++) {
            int index = typedArrayObtainStyledAttributes.getIndex(i10);
            if (index == 15) {
                aVar.f2375r0 = typedArrayObtainStyledAttributes.getFloat(index, aVar.f2375r0);
            } else if (index == 28) {
                aVar.f2377t0 = typedArrayObtainStyledAttributes.getFloat(index, aVar.f2377t0);
                aVar.f2376s0 = true;
            } else if (index == 23) {
                aVar.f2379v0 = typedArrayObtainStyledAttributes.getFloat(index, aVar.f2379v0);
            } else if (index == 24) {
                aVar.f2380w0 = typedArrayObtainStyledAttributes.getFloat(index, aVar.f2380w0);
            } else if (index == 22) {
                aVar.f2378u0 = typedArrayObtainStyledAttributes.getFloat(index, aVar.f2378u0);
            } else if (index == 20) {
                aVar.f2381x0 = typedArrayObtainStyledAttributes.getFloat(index, aVar.f2381x0);
            } else if (index == 21) {
                aVar.f2382y0 = typedArrayObtainStyledAttributes.getFloat(index, aVar.f2382y0);
            } else if (index == 16) {
                aVar.f2383z0 = typedArrayObtainStyledAttributes.getFloat(index, aVar.f2383z0);
            } else if (index == 17) {
                aVar.A0 = typedArrayObtainStyledAttributes.getFloat(index, aVar.A0);
            } else if (index == 18) {
                aVar.B0 = typedArrayObtainStyledAttributes.getFloat(index, aVar.B0);
            } else if (index == 19) {
                aVar.C0 = typedArrayObtainStyledAttributes.getFloat(index, aVar.C0);
            } else if (index == 27) {
                aVar.D0 = typedArrayObtainStyledAttributes.getFloat(index, aVar.D0);
            }
        }
        typedArrayObtainStyledAttributes.recycle();
        return aVar;
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return new ConstraintLayout.a(layoutParams);
    }

    public b getConstraintSet() {
        getChildCount();
        throw null;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
    }
}
