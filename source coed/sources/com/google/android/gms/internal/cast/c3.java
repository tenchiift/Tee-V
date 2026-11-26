package com.google.android.gms.internal.cast;

import android.content.SharedPreferences;
import android.os.Looper;
import android.text.TextUtils;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class c3 {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final o7.b f10960i = new o7.b("FeatureUsageAnalytics");
    public static final String j = "20.1.0";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static c3 f10961k;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j0 f10962a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final SharedPreferences f10963b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f10964c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final d2 f10965d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final i0 f10966e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final HashSet f10967f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final HashSet f10968g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f10969h;

    /* JADX WARN: Type inference failed for: r1v1, types: [com.google.android.gms.internal.cast.d2] */
    public c3(SharedPreferences sharedPreferences, j0 j0Var, String str) {
        this.f10963b = sharedPreferences;
        this.f10962a = j0Var;
        this.f10964c = str;
        HashSet hashSet = new HashSet();
        this.f10967f = hashSet;
        HashSet hashSet2 = new HashSet();
        this.f10968g = hashSet2;
        this.f10966e = new i0(Looper.getMainLooper());
        this.f10965d = new Runnable() { // from class: com.google.android.gms.internal.cast.d2
            @Override // java.lang.Runnable
            public final void run() {
                c3 c3Var = this.f10975a;
                HashSet hashSet3 = c3Var.f10967f;
                SharedPreferences sharedPreferences2 = c3Var.f10963b;
                HashSet hashSet4 = c3Var.f10968g;
                if (hashSet3.isEmpty()) {
                    return;
                }
                long j10 = true != hashSet4.equals(hashSet3) ? 86400000L : 172800000L;
                long jCurrentTimeMillis = System.currentTimeMillis();
                long j11 = c3Var.f10969h;
                if (j11 == 0 || jCurrentTimeMillis - j11 >= j10) {
                    c3.f10960i.a("Upload the feature usage report.", new Object[0]);
                    m2 m2VarI = n2.i();
                    String str2 = c3.j;
                    if (m2VarI.f11006c) {
                        m2VarI.f();
                        m2VarI.f11006c = false;
                    }
                    n2.l((n2) m2VarI.f11005b, str2);
                    String str3 = c3Var.f10964c;
                    if (m2VarI.f11006c) {
                        m2VarI.f();
                        m2VarI.f11006c = false;
                    }
                    n2.k((n2) m2VarI.f11005b, str3);
                    n2 n2Var = (n2) m2VarI.d();
                    ArrayList arrayList = new ArrayList();
                    arrayList.addAll(hashSet3);
                    g2 g2VarI = h2.i();
                    if (g2VarI.f11006c) {
                        g2VarI.f();
                        g2VarI.f11006c = false;
                    }
                    h2.l((h2) g2VarI.f11005b, arrayList);
                    if (g2VarI.f11006c) {
                        g2VarI.f();
                        g2VarI.f11006c = false;
                    }
                    h2.k((h2) g2VarI.f11005b, n2Var);
                    h2 h2Var = (h2) g2VarI.d();
                    w2 w2VarJ = x2.j();
                    if (w2VarJ.f11006c) {
                        w2VarJ.f();
                        w2VarJ.f11006c = false;
                    }
                    x2.r((x2) w2VarJ.f11005b, h2Var);
                    c3Var.f10962a.a((x2) w2VarJ.d(), 243);
                    SharedPreferences.Editor editorEdit = sharedPreferences2.edit();
                    if (!hashSet4.equals(hashSet3)) {
                        hashSet4.clear();
                        hashSet4.addAll(hashSet3);
                        Iterator it = hashSet4.iterator();
                        while (it.hasNext()) {
                            String string = Integer.toString(((c2) it.next()).f10959a);
                            String strE = androidx.appcompat.widget.y.e("feature_usage_timestamp_reported_feature_", string);
                            if (!sharedPreferences2.contains(strE)) {
                                strE = androidx.appcompat.widget.y.e("feature_usage_timestamp_detected_feature_", string);
                            }
                            String strE2 = androidx.appcompat.widget.y.e("feature_usage_timestamp_reported_feature_", string);
                            if (!TextUtils.equals(strE, strE2)) {
                                long j12 = sharedPreferences2.getLong(strE, 0L);
                                editorEdit.remove(strE);
                                if (j12 != 0) {
                                    editorEdit.putLong(strE2, j12);
                                }
                            }
                        }
                    }
                    c3Var.f10969h = jCurrentTimeMillis;
                    editorEdit.putLong("feature_usage_last_report_time", jCurrentTimeMillis).apply();
                }
            }
        };
        String string = sharedPreferences.getString("feature_usage_sdk_version", null);
        String string2 = sharedPreferences.getString("feature_usage_package_name", null);
        hashSet.clear();
        hashSet2.clear();
        this.f10969h = 0L;
        String str2 = j;
        if (!str2.equals(string) || !str.equals(string2)) {
            HashSet hashSet3 = new HashSet();
            for (String str3 : sharedPreferences.getAll().keySet()) {
                if (str3.startsWith("feature_usage_timestamp_")) {
                    hashSet3.add(str3);
                }
            }
            hashSet3.add("feature_usage_last_report_time");
            b(hashSet3);
            this.f10963b.edit().putString("feature_usage_sdk_version", str2).putString("feature_usage_package_name", this.f10964c).apply();
            return;
        }
        this.f10969h = sharedPreferences.getLong("feature_usage_last_report_time", 0L);
        long jCurrentTimeMillis = System.currentTimeMillis();
        HashSet hashSet4 = new HashSet();
        for (String str4 : sharedPreferences.getAll().keySet()) {
            if (str4.startsWith("feature_usage_timestamp_")) {
                long j10 = this.f10963b.getLong(str4, 0L);
                if (j10 == 0 || jCurrentTimeMillis - j10 <= 1209600000) {
                    boolean zStartsWith = str4.startsWith("feature_usage_timestamp_reported_feature_");
                    c2 c2VarA = c2.DEVELOPER_FEATURE_FLAG_UNKNOWN;
                    if (zStartsWith) {
                        try {
                            c2VarA = c2.a(Integer.parseInt(str4.substring(41)));
                        } catch (NumberFormatException unused) {
                        }
                        this.f10968g.add(c2VarA);
                        this.f10967f.add(c2VarA);
                    } else if (str4.startsWith("feature_usage_timestamp_detected_feature_")) {
                        try {
                            c2VarA = c2.a(Integer.parseInt(str4.substring(41)));
                        } catch (NumberFormatException unused2) {
                        }
                        this.f10967f.add(c2VarA);
                    }
                } else {
                    hashSet4.add(str4);
                }
            }
        }
        b(hashSet4);
        t7.g.f(this.f10966e);
        t7.g.f(this.f10965d);
        this.f10966e.post(this.f10965d);
    }

    public static void a(c2 c2Var) {
        c3 c3Var = f10961k;
        if (c3Var == null) {
            return;
        }
        SharedPreferences sharedPreferences = c3Var.f10963b;
        String string = Integer.toString(c2Var.f10959a);
        SharedPreferences.Editor editorEdit = sharedPreferences.edit();
        String strE = androidx.appcompat.widget.y.e("feature_usage_timestamp_reported_feature_", string);
        if (!sharedPreferences.contains(strE)) {
            strE = androidx.appcompat.widget.y.e("feature_usage_timestamp_detected_feature_", string);
        }
        editorEdit.putLong(strE, System.currentTimeMillis()).apply();
        c3Var.f10967f.add(c2Var);
        c3Var.f10966e.post(c3Var.f10965d);
    }

    public final void b(HashSet hashSet) {
        if (hashSet.isEmpty()) {
            return;
        }
        SharedPreferences.Editor editorEdit = this.f10963b.edit();
        Iterator it = hashSet.iterator();
        while (it.hasNext()) {
            editorEdit.remove((String) it.next());
        }
        editorEdit.apply();
    }
}
