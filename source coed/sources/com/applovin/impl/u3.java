package com.applovin.impl;

import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class u3 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final Set f8689c = new HashSet();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final Map f8690d = new HashMap();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final u3 f8691e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final u3 f8692f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final u3 f8693g;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private String f8694a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Set f8695b;

    public enum a {
        SESSION(com.huawei.openalliance.ad.ppskit.constant.k.f15155l),
        INSTALL("install");


        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final String f8699a;

        a(String str) {
            this.f8699a = str;
        }

        public String b() {
            return this.f8699a;
        }
    }

    public interface b {
        Object a(Object obj);
    }

    static {
        a aVar = a.SESSION;
        f8691e = a("ars", aVar, a.INSTALL);
        f8692f = a(aw.hq, aVar);
        f8693g = a("ttdasi_ms", aVar);
    }

    private u3(String str, Set set) {
        this.f8694a = str;
        this.f8695b = set;
    }

    public static u3 a(String str) {
        return (u3) f8690d.get(str);
    }

    private static u3 a(String str, a... aVarArr) {
        Set set = f8689c;
        if (set.contains(str)) {
            throw new IllegalArgumentException(androidx.appcompat.widget.y.e("Key has already been used: ", str));
        }
        u3 u3Var = new u3(str, new HashSet(Arrays.asList(aVarArr)));
        set.add(str);
        f8690d.put(str, u3Var);
        return u3Var;
    }

    public String a() {
        return this.f8694a;
    }

    public boolean a(a aVar) {
        return this.f8695b.contains(aVar);
    }

    public boolean a(Object obj) {
        return obj instanceof u3;
    }

    public Set b() {
        return this.f8695b;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof u3)) {
            return false;
        }
        u3 u3Var = (u3) obj;
        if (!u3Var.a(this)) {
            return false;
        }
        String strA = a();
        String strA2 = u3Var.a();
        if (strA != null ? !strA.equals(strA2) : strA2 != null) {
            return false;
        }
        Set setB = b();
        Set setB2 = u3Var.b();
        return setB != null ? setB.equals(setB2) : setB2 == null;
    }

    public int hashCode() {
        String strA = a();
        int iHashCode = strA == null ? 43 : strA.hashCode();
        Set setB = b();
        return ((iHashCode + 59) * 59) + (setB != null ? setB.hashCode() : 43);
    }

    public String toString() {
        return this.f8694a;
    }
}
