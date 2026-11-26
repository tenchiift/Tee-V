package y6;

import android.text.Layout;
import android.text.SpannableStringBuilder;
import android.text.style.AbsoluteSizeSpan;
import android.text.style.BackgroundColorSpan;
import android.text.style.ForegroundColorSpan;
import android.text.style.RelativeSizeSpan;
import android.text.style.StrikethroughSpan;
import android.text.style.StyleSpan;
import android.text.style.TypefaceSpan;
import android.text.style.UnderlineSpan;
import android.util.Pair;
import d7.j0;
import d7.p;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import java.util.TreeMap;
import java.util.TreeSet;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f37104a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f37105b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f37106c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f37107d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f37108e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final f f37109f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String[] f37110g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f37111h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f37112i;
    public final d j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HashMap<String, Integer> f37113k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final HashMap<String, Integer> f37114l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ArrayList f37115m;

    public d(String str, String str2, long j, long j10, f fVar, String[] strArr, String str3, String str4, d dVar) {
        this.f37104a = str;
        this.f37105b = str2;
        this.f37112i = str4;
        this.f37109f = fVar;
        this.f37110g = strArr;
        this.f37106c = str2 != null;
        this.f37107d = j;
        this.f37108e = j10;
        str3.getClass();
        this.f37111h = str3;
        this.j = dVar;
        this.f37113k = new HashMap<>();
        this.f37114l = new HashMap<>();
    }

    public static d a(String str) {
        return new d(null, str.replaceAll("\r\n", "\n").replaceAll(" *\n *", "\n").replaceAll("\n", " ").replaceAll("[ \t\\x0B\f\r]+", " "), -9223372036854775807L, -9223372036854775807L, null, null, "", null, null);
    }

    public static SpannableStringBuilder e(String str, TreeMap treeMap) {
        if (!treeMap.containsKey(str)) {
            r6.a.C0327a c0327a = new r6.a.C0327a();
            c0327a.f32063a = new SpannableStringBuilder();
            treeMap.put(str, c0327a);
        }
        CharSequence charSequence = ((r6.a.C0327a) treeMap.get(str)).f32063a;
        charSequence.getClass();
        return (SpannableStringBuilder) charSequence;
    }

    public final d b(int i10) {
        ArrayList arrayList = this.f37115m;
        if (arrayList != null) {
            return (d) arrayList.get(i10);
        }
        throw new IndexOutOfBoundsException();
    }

    public final int c() {
        ArrayList arrayList = this.f37115m;
        if (arrayList == null) {
            return 0;
        }
        return arrayList.size();
    }

    public final void d(TreeSet<Long> treeSet, boolean z10) {
        String str = this.f37104a;
        boolean zEquals = "p".equals(str);
        boolean zEquals2 = "div".equals(str);
        if (z10 || zEquals || (zEquals2 && this.f37112i != null)) {
            long j = this.f37107d;
            if (j != -9223372036854775807L) {
                treeSet.add(Long.valueOf(j));
            }
            long j10 = this.f37108e;
            if (j10 != -9223372036854775807L) {
                treeSet.add(Long.valueOf(j10));
            }
        }
        if (this.f37115m == null) {
            return;
        }
        for (int i10 = 0; i10 < this.f37115m.size(); i10++) {
            ((d) this.f37115m.get(i10)).d(treeSet, z10 || zEquals);
        }
    }

    public final boolean f(long j) {
        long j10 = this.f37108e;
        long j11 = this.f37107d;
        if (j11 == -9223372036854775807L && j10 == -9223372036854775807L) {
            return true;
        }
        if (j11 <= j && j10 == -9223372036854775807L) {
            return true;
        }
        if (j11 != -9223372036854775807L || j >= j10) {
            return j11 <= j && j < j10;
        }
        return true;
    }

    public final void g(long j, String str, ArrayList arrayList) {
        String str2;
        String str3 = this.f37111h;
        if (!"".equals(str3)) {
            str = str3;
        }
        if (f(j) && "div".equals(this.f37104a) && (str2 = this.f37112i) != null) {
            arrayList.add(new Pair(str, str2));
            return;
        }
        for (int i10 = 0; i10 < c(); i10++) {
            b(i10).g(j, str, arrayList);
        }
    }

    /* JADX WARN: Code duplicated, block: B:43:0x00b0  */
    /* JADX WARN: Code duplicated, block: B:44:0x00b3  */
    /* JADX WARN: Code duplicated, block: B:47:0x00b9  */
    /* JADX WARN: Code duplicated, block: B:48:0x00bb  */
    public final void h(long j, Map map, HashMap map2, String str, TreeMap treeMap) {
        int i10;
        d dVar;
        f fVarO;
        int i11;
        int i12;
        int i13;
        int i14;
        Map map3 = map;
        if (f(j)) {
            String str2 = this.f37111h;
            String str3 = "".equals(str2) ? str : str2;
            for (Map.Entry<String, Integer> entry : this.f37114l.entrySet()) {
                String key = entry.getKey();
                HashMap<String, Integer> map4 = this.f37113k;
                int iIntValue = map4.containsKey(key) ? map4.get(key).intValue() : 0;
                int iIntValue2 = entry.getValue().intValue();
                if (iIntValue != iIntValue2) {
                    r6.a.C0327a c0327a = (r6.a.C0327a) treeMap.get(key);
                    c0327a.getClass();
                    e eVar = (e) map2.get(str3);
                    eVar.getClass();
                    int i15 = eVar.j;
                    f fVarO2 = a8.d.o(this.f37109f, this.f37110g, map3);
                    SpannableStringBuilder spannableStringBuilder = (SpannableStringBuilder) c0327a.f32063a;
                    if (spannableStringBuilder == null) {
                        spannableStringBuilder = new SpannableStringBuilder();
                        c0327a.f32063a = spannableStringBuilder;
                    }
                    if (fVarO2 != null) {
                        int i16 = fVarO2.f37132h;
                        int i17 = 1;
                        if (((i16 == -1 && fVarO2.f37133i == -1) ? -1 : (i16 == 1 ? (char) 1 : (char) 0) | (fVarO2.f37133i == 1 ? (char) 2 : (char) 0)) != -1) {
                            int i18 = fVarO2.f37132h;
                            if (i18 != -1) {
                                if (i18 == i17) {
                                    i12 = 1;
                                } else {
                                    i12 = 0;
                                }
                                if (fVarO2.f37133i == i17) {
                                    i13 = 2;
                                } else {
                                    i13 = 0;
                                }
                                i14 = i12 | i13;
                            } else if (fVarO2.f37133i == -1) {
                                i17 = 1;
                                i14 = -1;
                            } else {
                                i17 = 1;
                                if (i18 == i17) {
                                    i12 = 1;
                                } else {
                                    i12 = 0;
                                }
                                if (fVarO2.f37133i == i17) {
                                    i13 = 2;
                                } else {
                                    i13 = 0;
                                }
                                i14 = i12 | i13;
                            }
                            StyleSpan styleSpan = new StyleSpan(i14);
                            i10 = 33;
                            spannableStringBuilder.setSpan(styleSpan, iIntValue, iIntValue2, 33);
                        } else {
                            i10 = 33;
                        }
                        if (fVarO2.f37130f == i17) {
                            spannableStringBuilder.setSpan(new StrikethroughSpan(), iIntValue, iIntValue2, i10);
                        }
                        if (fVarO2.f37131g == i17) {
                            spannableStringBuilder.setSpan(new UnderlineSpan(), iIntValue, iIntValue2, i10);
                        }
                        if (fVarO2.f37127c) {
                            if (!fVarO2.f37127c) {
                                throw new IllegalStateException("Font color has not been defined.");
                            }
                            cc.f.a(spannableStringBuilder, new ForegroundColorSpan(fVarO2.f37126b), iIntValue, iIntValue2);
                        }
                        if (fVarO2.f37129e) {
                            if (!fVarO2.f37129e) {
                                throw new IllegalStateException("Background color has not been defined.");
                            }
                            cc.f.a(spannableStringBuilder, new BackgroundColorSpan(fVarO2.f37128d), iIntValue, iIntValue2);
                        }
                        if (fVarO2.f37125a != null) {
                            cc.f.a(spannableStringBuilder, new TypefaceSpan(fVarO2.f37125a), iIntValue, iIntValue2);
                        }
                        b bVar = fVarO2.f37141r;
                        if (bVar != null) {
                            int i19 = bVar.f37086a;
                            if (i19 == -1) {
                                i19 = (i15 == 2 || i15 == 1) ? 3 : 1;
                                i11 = 1;
                            } else {
                                i11 = bVar.f37087b;
                            }
                            int i20 = bVar.f37088c;
                            if (i20 == -2) {
                                i20 = 1;
                            }
                            cc.f.a(spannableStringBuilder, new v6.d(i19, i11, i20), iIntValue, iIntValue2);
                        }
                        int i21 = fVarO2.f37136m;
                        if (i21 == 2) {
                            d dVar2 = this.j;
                            while (true) {
                                if (dVar2 == null) {
                                    dVar2 = null;
                                    break;
                                }
                                f fVarO3 = a8.d.o(dVar2.f37109f, dVar2.f37110g, map3);
                                if (fVarO3 != null && fVarO3.f37136m == 1) {
                                    break;
                                } else {
                                    dVar2 = dVar2.j;
                                }
                            }
                            if (dVar2 != null) {
                                ArrayDeque arrayDeque = new ArrayDeque();
                                arrayDeque.push(dVar2);
                                while (true) {
                                    if (arrayDeque.isEmpty()) {
                                        dVar = null;
                                        break;
                                    }
                                    d dVar3 = (d) arrayDeque.pop();
                                    f fVarO4 = a8.d.o(dVar3.f37109f, dVar3.f37110g, map3);
                                    if (fVarO4 != null && fVarO4.f37136m == 3) {
                                        dVar = dVar3;
                                        break;
                                    }
                                    for (int iC = dVar3.c() - 1; iC >= 0; iC--) {
                                        arrayDeque.push(dVar3.b(iC));
                                    }
                                }
                                if (dVar != null) {
                                    if (dVar.c() != 1 || dVar.b(0).f37105b == null) {
                                        p.d("TtmlRenderUtil", "Skipping rubyText node without exactly one text child.");
                                    } else {
                                        String str4 = dVar.b(0).f37105b;
                                        int i22 = j0.f21513a;
                                        f fVarO5 = a8.d.o(dVar.f37109f, dVar.f37110g, map3);
                                        int i23 = fVarO5 != null ? fVarO5.f37137n : -1;
                                        if (i23 == -1 && (fVarO = a8.d.o(dVar2.f37109f, dVar2.f37110g, map3)) != null) {
                                            i23 = fVarO.f37137n;
                                        }
                                        spannableStringBuilder.setSpan(new v6.c(str4, i23), iIntValue, iIntValue2, 33);
                                    }
                                }
                            }
                        } else if (i21 == 3 || i21 == 4) {
                            spannableStringBuilder.setSpan(new a(), iIntValue, iIntValue2, 33);
                        }
                        if (fVarO2.f37140q == 1) {
                            cc.f.a(spannableStringBuilder, new v6.a(), iIntValue, iIntValue2);
                        }
                        int i24 = fVarO2.j;
                        if (i24 == 1) {
                            cc.f.a(spannableStringBuilder, new AbsoluteSizeSpan((int) fVarO2.f37134k, true), iIntValue, iIntValue2);
                        } else if (i24 == 2) {
                            cc.f.a(spannableStringBuilder, new RelativeSizeSpan(fVarO2.f37134k), iIntValue, iIntValue2);
                        } else if (i24 == 3) {
                            cc.f.a(spannableStringBuilder, new RelativeSizeSpan(fVarO2.f37134k / 100.0f), iIntValue, iIntValue2);
                        }
                        if ("p".equals(this.f37104a)) {
                            float f10 = fVarO2.f37142s;
                            if (f10 != Float.MAX_VALUE) {
                                c0327a.f32078q = (f10 * (-90.0f)) / 100.0f;
                            }
                            Layout.Alignment alignment = fVarO2.f37138o;
                            if (alignment != null) {
                                c0327a.f32065c = alignment;
                            }
                            Layout.Alignment alignment2 = fVarO2.f37139p;
                            if (alignment2 != null) {
                                c0327a.f32066d = alignment2;
                            }
                        }
                    } else {
                        continue;
                    }
                }
            }
            int i25 = 0;
            while (i25 < c()) {
                b(i25).h(j, map3, map2, str3, treeMap);
                i25++;
                map3 = map;
            }
        }
    }

    public final void i(long j, boolean z10, String str, TreeMap treeMap) {
        HashMap<String, Integer> map = this.f37113k;
        map.clear();
        HashMap<String, Integer> map2 = this.f37114l;
        map2.clear();
        String str2 = this.f37104a;
        if ("metadata".equals(str2)) {
            return;
        }
        String str3 = this.f37111h;
        String str4 = "".equals(str3) ? str : str3;
        if (this.f37106c && z10) {
            SpannableStringBuilder spannableStringBuilderE = e(str4, treeMap);
            String str5 = this.f37105b;
            str5.getClass();
            spannableStringBuilderE.append((CharSequence) str5);
            return;
        }
        if ("br".equals(str2) && z10) {
            e(str4, treeMap).append('\n');
            return;
        }
        if (f(j)) {
            for (Map.Entry entry : treeMap.entrySet()) {
                String str6 = (String) entry.getKey();
                CharSequence charSequence = ((r6.a.C0327a) entry.getValue()).f32063a;
                charSequence.getClass();
                map.put(str6, Integer.valueOf(charSequence.length()));
            }
            boolean zEquals = "p".equals(str2);
            for (int i10 = 0; i10 < c(); i10++) {
                b(i10).i(j, z10 || zEquals, str4, treeMap);
            }
            if (zEquals) {
                SpannableStringBuilder spannableStringBuilderE2 = e(str4, treeMap);
                int length = spannableStringBuilderE2.length() - 1;
                while (length >= 0 && spannableStringBuilderE2.charAt(length) == ' ') {
                    length--;
                }
                if (length >= 0 && spannableStringBuilderE2.charAt(length) != '\n') {
                    spannableStringBuilderE2.append('\n');
                }
            }
            for (Map.Entry entry2 : treeMap.entrySet()) {
                String str7 = (String) entry2.getKey();
                CharSequence charSequence2 = ((r6.a.C0327a) entry2.getValue()).f32063a;
                charSequence2.getClass();
                map2.put(str7, Integer.valueOf(charSequence2.length()));
            }
        }
    }
}
