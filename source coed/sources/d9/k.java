package d9;

import android.view.View;
import android.view.ViewGroup;
import com.google.android.material.bottomsheet.BottomSheetBehavior;
import t0.t;
import t0.x0;

/* JADX INFO: loaded from: classes.dex */
public final class k implements t {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ s8.b f21654a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ m.a f21655b;

    public k(s8.b bVar, m.a aVar) {
        this.f21654a = bVar;
        this.f21655b = aVar;
    }

    /* JADX WARN: Code duplicated, block: B:37:0x0091  */
    @Override // t0.t
    public final x0 a(View view, x0 x0Var) {
        boolean z10;
        boolean z11;
        m.a aVar = this.f21655b;
        int i10 = aVar.f21656a;
        int i11 = aVar.f21657b;
        int i12 = aVar.f21658c;
        x0.o oVar = x0Var.f33986a;
        l0.b bVarF = oVar.f(519);
        l0.b bVarF2 = oVar.f(32);
        s8.b bVar = this.f21654a;
        BottomSheetBehavior bottomSheetBehavior = bVar.f32627b;
        int i13 = bVarF.f27037b;
        int i14 = bVarF.f27038c;
        int i15 = bVarF.f27036a;
        bottomSheetBehavior.f11457w = i13;
        boolean z12 = view.getLayoutDirection() == 1;
        int paddingBottom = view.getPaddingBottom();
        int paddingLeft = view.getPaddingLeft();
        int paddingRight = view.getPaddingRight();
        boolean z13 = bottomSheetBehavior.f11450o;
        if (z13) {
            int iA = x0Var.a();
            bottomSheetBehavior.f11456v = iA;
            paddingBottom = iA + i12;
        }
        if (bottomSheetBehavior.f11451p) {
            paddingLeft = (z12 ? i11 : i10) + i15;
        }
        int i16 = paddingLeft;
        if (bottomSheetBehavior.f11452q) {
            if (!z12) {
                i10 = i11;
            }
            paddingRight = i10 + i14;
        }
        int i17 = paddingRight;
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
        if (!bottomSheetBehavior.f11454s || marginLayoutParams.leftMargin == i15) {
            z10 = false;
        } else {
            marginLayoutParams.leftMargin = i15;
            z10 = true;
        }
        if (bottomSheetBehavior.f11455t && marginLayoutParams.rightMargin != i14) {
            marginLayoutParams.rightMargin = i14;
            z10 = true;
        }
        if (bottomSheetBehavior.u) {
            int i18 = marginLayoutParams.topMargin;
            int i19 = bVarF.f27037b;
            if (i18 != i19) {
                marginLayoutParams.topMargin = i19;
                z11 = true;
            } else {
                z11 = z10;
            }
        } else {
            z11 = z10;
        }
        if (z11) {
            view.setLayoutParams(marginLayoutParams);
        }
        view.setPadding(i16, view.getPaddingTop(), i17, paddingBottom);
        boolean z14 = bVar.f32626a;
        if (z14) {
            bottomSheetBehavior.f11448m = bVarF2.f27039d;
        }
        if (!z13 && !z14) {
            return x0Var;
        }
        bottomSheetBehavior.M();
        return x0Var;
    }
}
