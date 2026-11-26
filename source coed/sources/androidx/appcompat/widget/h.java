package androidx.appcompat.widget;

import android.content.res.TypedArray;
import android.text.InputFilter;
import android.util.AttributeSet;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TextView f2066a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final g1.f f2067b;

    public h(TextView textView) {
        this.f2066a = textView;
        this.f2067b = new g1.f(textView);
    }

    public final InputFilter[] a(InputFilter[] inputFilterArr) {
        return this.f2067b.f23078a.a(inputFilterArr);
    }

    public final void b(AttributeSet attributeSet, int i10) {
        TypedArray typedArrayObtainStyledAttributes = this.f2066a.getContext().obtainStyledAttributes(attributeSet, i.a.f24165i, i10, 0);
        try {
            boolean z10 = typedArrayObtainStyledAttributes.hasValue(14) ? typedArrayObtainStyledAttributes.getBoolean(14, true) : true;
            typedArrayObtainStyledAttributes.recycle();
            d(z10);
        } catch (Throwable th2) {
            typedArrayObtainStyledAttributes.recycle();
            throw th2;
        }
    }

    public final void c(boolean z10) {
        this.f2067b.f23078a.c(z10);
    }

    public final void d(boolean z10) {
        this.f2067b.f23078a.d(z10);
    }
}
