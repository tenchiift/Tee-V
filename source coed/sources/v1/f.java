package v1;

import android.annotation.SuppressLint;
import android.database.Cursor;
import android.database.sqlite.SQLiteException;
import android.util.Log;
import androidx.appcompat.widget.q;
import androidx.work.impl.WorkDatabase_Impl;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.locks.ReentrantReadWriteLock;
import vg.o0;

/* JADX INFO: loaded from: classes.dex */
public final class f {
    public static final String[] j = {"UPDATE", "DELETE", "INSERT"};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String[] f34908b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final WorkDatabase_Impl f34909c;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public volatile a2.e f34912f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final b f34913g;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final AtomicBoolean f34910d = new AtomicBoolean(false);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile boolean f34911e = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    @SuppressLint({"RestrictedApi"})
    public final p.b<c, d> f34914h = new p.b<>();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final a f34915i = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashMap<String, Integer> f34907a = new HashMap<>();

    public class a implements Runnable {
        public a() {
        }

        public final HashSet a() {
            HashSet hashSet = new HashSet();
            Cursor cursorG = f.this.f34909c.g(new o0("SELECT * FROM room_table_modification_log WHERE invalidated = 1;"));
            while (cursorG.moveToNext()) {
                try {
                    hashSet.add(Integer.valueOf(cursorG.getInt(0)));
                } catch (Throwable th2) {
                    cursorG.close();
                    throw th2;
                }
            }
            cursorG.close();
            if (!hashSet.isEmpty()) {
                f.this.f34912f.i();
            }
            return hashSet;
        }

        @Override // java.lang.Runnable
        public final void run() {
            ReentrantReadWriteLock.ReadLock lock = f.this.f34909c.f34929h.readLock();
            HashSet hashSetA = null;
            try {
                try {
                    lock.lock();
                    if (!f.this.a()) {
                        lock.unlock();
                        return;
                    }
                    if (!f.this.f34910d.compareAndSet(true, false)) {
                        lock.unlock();
                        return;
                    }
                    if (((a2.a) f.this.f34909c.f34924c.I()).f262a.inTransaction()) {
                        lock.unlock();
                        return;
                    }
                    WorkDatabase_Impl workDatabase_Impl = f.this.f34909c;
                    if (workDatabase_Impl.f34927f) {
                        a2.a aVar = (a2.a) workDatabase_Impl.f34924c.I();
                        aVar.a();
                        try {
                            hashSetA = a();
                            aVar.k();
                            aVar.b();
                        } catch (Throwable th2) {
                            aVar.b();
                            throw th2;
                        }
                    } else {
                        hashSetA = a();
                    }
                    lock.unlock();
                    if (hashSetA == null || hashSetA.isEmpty()) {
                        return;
                    }
                    synchronized (f.this.f34914h) {
                        try {
                            p.b.e eVar = (p.b.e) f.this.f34914h.iterator();
                            if (eVar.hasNext()) {
                                ((d) ((Map.Entry) eVar.next()).getValue()).getClass();
                                throw null;
                            }
                        } catch (Throwable th3) {
                            throw th3;
                        }
                    }
                } catch (Throwable th4) {
                    lock.unlock();
                    throw th4;
                }
            } catch (SQLiteException e10) {
                e = e10;
                Log.e("ROOM", "Cannot run invalidation tracker. Is the db closed?", e);
            } catch (IllegalStateException e11) {
                e = e11;
                Log.e("ROOM", "Cannot run invalidation tracker. Is the db closed?", e);
            }
        }
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long[] f34917a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean[] f34918b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int[] f34919c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f34920d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f34921e;

        public b(int i10) {
            long[] jArr = new long[i10];
            this.f34917a = jArr;
            boolean[] zArr = new boolean[i10];
            this.f34918b = zArr;
            this.f34919c = new int[i10];
            Arrays.fill(jArr, 0L);
            Arrays.fill(zArr, false);
        }

        public final int[] a() {
            synchronized (this) {
                try {
                    if (this.f34920d && !this.f34921e) {
                        int length = this.f34917a.length;
                        int i10 = 0;
                        while (true) {
                            int i11 = 1;
                            if (i10 >= length) {
                                this.f34921e = true;
                                this.f34920d = false;
                                return this.f34919c;
                            }
                            boolean z10 = this.f34917a[i10] > 0;
                            boolean[] zArr = this.f34918b;
                            if (z10 != zArr[i10]) {
                                int[] iArr = this.f34919c;
                                if (!z10) {
                                    i11 = 2;
                                }
                                iArr[i10] = i11;
                            } else {
                                this.f34919c[i10] = 0;
                            }
                            zArr[i10] = z10;
                            i10++;
                        }
                    }
                    return null;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    public static abstract class c {
        public abstract void a(Set<String> set);
    }

    public static class d {
    }

    public f(WorkDatabase_Impl workDatabase_Impl, HashMap map, HashMap map2, String... strArr) {
        this.f34909c = workDatabase_Impl;
        this.f34913g = new b(strArr.length);
        Collections.newSetFromMap(new IdentityHashMap());
        int length = strArr.length;
        this.f34908b = new String[length];
        for (int i10 = 0; i10 < length; i10++) {
            String str = strArr[i10];
            Locale locale = Locale.US;
            String lowerCase = str.toLowerCase(locale);
            this.f34907a.put(lowerCase, Integer.valueOf(i10));
            String str2 = (String) map.get(strArr[i10]);
            if (str2 != null) {
                this.f34908b[i10] = str2.toLowerCase(locale);
            } else {
                this.f34908b[i10] = lowerCase;
            }
        }
        for (Map.Entry entry : map.entrySet()) {
            String str3 = (String) entry.getValue();
            Locale locale2 = Locale.US;
            String lowerCase2 = str3.toLowerCase(locale2);
            if (this.f34907a.containsKey(lowerCase2)) {
                String lowerCase3 = ((String) entry.getKey()).toLowerCase(locale2);
                HashMap<String, Integer> map3 = this.f34907a;
                map3.put(lowerCase3, map3.get(lowerCase2));
            }
        }
    }

    public final boolean a() {
        a2.a aVar = this.f34909c.f34922a;
        if (aVar == null || !aVar.f262a.isOpen()) {
            return false;
        }
        if (!this.f34911e) {
            this.f34909c.f34924c.I();
        }
        if (this.f34911e) {
            return true;
        }
        Log.e("ROOM", "database is not initialized even though it is open");
        return false;
    }

    public final void b(z1.a aVar, int i10) {
        a2.a aVar2 = (a2.a) aVar;
        aVar2.d(q.d(i10, "INSERT OR IGNORE INTO room_table_modification_log VALUES(", ", 0)"));
        String str = this.f34908b[i10];
        StringBuilder sb2 = new StringBuilder();
        for (int i11 = 0; i11 < 3; i11++) {
            String str2 = j[i11];
            sb2.setLength(0);
            sb2.append("CREATE TEMP TRIGGER IF NOT EXISTS ");
            sb2.append("`");
            sb2.append("room_table_modification_trigger_");
            a0.f.d(sb2, str, "_", str2, "`");
            a0.f.d(sb2, " AFTER ", str2, " ON `", str);
            a0.f.d(sb2, "` BEGIN UPDATE ", "room_table_modification_log", " SET ", "invalidated");
            a0.f.d(sb2, " = 1", " WHERE ", "table_id", " = ");
            sb2.append(i10);
            sb2.append(" AND ");
            sb2.append("invalidated");
            sb2.append(" = 0");
            sb2.append("; END");
            aVar2.d(sb2.toString());
        }
    }

    public final void c(z1.a aVar) {
        if (((a2.a) aVar).f262a.inTransaction()) {
            return;
        }
        while (true) {
            try {
                ReentrantReadWriteLock.ReadLock lock = this.f34909c.f34929h.readLock();
                lock.lock();
                try {
                    int[] iArrA = this.f34913g.a();
                    if (iArrA == null) {
                        lock.unlock();
                        return;
                    }
                    int length = iArrA.length;
                    a2.a aVar2 = (a2.a) aVar;
                    aVar2.a();
                    for (int i10 = 0; i10 < length; i10++) {
                        try {
                            int i11 = iArrA[i10];
                            if (i11 == 1) {
                                b(aVar, i10);
                            } else if (i11 == 2) {
                                String str = this.f34908b[i10];
                                StringBuilder sb2 = new StringBuilder();
                                String[] strArr = j;
                                for (int i12 = 0; i12 < 3; i12++) {
                                    String str2 = strArr[i12];
                                    sb2.setLength(0);
                                    sb2.append("DROP TRIGGER IF EXISTS ");
                                    sb2.append("`");
                                    sb2.append("room_table_modification_trigger_");
                                    sb2.append(str);
                                    sb2.append("_");
                                    sb2.append(str2);
                                    sb2.append("`");
                                    ((a2.a) aVar).d(sb2.toString());
                                }
                            }
                        } catch (Throwable th2) {
                            aVar2.b();
                            throw th2;
                        }
                    }
                    aVar2.k();
                    aVar2.b();
                    b bVar = this.f34913g;
                    synchronized (bVar) {
                        bVar.f34921e = false;
                    }
                    lock.unlock();
                } catch (Throwable th3) {
                    lock.unlock();
                    throw th3;
                }
            } catch (SQLiteException | IllegalStateException e10) {
                Log.e("ROOM", "Cannot run invalidation tracker. Is the db closed?", e10);
                return;
            }
        }
    }
}
