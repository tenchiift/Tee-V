package l0;

import android.graphics.Rect;
import android.text.TextPaint;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final ThreadLocal<s0.c<Rect, Rect>> f27040a = new ThreadLocal<>();

    public static class a {
        public static boolean a(TextPaint textPaint, String str) {
            return textPaint.hasGlyph(str);
        }
    }
}
