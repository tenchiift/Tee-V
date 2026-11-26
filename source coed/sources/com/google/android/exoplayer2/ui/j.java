package com.google.android.exoplayer2.ui;

import android.text.Spannable;
import android.text.SpannableString;
import android.text.Spanned;
import android.text.style.AbsoluteSizeSpan;
import android.text.style.RelativeSizeSpan;

/* JADX INFO: loaded from: classes.dex */
public final class j {
    public static void a(r6.a.C0327a c0327a) {
        c0327a.f32072k = -3.4028235E38f;
        c0327a.j = Integer.MIN_VALUE;
        CharSequence charSequence = c0327a.f32063a;
        if (charSequence instanceof Spanned) {
            if (!(charSequence instanceof Spannable)) {
                c0327a.f32063a = SpannableString.valueOf(charSequence);
            }
            CharSequence charSequence2 = c0327a.f32063a;
            charSequence2.getClass();
            Spannable spannable = (Spannable) charSequence2;
            for (Object obj : spannable.getSpans(0, spannable.length(), Object.class)) {
                if ((obj instanceof AbsoluteSizeSpan) || (obj instanceof RelativeSizeSpan)) {
                    spannable.removeSpan(obj);
                }
            }
        }
    }

    public static float b(int i10, float f10, int i11, int i12) {
        float f11;
        if (f10 != -3.4028235E38f) {
            if (i10 == 0) {
                f11 = i12;
            } else if (i10 == 1) {
                f11 = i11;
            } else if (i10 == 2) {
                return f10;
            }
            return f10 * f11;
        }
        return -3.4028235E38f;
    }
}
