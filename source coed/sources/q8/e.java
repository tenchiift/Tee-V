package q8;

import android.view.View;
import android.view.ViewGroup;
import android.view.ViewPropertyAnimator;

/* JADX INFO: loaded from: classes.dex */
public final class e extends i {
    @Override // q8.i
    public final <V extends View> int a(V v3, ViewGroup.MarginLayoutParams marginLayoutParams) {
        return v3.getMeasuredWidth() + marginLayoutParams.leftMargin;
    }

    @Override // q8.i
    public final int b() {
        return 2;
    }

    @Override // q8.i
    public final ViewPropertyAnimator c(int i10, View view) {
        return view.animate().translationX(-i10);
    }
}
