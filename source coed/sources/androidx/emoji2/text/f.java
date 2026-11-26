package androidx.emoji2.text;

import android.graphics.Rect;
import android.os.Build;
import android.text.Editable;
import android.text.Selection;
import android.text.Spannable;
import android.text.SpannableString;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.SparseArray;
import android.view.KeyEvent;
import e1.i;
import e1.j;
import java.util.Iterator;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final androidx.emoji2.text.d.j f2669a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h f2670b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final androidx.emoji2.text.d.e f2671c;

    public static class a implements b<j> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public j f2672a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final androidx.emoji2.text.d.j f2673b;

        public a(j jVar, androidx.emoji2.text.d.j jVar2) {
            this.f2672a = jVar;
            this.f2673b = jVar2;
        }

        @Override // androidx.emoji2.text.f.b
        public final boolean a(CharSequence charSequence, int i10, int i11, e1.h hVar) {
            if ((hVar.f21937c & 4) > 0) {
                return true;
            }
            if (this.f2672a == null) {
                this.f2672a = new j(charSequence instanceof Spannable ? (Spannable) charSequence : new SpannableString(charSequence));
            }
            ((androidx.emoji2.text.d.C0021d) this.f2673b).getClass();
            this.f2672a.setSpan(new i(hVar), i10, i11, 33);
            return true;
        }

        @Override // androidx.emoji2.text.f.b
        public final j getResult() {
            return this.f2672a;
        }
    }

    public interface b<T> {
        boolean a(CharSequence charSequence, int i10, int i11, e1.h hVar);

        T getResult();
    }

    public static class c implements b<c> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f2674a;

        public c(String str) {
            this.f2674a = str;
        }

        @Override // androidx.emoji2.text.f.b
        public final boolean a(CharSequence charSequence, int i10, int i11, e1.h hVar) {
            if (!TextUtils.equals(charSequence.subSequence(i10, i11), this.f2674a)) {
                return true;
            }
            hVar.f21937c = (hVar.f21937c & 3) | 4;
            return false;
        }

        @Override // androidx.emoji2.text.f.b
        public final c getResult() {
            return this;
        }
    }

    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f2675a = 1;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final h.a f2676b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public h.a f2677c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public h.a f2678d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f2679e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f2680f;

        public d(h.a aVar) {
            this.f2676b = aVar;
            this.f2677c = aVar;
        }

        public final void a() {
            this.f2675a = 1;
            this.f2677c = this.f2676b;
            this.f2680f = 0;
        }

        public final boolean b() {
            f1.a aVarB = this.f2677c.f2695b.b();
            int iA = aVarB.a(6);
            return !(iA == 0 || aVarB.f22637b.get(iA + aVarB.f22636a) == 0) || this.f2679e == 65039;
        }
    }

    public f(h hVar, androidx.emoji2.text.d.C0021d c0021d, androidx.emoji2.text.b bVar, Set set) {
        this.f2669a = c0021d;
        this.f2670b = hVar;
        this.f2671c = bVar;
        if (set.isEmpty()) {
            return;
        }
        Iterator it = set.iterator();
        while (it.hasNext()) {
            int[] iArr = (int[]) it.next();
            String str = new String(iArr, 0, iArr.length);
            c(str, 0, str.length(), 1, true, new c(str));
        }
    }

    public static boolean a(Editable editable, KeyEvent keyEvent, boolean z10) {
        e1.e[] eVarArr;
        if (KeyEvent.metaStateHasNoModifiers(keyEvent.getMetaState())) {
            int selectionStart = Selection.getSelectionStart(editable);
            int selectionEnd = Selection.getSelectionEnd(editable);
            if (selectionStart != -1 && selectionEnd != -1 && selectionStart == selectionEnd && (eVarArr = (e1.e[]) editable.getSpans(selectionStart, selectionEnd, e1.e.class)) != null && eVarArr.length > 0) {
                for (e1.e eVar : eVarArr) {
                    int spanStart = editable.getSpanStart(eVar);
                    int spanEnd = editable.getSpanEnd(eVar);
                    if ((z10 && spanStart == selectionStart) || ((!z10 && spanEnd == selectionStart) || (selectionStart > spanStart && selectionStart < spanEnd))) {
                        editable.delete(spanStart, spanEnd);
                        return true;
                    }
                }
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x002f  */
    /* JADX WARN: Code duplicated, block: B:42:0x00c0  */
    /* JADX WARN: Multi-variable type inference failed */
    public final boolean b(CharSequence charSequence, int i10, int i11, e1.h hVar) {
        boolean zA;
        if ((hVar.f21937c & 3) == 0) {
            androidx.emoji2.text.d.e eVar = this.f2671c;
            f1.a aVarB = hVar.b();
            int iA = aVarB.a(8);
            short s10 = iA != 0 ? aVarB.f22637b.getShort(iA + aVarB.f22636a) : (short) 0;
            androidx.emoji2.text.b bVar = (androidx.emoji2.text.b) eVar;
            bVar.getClass();
            int i12 = Build.VERSION.SDK_INT;
            if (i12 >= 23 || s10 <= i12) {
                ThreadLocal<StringBuilder> threadLocal = androidx.emoji2.text.b.f2646b;
                if (threadLocal.get() == null) {
                    threadLocal.set(new StringBuilder());
                }
                StringBuilder sb2 = threadLocal.get();
                sb2.setLength(0);
                while (i10 < i11) {
                    sb2.append(charSequence.charAt(i10));
                    i10++;
                }
                TextPaint textPaint = bVar.f2647a;
                String string = sb2.toString();
                ThreadLocal<s0.c<Rect, Rect>> threadLocal2 = l0.c.f27040a;
                if (Build.VERSION.SDK_INT >= 23) {
                    zA = l0.c.a.a(textPaint, string);
                } else {
                    int length = string.length();
                    if (length == 1 && Character.isWhitespace(string.charAt(0))) {
                        zA = true;
                    } else {
                        float fMeasureText = textPaint.measureText("\udfffd");
                        float fMeasureText2 = textPaint.measureText("m");
                        float fMeasureText3 = textPaint.measureText(string);
                        float fMeasureText4 = 0.0f;
                        if (fMeasureText3 != 0.0f) {
                            if (string.codePointCount(0, string.length()) > 1) {
                                if (fMeasureText3 <= fMeasureText2 * 2.0f) {
                                    int i13 = 0;
                                    while (i13 < length) {
                                        int iCharCount = Character.charCount(string.codePointAt(i13)) + i13;
                                        fMeasureText4 += textPaint.measureText(string, i13, iCharCount);
                                        i13 = iCharCount;
                                    }
                                    if (fMeasureText3 >= fMeasureText4) {
                                    }
                                }
                                zA = false;
                            }
                            if (fMeasureText3 != fMeasureText) {
                                zA = true;
                            } else {
                                ThreadLocal<s0.c<Rect, Rect>> threadLocal3 = l0.c.f27040a;
                                s0.c<Rect, Rect> cVar = threadLocal3.get();
                                if (cVar == null) {
                                    cVar = new s0.c(new Rect(), new Rect());
                                    threadLocal3.set(cVar);
                                } else {
                                    ((Rect) cVar.f32332a).setEmpty();
                                    ((Rect) cVar.f32333b).setEmpty();
                                }
                                Object obj = cVar.f32333b;
                                Rect rect = (Rect) cVar.f32332a;
                                textPaint.getTextBounds("\udfffd", 0, 2, rect);
                                textPaint.getTextBounds(string, 0, length, (Rect) obj);
                                zA = !rect.equals(obj);
                            }
                        } else {
                            zA = false;
                        }
                    }
                }
            } else {
                zA = false;
            }
            int i14 = hVar.f21937c & 4;
            hVar.f21937c = zA ? i14 | 2 : i14 | 1;
        }
        return (hVar.f21937c & 3) == 2;
    }

    public final <T> T c(CharSequence charSequence, int i10, int i11, int i12, boolean z10, b<T> bVar) {
        char c10;
        d dVar = new d(this.f2670b.f2692c);
        int i13 = i10;
        int iCodePointAt = Character.codePointAt(charSequence, i10);
        int i14 = 0;
        boolean zA = true;
        int iCharCount = i13;
        while (iCharCount < i11 && i14 < i12 && zA) {
            SparseArray<h.a> sparseArray = dVar.f2677c.f2694a;
            h.a aVar = sparseArray == null ? null : sparseArray.get(iCodePointAt);
            if (dVar.f2675a == 2) {
                if (aVar != null) {
                    dVar.f2677c = aVar;
                    dVar.f2680f++;
                } else {
                    if (iCodePointAt == 65038) {
                        dVar.a();
                    } else if (iCodePointAt != 65039) {
                        h.a aVar2 = dVar.f2677c;
                        if (aVar2.f2695b != null) {
                            if (dVar.f2680f != 1) {
                                dVar.f2678d = aVar2;
                                dVar.a();
                            } else if (dVar.b()) {
                                dVar.f2678d = dVar.f2677c;
                                dVar.a();
                            } else {
                                dVar.a();
                            }
                            c10 = 3;
                        } else {
                            dVar.a();
                        }
                    }
                    c10 = 1;
                }
                c10 = 2;
            } else if (aVar == null) {
                dVar.a();
                c10 = 1;
            } else {
                dVar.f2675a = 2;
                dVar.f2677c = aVar;
                dVar.f2680f = 1;
                c10 = 2;
            }
            dVar.f2679e = iCodePointAt;
            if (c10 == 1) {
                iCharCount = Character.charCount(Character.codePointAt(charSequence, i13)) + i13;
                if (iCharCount < i11) {
                    iCodePointAt = Character.codePointAt(charSequence, iCharCount);
                }
            } else if (c10 == 2) {
                int iCharCount2 = Character.charCount(iCodePointAt) + iCharCount;
                if (iCharCount2 < i11) {
                    iCodePointAt = Character.codePointAt(charSequence, iCharCount2);
                }
                iCharCount = iCharCount2;
            } else if (c10 == 3) {
                if (z10 || !b(charSequence, i13, iCharCount, dVar.f2678d.f2695b)) {
                    zA = bVar.a(charSequence, i13, iCharCount, dVar.f2678d.f2695b);
                    i14++;
                }
            }
            i13 = iCharCount;
        }
        if (dVar.f2675a == 2 && dVar.f2677c.f2695b != null && ((dVar.f2680f > 1 || dVar.b()) && i14 < i12 && zA && (z10 || !b(charSequence, i13, iCharCount, dVar.f2677c.f2695b)))) {
            bVar.a(charSequence, i13, iCharCount, dVar.f2677c.f2695b);
        }
        return bVar.getResult();
    }
}
