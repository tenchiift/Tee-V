package com.huawei.openalliance.ad.ppskit;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.db.bean.a;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
abstract class ig {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected final Cif f16128a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected final List<a> f16129b = new ArrayList(4);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected final List<a> f16130c = new ArrayList(4);

    public ig(Cif cif) {
        a();
        this.f16128a = cif;
    }

    private String a(String[] strArr, String[] strArr2) {
        StringBuilder sb2 = new StringBuilder();
        List arrayList = new ArrayList(4);
        if (strArr2 != null) {
            arrayList = Arrays.asList(strArr2);
        }
        if (strArr == null || strArr.length <= 0 || strArr2 == null) {
            return null;
        }
        for (int i10 = 0; i10 < strArr.length; i10++) {
            String str = strArr[i10];
            if (!arrayList.contains(str)) {
                str = "\"\"";
            }
            sb2.append(str);
            if (i10 != strArr.length - 1) {
                sb2.append(",");
            }
        }
        return sb2.toString();
    }

    private void b(String str) throws jb {
        StringBuilder sbB = androidx.appcompat.app.r.b(" INSERT INTO ", str, " SELECT ");
        try {
            try {
                String strA = a(this.f16128a.d(str), this.f16128a.d("_temp_" + str));
                if (strA == null) {
                    throw new jb("insert data sql is null");
                }
                sbB.append(strA);
                sbB.append(" FROM _temp_");
                sbB.append(str);
                try {
                    this.f16128a.c(sbB.toString());
                } catch (jb unused) {
                    throw new jb(a0.a.c(new StringBuilder(), b(), " insertData mDbHelper.executeSQL error"));
                }
            } catch (jb unused2) {
                Locale locale = Locale.ENGLISH;
                throw new jb(a0.a.b("get temp table ", str.trim(), " column names failed"));
            }
        } catch (jb unused3) {
            Locale locale2 = Locale.ENGLISH;
            throw new jb(a0.a.b("get table ", str.trim(), " column names failed"));
        }
    }

    public abstract void a();

    public boolean a(String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        Iterator<a> it = this.f16130c.iterator();
        while (it.hasNext()) {
            if (str.equals(it.next().bp())) {
                return true;
            }
        }
        Iterator<a> it2 = this.f16129b.iterator();
        while (it2.hasNext()) {
            if (str.equals(it2.next().bp())) {
                return true;
            }
        }
        return false;
    }

    public abstract String b();

    public void d() {
        Iterator<a> it = this.f16129b.iterator();
        while (it.hasNext()) {
            String strBp = it.next().bp();
            try {
                if (this.f16128a.e(strBp)) {
                    this.f16128a.b(strBp);
                }
            } catch (jb unused) {
                lw.c(b(), "delete table fail");
            }
        }
        for (a aVar : this.f16130c) {
            try {
                this.f16128a.c(aVar.bo());
            } catch (jb unused2) {
                lw.c(b(), "create table %s failed", aVar.bp());
            }
        }
    }

    public void e() {
        for (a aVar : this.f16130c) {
            String strBp = aVar.bp();
            if (this.f16128a.e(strBp)) {
                this.f16128a.f(strBp);
                lw.b(b(), "tableName exist moidfy table successfully.");
                try {
                    this.f16128a.c(aVar.bo());
                    b(strBp);
                    lw.b(b(), "insert data to table successfully.");
                    this.f16128a.a(strBp);
                    lw.b(b(), "drop table temp table successfully.");
                } catch (jb unused) {
                    Locale locale = Locale.ENGLISH;
                    throw new jb(a0.a.b("table exist, init table tableName: ", strBp.trim(), " failed"));
                }
            } else {
                try {
                    this.f16128a.c(aVar.bo());
                } catch (jb unused2) {
                    Locale locale2 = Locale.ENGLISH;
                    throw new jb(a0.a.b("table is not exist, init table tableName: ", strBp.trim(), " failed"));
                }
            }
        }
    }
}
