package y6;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.text.SpannableStringBuilder;
import android.util.Base64;
import android.util.Pair;
import d7.j0;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.TreeSet;

/* JADX INFO: loaded from: classes.dex */
public final class g implements r6.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d f37143a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long[] f37144b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Map<String, f> f37145c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final HashMap f37146d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HashMap f37147e;

    public g(d dVar, HashMap map, HashMap map2, HashMap map3) {
        this.f37143a = dVar;
        this.f37146d = map2;
        this.f37147e = map3;
        this.f37145c = DesugarCollections.unmodifiableMap(map);
        TreeSet<Long> treeSet = new TreeSet<>();
        int i10 = 0;
        dVar.d(treeSet, false);
        long[] jArr = new long[treeSet.size()];
        Iterator<Long> it = treeSet.iterator();
        while (it.hasNext()) {
            jArr[i10] = it.next().longValue();
            i10++;
        }
        this.f37144b = jArr;
    }

    @Override // r6.d
    public final int a(long j) {
        long[] jArr = this.f37144b;
        int iB = j0.b(jArr, j, false);
        if (iB < jArr.length) {
            return iB;
        }
        return -1;
    }

    @Override // r6.d
    public final List<r6.a> b(long j) {
        ArrayList arrayList = new ArrayList();
        d dVar = this.f37143a;
        dVar.g(j, dVar.f37111h, arrayList);
        TreeMap treeMap = new TreeMap();
        dVar.i(j, false, dVar.f37111h, treeMap);
        String str = dVar.f37111h;
        Map<String, f> map = this.f37145c;
        HashMap map2 = this.f37146d;
        dVar.h(j, map, map2, str, treeMap);
        ArrayList arrayList2 = new ArrayList();
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            Pair pair = (Pair) obj;
            String str2 = (String) this.f37147e.get(pair.second);
            if (str2 != null) {
                byte[] bArrDecode = Base64.decode(str2, 0);
                Bitmap bitmapDecodeByteArray = BitmapFactory.decodeByteArray(bArrDecode, 0, bArrDecode.length);
                e eVar = (e) map2.get(pair.first);
                eVar.getClass();
                r6.a.C0327a c0327a = new r6.a.C0327a();
                c0327a.f32064b = bitmapDecodeByteArray;
                c0327a.f32070h = eVar.f37117b;
                c0327a.f32071i = 0;
                c0327a.f32067e = eVar.f37118c;
                c0327a.f32068f = 0;
                c0327a.f32069g = eVar.f37120e;
                c0327a.f32073l = eVar.f37121f;
                c0327a.f32074m = eVar.f37122g;
                c0327a.f32077p = eVar.j;
                arrayList2.add(c0327a.a());
            }
        }
        for (Map.Entry entry : treeMap.entrySet()) {
            e eVar2 = (e) map2.get(entry.getKey());
            eVar2.getClass();
            r6.a.C0327a c0327a2 = (r6.a.C0327a) entry.getValue();
            CharSequence charSequence = c0327a2.f32063a;
            charSequence.getClass();
            SpannableStringBuilder spannableStringBuilder = (SpannableStringBuilder) charSequence;
            for (a aVar : (a[]) spannableStringBuilder.getSpans(0, spannableStringBuilder.length(), a.class)) {
                spannableStringBuilder.replace(spannableStringBuilder.getSpanStart(aVar), spannableStringBuilder.getSpanEnd(aVar), (CharSequence) "");
            }
            for (int i11 = 0; i11 < spannableStringBuilder.length(); i11++) {
                if (spannableStringBuilder.charAt(i11) == ' ') {
                    int i12 = i11 + 1;
                    int i13 = i12;
                    while (i13 < spannableStringBuilder.length() && spannableStringBuilder.charAt(i13) == ' ') {
                        i13++;
                    }
                    int i14 = i13 - i12;
                    if (i14 > 0) {
                        spannableStringBuilder.delete(i11, i14 + i11);
                    }
                }
            }
            if (spannableStringBuilder.length() > 0 && spannableStringBuilder.charAt(0) == ' ') {
                spannableStringBuilder.delete(0, 1);
            }
            for (int i15 = 0; i15 < spannableStringBuilder.length() - 1; i15++) {
                if (spannableStringBuilder.charAt(i15) == '\n') {
                    int i16 = i15 + 1;
                    if (spannableStringBuilder.charAt(i16) == ' ') {
                        spannableStringBuilder.delete(i16, i15 + 2);
                    }
                }
            }
            if (spannableStringBuilder.length() > 0 && spannableStringBuilder.charAt(spannableStringBuilder.length() - 1) == ' ') {
                spannableStringBuilder.delete(spannableStringBuilder.length() - 1, spannableStringBuilder.length());
            }
            for (int i17 = 0; i17 < spannableStringBuilder.length() - 1; i17++) {
                if (spannableStringBuilder.charAt(i17) == ' ') {
                    int i18 = i17 + 1;
                    if (spannableStringBuilder.charAt(i18) == '\n') {
                        spannableStringBuilder.delete(i17, i18);
                    }
                }
            }
            if (spannableStringBuilder.length() > 0 && spannableStringBuilder.charAt(spannableStringBuilder.length() - 1) == '\n') {
                spannableStringBuilder.delete(spannableStringBuilder.length() - 1, spannableStringBuilder.length());
            }
            float f10 = eVar2.f37118c;
            int i19 = eVar2.f37119d;
            c0327a2.f32067e = f10;
            c0327a2.f32068f = i19;
            c0327a2.f32069g = eVar2.f37120e;
            c0327a2.f32070h = eVar2.f37117b;
            c0327a2.f32073l = eVar2.f37121f;
            float f11 = eVar2.f37124i;
            int i20 = eVar2.f37123h;
            c0327a2.f32072k = f11;
            c0327a2.j = i20;
            c0327a2.f32077p = eVar2.j;
            arrayList2.add(c0327a2.a());
        }
        return arrayList2;
    }

    @Override // r6.d
    public final long d(int i10) {
        return this.f37144b[i10];
    }

    @Override // r6.d
    public final int e() {
        return this.f37144b.length;
    }
}
