package androidx.appcompat.widget;

import android.graphics.Typeface;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class t implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ TextView f2138a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Typeface f2139b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ int f2140c;

    public t(TextView textView, Typeface typeface, int i10) {
        this.f2138a = textView;
        this.f2139b = typeface;
        this.f2140c = i10;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f2138a.setTypeface(this.f2139b, this.f2140c);
    }
}
