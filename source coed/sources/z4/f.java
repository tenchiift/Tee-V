package z4;

import a1.h;
import android.text.SpannableStringBuilder;
import b5.r;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class f implements u4.e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f37368a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f37369b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long[] f37370c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long[] f37371d;

    public f(ArrayList arrayList) {
        this.f37368a = arrayList;
        int size = arrayList.size();
        this.f37369b = size;
        this.f37370c = new long[size * 2];
        for (int i10 = 0; i10 < this.f37369b; i10++) {
            b bVar = (b) arrayList.get(i10);
            int i11 = i10 * 2;
            long[] jArr = this.f37370c;
            jArr[i11] = bVar.f37347i;
            jArr[i11 + 1] = bVar.j;
        }
        long[] jArr2 = this.f37370c;
        long[] jArrCopyOf = Arrays.copyOf(jArr2, jArr2.length);
        this.f37371d = jArrCopyOf;
        Arrays.sort(jArrCopyOf);
    }

    @Override // u4.e
    public final int a(long j) {
        long[] jArr = this.f37371d;
        int iB = r.b(jArr, j, false, false);
        if (iB < jArr.length) {
            return iB;
        }
        return -1;
    }

    @Override // u4.e
    public final List<u4.b> b(long j) {
        b bVar = null;
        ArrayList arrayList = null;
        SpannableStringBuilder spannableStringBuilder = null;
        for (int i10 = 0; i10 < this.f37369b; i10++) {
            int i11 = i10 * 2;
            long[] jArr = this.f37370c;
            if (jArr[i11] <= j && j < jArr[i11 + 1]) {
                if (arrayList == null) {
                    arrayList = new ArrayList();
                }
                b bVar2 = (b) this.f37368a.get(i10);
                float f10 = bVar2.f34629c;
                CharSequence charSequence = bVar2.f34627a;
                if (f10 != Float.MIN_VALUE || bVar2.f34632f != Float.MIN_VALUE) {
                    arrayList.add(bVar2);
                } else if (bVar == null) {
                    bVar = bVar2;
                } else if (spannableStringBuilder == null) {
                    SpannableStringBuilder spannableStringBuilder2 = new SpannableStringBuilder();
                    spannableStringBuilder2.append(bVar.f34627a).append((CharSequence) "\n").append(charSequence);
                    spannableStringBuilder = spannableStringBuilder2;
                } else {
                    spannableStringBuilder.append((CharSequence) "\n").append(charSequence);
                }
            }
        }
        if (spannableStringBuilder != null) {
            arrayList.add(new b(0L, 0L, spannableStringBuilder, null, Float.MIN_VALUE, Integer.MIN_VALUE, Integer.MIN_VALUE, Float.MIN_VALUE, Integer.MIN_VALUE, Float.MIN_VALUE));
        } else if (bVar != null) {
            arrayList.add(bVar);
        }
        return arrayList != null ? arrayList : Collections.EMPTY_LIST;
    }

    @Override // u4.e
    public final long d(int i10) {
        h.d(i10 >= 0);
        long[] jArr = this.f37371d;
        h.d(i10 < jArr.length);
        return jArr[i10];
    }

    @Override // u4.e
    public final int e() {
        return this.f37371d.length;
    }
}
