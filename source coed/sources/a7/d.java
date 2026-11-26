package a7;

import java.util.Collections;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f422f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f424h;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public float f430o;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public String f417a = "";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f418b = "";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Set<String> f419c = Collections.EMPTY_SET;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public String f420d = "";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f421e = null;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f423g = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f425i = false;
    public final int j = -1;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f426k = -1;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f427l = -1;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f428m = -1;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f429n = -1;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f431p = -1;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f432q = false;

    public static int a(int i10, String str, int i11, String str2) {
        if (str.isEmpty() || i10 == -1) {
            return i10;
        }
        if (str.equals(str2)) {
            return i10 + i11;
        }
        return -1;
    }
}
