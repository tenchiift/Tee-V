package x1;

import android.database.Cursor;
import com.huawei.openalliance.ad.constant.av;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f36599a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Map<String, C0388a> f36600b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Set<b> f36601c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Set<d> f36602d;

    /* JADX INFO: renamed from: x1.a$a, reason: collision with other inner class name */
    public static class C0388a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f36603a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f36604b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f36605c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final boolean f36606d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f36607e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final String f36608f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final int f36609g;

        public C0388a(int i10, int i11, String str, String str2, String str3, boolean z10) {
            this.f36603a = str;
            this.f36604b = str2;
            this.f36606d = z10;
            this.f36607e = i10;
            int i12 = 5;
            if (str2 != null) {
                String upperCase = str2.toUpperCase(Locale.US);
                if (upperCase.contains("INT")) {
                    i12 = 3;
                } else if (upperCase.contains("CHAR") || upperCase.contains("CLOB") || upperCase.contains(com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15248a)) {
                    i12 = 2;
                } else if (!upperCase.contains("BLOB")) {
                    i12 = (upperCase.contains(com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15250c) || upperCase.contains("FLOA") || upperCase.contains("DOUB")) ? 4 : 1;
                }
            }
            this.f36605c = i12;
            this.f36608f = str3;
            this.f36609g = i11;
        }

        public final boolean equals(Object obj) {
            if (this != obj) {
                if (obj == null || C0388a.class != obj.getClass()) {
                    return false;
                }
                C0388a c0388a = (C0388a) obj;
                int i10 = c0388a.f36609g;
                String str = c0388a.f36608f;
                if (this.f36607e != c0388a.f36607e || !this.f36603a.equals(c0388a.f36603a) || this.f36606d != c0388a.f36606d) {
                    return false;
                }
                String str2 = this.f36608f;
                int i11 = this.f36609g;
                if (i11 == 1 && i10 == 2 && str2 != null && !str2.equals(str)) {
                    return false;
                }
                if (i11 == 2 && i10 == 1 && str != null && !str.equals(str2)) {
                    return false;
                }
                if (i11 != 0 && i11 == i10) {
                    if (str2 != null) {
                        if (!str2.equals(str)) {
                            return false;
                        }
                    } else if (str != null) {
                        return false;
                    }
                }
                if (this.f36605c != c0388a.f36605c) {
                    return false;
                }
            }
            return true;
        }

        public final int hashCode() {
            return (((((this.f36603a.hashCode() * 31) + this.f36605c) * 31) + (this.f36606d ? 1231 : 1237)) * 31) + this.f36607e;
        }

        public final String toString() {
            StringBuilder sb2 = new StringBuilder("Column{name='");
            sb2.append(this.f36603a);
            sb2.append("', type='");
            sb2.append(this.f36604b);
            sb2.append("', affinity='");
            sb2.append(this.f36605c);
            sb2.append("', notNull=");
            sb2.append(this.f36606d);
            sb2.append(", primaryKeyPosition=");
            sb2.append(this.f36607e);
            sb2.append(", defaultValue='");
            return a0.a.c(sb2, this.f36608f, "'}");
        }
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f36610a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f36611b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f36612c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final List<String> f36613d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final List<String> f36614e;

        public b(String str, String str2, String str3, List<String> list, List<String> list2) {
            this.f36610a = str;
            this.f36611b = str2;
            this.f36612c = str3;
            this.f36613d = DesugarCollections.unmodifiableList(list);
            this.f36614e = DesugarCollections.unmodifiableList(list2);
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || b.class != obj.getClass()) {
                return false;
            }
            b bVar = (b) obj;
            if (this.f36610a.equals(bVar.f36610a) && this.f36611b.equals(bVar.f36611b) && this.f36612c.equals(bVar.f36612c) && this.f36613d.equals(bVar.f36613d)) {
                return this.f36614e.equals(bVar.f36614e);
            }
            return false;
        }

        public final int hashCode() {
            return this.f36614e.hashCode() + ((this.f36613d.hashCode() + a0.a.a(a0.a.a(this.f36610a.hashCode() * 31, 31, this.f36611b), 31, this.f36612c)) * 31);
        }

        public final String toString() {
            return "ForeignKey{referenceTable='" + this.f36610a + "', onDelete='" + this.f36611b + "', onUpdate='" + this.f36612c + "', columnNames=" + this.f36613d + ", referenceColumnNames=" + this.f36614e + '}';
        }
    }

    public static class c implements Comparable<c> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f36615a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f36616b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f36617c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final String f36618d;

        public c(int i10, String str, int i11, String str2) {
            this.f36615a = i10;
            this.f36616b = i11;
            this.f36617c = str;
            this.f36618d = str2;
        }

        @Override // java.lang.Comparable
        public final int compareTo(c cVar) {
            c cVar2 = cVar;
            int i10 = this.f36615a - cVar2.f36615a;
            return i10 == 0 ? this.f36616b - cVar2.f36616b : i10;
        }
    }

    public static class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f36619a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f36620b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final List<String> f36621c;

        public d(String str, List list, boolean z10) {
            this.f36619a = str;
            this.f36620b = z10;
            this.f36621c = list;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || d.class != obj.getClass()) {
                return false;
            }
            d dVar = (d) obj;
            String str = dVar.f36619a;
            if (this.f36620b != dVar.f36620b || !this.f36621c.equals(dVar.f36621c)) {
                return false;
            }
            String str2 = this.f36619a;
            return str2.startsWith("index_") ? str.startsWith("index_") : str2.equals(str);
        }

        public final int hashCode() {
            String str = this.f36619a;
            return this.f36621c.hashCode() + ((((str.startsWith("index_") ? -1184239155 : str.hashCode()) * 31) + (this.f36620b ? 1 : 0)) * 31);
        }

        public final String toString() {
            return "Index{name='" + this.f36619a + "', unique=" + this.f36620b + ", columns=" + this.f36621c + '}';
        }
    }

    public a(String str, HashMap map, HashSet hashSet, HashSet hashSet2) {
        this.f36599a = str;
        this.f36600b = DesugarCollections.unmodifiableMap(map);
        this.f36601c = DesugarCollections.unmodifiableSet(hashSet);
        this.f36602d = hashSet2 == null ? null : DesugarCollections.unmodifiableSet(hashSet2);
    }

    public static a a(z1.a aVar, String str) {
        ArrayList arrayList;
        a2.a aVar2 = (a2.a) aVar;
        Cursor cursorH = aVar2.h(a0.a.b("PRAGMA table_info(`", str, "`)"));
        HashMap map = new HashMap();
        try {
            if (cursorH.getColumnCount() > 0) {
                int columnIndex = cursorH.getColumnIndex("name");
                int columnIndex2 = cursorH.getColumnIndex("type");
                int columnIndex3 = cursorH.getColumnIndex("notnull");
                int columnIndex4 = cursorH.getColumnIndex("pk");
                int columnIndex5 = cursorH.getColumnIndex("dflt_value");
                while (cursorH.moveToNext()) {
                    String string = cursorH.getString(columnIndex);
                    map.put(string, new C0388a(cursorH.getInt(columnIndex4), 2, string, cursorH.getString(columnIndex2), cursorH.getString(columnIndex5), cursorH.getInt(columnIndex3) != 0));
                }
            }
            cursorH.close();
            HashSet hashSet = new HashSet();
            Cursor cursorH2 = aVar2.h("PRAGMA foreign_key_list(`" + str + "`)");
            try {
                int columnIndex6 = cursorH2.getColumnIndex("id");
                int columnIndex7 = cursorH2.getColumnIndex("seq");
                int columnIndex8 = cursorH2.getColumnIndex("table");
                int columnIndex9 = cursorH2.getColumnIndex("on_delete");
                int columnIndex10 = cursorH2.getColumnIndex("on_update");
                ArrayList arrayListB = b(cursorH2);
                int count = cursorH2.getCount();
                int i10 = 0;
                while (i10 < count) {
                    cursorH2.moveToPosition(i10);
                    if (cursorH2.getInt(columnIndex7) != 0) {
                        arrayList = arrayListB;
                    } else {
                        int i11 = cursorH2.getInt(columnIndex6);
                        ArrayList arrayList2 = new ArrayList();
                        ArrayList arrayList3 = new ArrayList();
                        int size = arrayListB.size();
                        int i12 = 0;
                        while (i12 < size) {
                            Object obj = arrayListB.get(i12);
                            i12++;
                            int i13 = size;
                            c cVar = (c) obj;
                            ArrayList arrayList4 = arrayListB;
                            if (cVar.f36615a == i11) {
                                arrayList2.add(cVar.f36617c);
                                arrayList3.add(cVar.f36618d);
                            }
                            size = i13;
                            arrayListB = arrayList4;
                        }
                        arrayList = arrayListB;
                        hashSet.add(new b(cursorH2.getString(columnIndex8), cursorH2.getString(columnIndex9), cursorH2.getString(columnIndex10), arrayList2, arrayList3));
                    }
                    i10++;
                    columnIndex6 = columnIndex6;
                    columnIndex7 = columnIndex7;
                    count = count;
                    arrayListB = arrayList;
                }
                cursorH2.close();
                Cursor cursorH3 = aVar2.h("PRAGMA index_list(`" + str + "`)");
                try {
                    int columnIndex11 = cursorH3.getColumnIndex("name");
                    int columnIndex12 = cursorH3.getColumnIndex("origin");
                    int columnIndex13 = cursorH3.getColumnIndex("unique");
                    HashSet hashSet2 = null;
                    if (columnIndex11 != -1 && columnIndex12 != -1 && columnIndex13 != -1) {
                        HashSet hashSet3 = new HashSet();
                        while (true) {
                            if (!cursorH3.moveToNext()) {
                                cursorH3.close();
                                hashSet2 = hashSet3;
                                break;
                            }
                            if ("c".equals(cursorH3.getString(columnIndex12))) {
                                d dVarC = c(aVar2, cursorH3.getString(columnIndex11), cursorH3.getInt(columnIndex13) == 1);
                                if (dVarC == null) {
                                    cursorH3.close();
                                    break;
                                }
                                hashSet3.add(dVarC);
                            }
                        }
                    } else {
                        cursorH3.close();
                        break;
                    }
                    return new a(str, map, hashSet, hashSet2);
                } catch (Throwable th2) {
                    cursorH3.close();
                    throw th2;
                }
            } catch (Throwable th3) {
                cursorH2.close();
                throw th3;
            }
        } catch (Throwable th4) {
            cursorH.close();
            throw th4;
        }
    }

    public static ArrayList b(Cursor cursor) {
        int columnIndex = cursor.getColumnIndex("id");
        int columnIndex2 = cursor.getColumnIndex("seq");
        int columnIndex3 = cursor.getColumnIndex("from");
        int columnIndex4 = cursor.getColumnIndex("to");
        int count = cursor.getCount();
        ArrayList arrayList = new ArrayList();
        for (int i10 = 0; i10 < count; i10++) {
            cursor.moveToPosition(i10);
            arrayList.add(new c(cursor.getInt(columnIndex), cursor.getString(columnIndex3), cursor.getInt(columnIndex2), cursor.getString(columnIndex4)));
        }
        Collections.sort(arrayList);
        return arrayList;
    }

    public static d c(z1.a aVar, String str, boolean z10) {
        Cursor cursorH = ((a2.a) aVar).h(a0.a.b("PRAGMA index_xinfo(`", str, "`)"));
        try {
            int columnIndex = cursorH.getColumnIndex("seqno");
            int columnIndex2 = cursorH.getColumnIndex(av.D);
            int columnIndex3 = cursorH.getColumnIndex("name");
            if (columnIndex != -1 && columnIndex2 != -1 && columnIndex3 != -1) {
                TreeMap treeMap = new TreeMap();
                while (cursorH.moveToNext()) {
                    if (cursorH.getInt(columnIndex2) >= 0) {
                        int i10 = cursorH.getInt(columnIndex);
                        treeMap.put(Integer.valueOf(i10), cursorH.getString(columnIndex3));
                    }
                }
                ArrayList arrayList = new ArrayList(treeMap.size());
                arrayList.addAll(treeMap.values());
                return new d(str, arrayList, z10);
            }
            return null;
        } finally {
            cursorH.close();
        }
    }

    public final boolean equals(Object obj) {
        Set<d> set;
        if (this == obj) {
            return true;
        }
        if (obj == null || a.class != obj.getClass()) {
            return false;
        }
        a aVar = (a) obj;
        Set<b> set2 = aVar.f36601c;
        Map<String, C0388a> map = aVar.f36600b;
        String str = aVar.f36599a;
        String str2 = this.f36599a;
        if (str2 == null ? str != null : !str2.equals(str)) {
            return false;
        }
        Map<String, C0388a> map2 = this.f36600b;
        if (map2 == null ? map != null : !map2.equals(map)) {
            return false;
        }
        Set<b> set3 = this.f36601c;
        if (set3 == null ? set2 != null : !set3.equals(set2)) {
            return false;
        }
        Set<d> set4 = this.f36602d;
        if (set4 == null || (set = aVar.f36602d) == null) {
            return true;
        }
        return set4.equals(set);
    }

    public final int hashCode() {
        String str = this.f36599a;
        int iHashCode = (str != null ? str.hashCode() : 0) * 31;
        Map<String, C0388a> map = this.f36600b;
        int iHashCode2 = (iHashCode + (map != null ? map.hashCode() : 0)) * 31;
        Set<b> set = this.f36601c;
        return iHashCode2 + (set != null ? set.hashCode() : 0);
    }

    public final String toString() {
        return "TableInfo{name='" + this.f36599a + "', columns=" + this.f36600b + ", foreignKeys=" + this.f36601c + ", indices=" + this.f36602d + '}';
    }
}
