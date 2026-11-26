package androidx.emoji2.text;

import android.text.TextPaint;

/* JADX INFO: loaded from: classes.dex */
public final class b implements d.e {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final ThreadLocal<StringBuilder> f2646b = new ThreadLocal<>();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TextPaint f2647a;

    public b() {
        TextPaint textPaint = new TextPaint();
        this.f2647a = textPaint;
        textPaint.setTextSize(10.0f);
    }
}
