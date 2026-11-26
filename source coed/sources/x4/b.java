package x4;

import android.text.SpannableStringBuilder;
import android.text.style.AbsoluteSizeSpan;
import android.text.style.AlignmentSpan;
import android.text.style.BackgroundColorSpan;
import android.text.style.ForegroundColorSpan;
import android.text.style.RelativeSizeSpan;
import android.text.style.StrikethroughSpan;
import android.text.style.StyleSpan;
import android.text.style.TypefaceSpan;
import android.text.style.UnderlineSpan;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import java.util.TreeMap;
import java.util.TreeSet;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f36669a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f36670b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f36671c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f36672d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f36673e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final e f36674f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f36675g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String[] f36676h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HashMap<String, Integer> f36677i;
    public final HashMap<String, Integer> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ArrayList f36678k;

    public b(String str, String str2, long j, long j10, e eVar, String[] strArr, String str3) {
        this.f36669a = str;
        this.f36670b = str2;
        this.f36674f = eVar;
        this.f36676h = strArr;
        this.f36671c = str2 != null;
        this.f36672d = j;
        this.f36673e = j10;
        str3.getClass();
        this.f36675g = str3;
        this.f36677i = new HashMap<>();
        this.j = new HashMap<>();
    }

    public static b a(String str) {
        return new b(null, str.replaceAll("\r\n", "\n").replaceAll(" *\n *", "\n").replaceAll("\n", " ").replaceAll("[ \t\\x0B\f\r]+", " "), -1L, -1L, null, null, "");
    }

    public static SpannableStringBuilder c(String str, TreeMap treeMap) {
        if (!treeMap.containsKey(str)) {
            treeMap.put(str, new SpannableStringBuilder());
        }
        return (SpannableStringBuilder) treeMap.get(str);
    }

    public final void b(TreeSet<Long> treeSet, boolean z10) {
        boolean zEquals = "p".equals(this.f36669a);
        if (z10 || zEquals) {
            long j = this.f36672d;
            if (j != -1) {
                treeSet.add(Long.valueOf(j));
            }
            long j10 = this.f36673e;
            if (j10 != -1) {
                treeSet.add(Long.valueOf(j10));
            }
        }
        if (this.f36678k == null) {
            return;
        }
        for (int i10 = 0; i10 < this.f36678k.size(); i10++) {
            ((b) this.f36678k.get(i10)).b(treeSet, z10 || zEquals);
        }
    }

    public final void d(Map map, TreeMap treeMap) {
        int i10;
        int i11;
        for (Map.Entry<String, Integer> entry : this.j.entrySet()) {
            String key = entry.getKey();
            HashMap<String, Integer> map2 = this.f36677i;
            int iIntValue = map2.containsKey(key) ? map2.get(key).intValue() : 0;
            SpannableStringBuilder spannableStringBuilder = (SpannableStringBuilder) treeMap.get(key);
            int iIntValue2 = entry.getValue().intValue();
            if (iIntValue != iIntValue2) {
                e eVar = this.f36674f;
                String[] strArr = this.f36676h;
                if (eVar == null && strArr == null) {
                    eVar = null;
                } else if (eVar == null && strArr.length == 1) {
                    eVar = (e) map.get(strArr[0]);
                } else if (eVar == null && strArr.length > 1) {
                    eVar = new e();
                    for (String str : strArr) {
                        eVar.a((e) map.get(str));
                    }
                } else if (eVar != null && strArr != null && strArr.length == 1) {
                    eVar.a((e) map.get(strArr[0]));
                } else if (eVar != null && strArr != null && strArr.length > 1) {
                    for (String str2 : strArr) {
                        eVar.a((e) map.get(str2));
                    }
                }
                if (eVar != null) {
                    int i12 = eVar.f36699h;
                    if (i12 == -1 && eVar.f36700i == -1) {
                        i10 = -1;
                    } else {
                        if (i12 == -1) {
                            i12 = 0;
                        }
                        int i13 = eVar.f36700i;
                        if (i13 == -1) {
                            i13 = 0;
                        }
                        i10 = i12 | i13;
                    }
                    if (i10 != -1) {
                        int i14 = eVar.f36699h;
                        if (i14 == -1 && eVar.f36700i == -1) {
                            i11 = -1;
                        } else {
                            if (i14 == -1) {
                                i14 = 0;
                            }
                            int i15 = eVar.f36700i;
                            if (i15 == -1) {
                                i15 = 0;
                            }
                            i11 = i14 | i15;
                        }
                        spannableStringBuilder.setSpan(new StyleSpan(i11), iIntValue, iIntValue2, 33);
                    }
                    if (eVar.f36697f == 1) {
                        spannableStringBuilder.setSpan(new StrikethroughSpan(), iIntValue, iIntValue2, 33);
                    }
                    if (eVar.f36698g == 1) {
                        spannableStringBuilder.setSpan(new UnderlineSpan(), iIntValue, iIntValue2, 33);
                    }
                    if (eVar.f36694c) {
                        if (!eVar.f36694c) {
                            throw new IllegalStateException("Font color has not been defined.");
                        }
                        spannableStringBuilder.setSpan(new ForegroundColorSpan(eVar.f36693b), iIntValue, iIntValue2, 33);
                    }
                    if (eVar.f36696e) {
                        if (!eVar.f36696e) {
                            throw new IllegalStateException("Background color has not been defined.");
                        }
                        spannableStringBuilder.setSpan(new BackgroundColorSpan(eVar.f36695d), iIntValue, iIntValue2, 33);
                    }
                    if (eVar.f36692a != null) {
                        spannableStringBuilder.setSpan(new TypefaceSpan(eVar.f36692a), iIntValue, iIntValue2, 33);
                    }
                    if (eVar.f36703m != null) {
                        spannableStringBuilder.setSpan(new AlignmentSpan.Standard(eVar.f36703m), iIntValue, iIntValue2, 33);
                    }
                    int i16 = eVar.j;
                    if (i16 != -1) {
                        if (i16 == 1) {
                            spannableStringBuilder.setSpan(new AbsoluteSizeSpan((int) eVar.f36701k, true), iIntValue, iIntValue2, 33);
                        } else if (i16 == 2) {
                            spannableStringBuilder.setSpan(new RelativeSizeSpan(eVar.f36701k), iIntValue, iIntValue2, 33);
                        } else if (i16 == 3) {
                            spannableStringBuilder.setSpan(new RelativeSizeSpan(eVar.f36701k / 100.0f), iIntValue, iIntValue2, 33);
                        }
                    }
                }
            }
            int i17 = 0;
            while (true) {
                ArrayList arrayList = this.f36678k;
                if (i17 < (arrayList == null ? 0 : arrayList.size())) {
                    ArrayList arrayList2 = this.f36678k;
                    if (arrayList2 == null) {
                        throw new IndexOutOfBoundsException();
                    }
                    ((b) arrayList2.get(i17)).d(map, treeMap);
                    i17++;
                }
            }
        }
    }

    public final void e(long j, boolean z10, String str, TreeMap treeMap) {
        HashMap<String, Integer> map = this.f36677i;
        map.clear();
        HashMap<String, Integer> map2 = this.j;
        map2.clear();
        String str2 = this.f36675g;
        String str3 = "".equals(str2) ? str : str2;
        if (this.f36671c && z10) {
            c(str3, treeMap).append((CharSequence) this.f36670b);
            return;
        }
        String str4 = this.f36669a;
        if ("br".equals(str4) && z10) {
            c(str3, treeMap).append('\n');
            return;
        }
        if ("metadata".equals(str4)) {
            return;
        }
        long j10 = this.f36673e;
        long j11 = this.f36672d;
        if (!(j11 == -1 && j10 == -1) && ((j11 > j || j10 != -1) && ((j11 != -1 || j >= j10) && (j11 > j || j >= j10)))) {
            return;
        }
        boolean zEquals = "p".equals(str4);
        for (Map.Entry entry : treeMap.entrySet()) {
            map.put((String) entry.getKey(), Integer.valueOf(((SpannableStringBuilder) entry.getValue()).length()));
        }
        int i10 = 0;
        while (true) {
            ArrayList arrayList = this.f36678k;
            if (i10 >= (arrayList == null ? 0 : arrayList.size())) {
                if (zEquals) {
                    SpannableStringBuilder spannableStringBuilderC = c(str3, treeMap);
                    int length = spannableStringBuilderC.length() - 1;
                    while (length >= 0 && spannableStringBuilderC.charAt(length) == ' ') {
                        length--;
                    }
                    if (length >= 0 && spannableStringBuilderC.charAt(length) != '\n') {
                        spannableStringBuilderC.append('\n');
                    }
                }
                for (Map.Entry entry2 : treeMap.entrySet()) {
                    map2.put((String) entry2.getKey(), Integer.valueOf(((SpannableStringBuilder) entry2.getValue()).length()));
                }
                return;
            }
            ArrayList arrayList2 = this.f36678k;
            if (arrayList2 == null) {
                throw new IndexOutOfBoundsException();
            }
            ((b) arrayList2.get(i10)).e(j, z10 || zEquals, str3, treeMap);
            i10++;
        }
    }
}
