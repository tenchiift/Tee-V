package xc;

import androidx.appcompat.widget.q;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes3.dex */
public class o extends n {
    public static String n0(int i10, String str) {
        if (i10 < 0) {
            throw new IllegalArgumentException(q.d(i10, "Requested character count ", " is less than zero.").toString());
        }
        int length = str.length();
        if (i10 > length) {
            i10 = length;
        }
        return str.substring(i10);
    }

    public static String o0(int i10, String str) {
        if (i10 < 0) {
            throw new IllegalArgumentException(q.d(i10, "Requested character count ", " is less than zero.").toString());
        }
        int length = str.length() - i10;
        if (length < 0) {
            length = 0;
        }
        return r0(length, str);
    }

    public static char p0(CharSequence charSequence) {
        if (charSequence.length() != 0) {
            return charSequence.charAt(charSequence.length() - 1);
        }
        throw new NoSuchElementException("Char sequence is empty.");
    }

    public static CharSequence q0(CharSequence charSequence, int i10) {
        if (i10 < 0) {
            throw new IllegalArgumentException(q.d(i10, "Requested character count ", " is less than zero.").toString());
        }
        int length = charSequence.length();
        if (i10 > length) {
            i10 = length;
        }
        return charSequence.subSequence(0, i10);
    }

    public static String r0(int i10, String str) {
        if (i10 < 0) {
            throw new IllegalArgumentException(q.d(i10, "Requested character count ", " is less than zero.").toString());
        }
        int length = str.length();
        if (i10 > length) {
            i10 = length;
        }
        return str.substring(0, i10);
    }

    public static String s0(int i10, String str) {
        if (i10 < 0) {
            throw new IllegalArgumentException(q.d(i10, "Requested character count ", " is less than zero.").toString());
        }
        int length = str.length();
        if (i10 > length) {
            i10 = length;
        }
        return str.substring(length - i10);
    }
}
