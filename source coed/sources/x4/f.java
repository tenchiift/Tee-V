package x4;

import android.text.SpannableStringBuilder;
import b5.r;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.TreeSet;

/* JADX INFO: loaded from: classes.dex */
public final class f implements u4.e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f36704a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long[] f36705b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Map<String, e> f36706c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final HashMap f36707d;

    public f(b bVar, HashMap map, HashMap map2) {
        this.f36704a = bVar;
        this.f36707d = map2;
        this.f36706c = DesugarCollections.unmodifiableMap(map);
        bVar.getClass();
        TreeSet<Long> treeSet = new TreeSet<>();
        int i10 = 0;
        bVar.b(treeSet, false);
        long[] jArr = new long[treeSet.size()];
        Iterator<Long> it = treeSet.iterator();
        while (it.hasNext()) {
            jArr[i10] = it.next().longValue();
            i10++;
        }
        this.f36705b = jArr;
    }

    @Override // u4.e
    public final int a(long j) {
        long[] jArr = this.f36705b;
        int iB = r.b(jArr, j, false, false);
        if (iB < jArr.length) {
            return iB;
        }
        return -1;
    }

    @Override // u4.e
    public final List<u4.b> b(long j) {
        int i10;
        int i11;
        b bVar = this.f36704a;
        bVar.getClass();
        TreeMap treeMap = new TreeMap();
        bVar.e(j, false, bVar.f36675g, treeMap);
        bVar.d(this.f36706c, treeMap);
        ArrayList arrayList = new ArrayList();
        for (Map.Entry entry : treeMap.entrySet()) {
            d dVar = (d) this.f36707d.get(entry.getKey());
            SpannableStringBuilder spannableStringBuilder = (SpannableStringBuilder) entry.getValue();
            int length = spannableStringBuilder.length();
            int i12 = 0;
            for (int i13 = 0; i13 < length; i13++) {
                if (spannableStringBuilder.charAt(i13) == ' ') {
                    int i14 = i13 + 1;
                    int i15 = i14;
                    while (i15 < spannableStringBuilder.length() && spannableStringBuilder.charAt(i15) == ' ') {
                        i15++;
                    }
                    int i16 = i15 - i14;
                    if (i16 > 0) {
                        spannableStringBuilder.delete(i13, i13 + i16);
                        length -= i16;
                    }
                }
            }
            if (length > 0 && spannableStringBuilder.charAt(0) == ' ') {
                spannableStringBuilder.delete(0, 1);
                length--;
            }
            int i17 = 0;
            while (true) {
                i10 = length - 1;
                if (i17 >= i10) {
                    break;
                }
                if (spannableStringBuilder.charAt(i17) == '\n') {
                    int i18 = i17 + 1;
                    if (spannableStringBuilder.charAt(i18) == ' ') {
                        spannableStringBuilder.delete(i18, i17 + 2);
                        length--;
                    }
                }
                i17++;
            }
            if (length > 0 && spannableStringBuilder.charAt(i10) == ' ') {
                spannableStringBuilder.delete(i10, length);
                length--;
            }
            while (true) {
                i11 = length - 1;
                if (i12 >= i11) {
                    break;
                }
                if (spannableStringBuilder.charAt(i12) == ' ') {
                    int i19 = i12 + 1;
                    if (spannableStringBuilder.charAt(i19) == '\n') {
                        spannableStringBuilder.delete(i12, i19);
                        length--;
                    }
                }
                i12++;
            }
            if (length > 0 && spannableStringBuilder.charAt(i11) == '\n') {
                spannableStringBuilder.delete(i11, length);
            }
            arrayList.add(new u4.b(spannableStringBuilder, null, dVar.f36689b, dVar.f36690c, Integer.MIN_VALUE, dVar.f36688a, Integer.MIN_VALUE, dVar.f36691d));
        }
        return arrayList;
    }

    @Override // u4.e
    public final long d(int i10) {
        return this.f36705b[i10];
    }

    @Override // u4.e
    public final int e() {
        return this.f36705b.length;
    }
}
