package v1;

import android.database.Cursor;
import androidx.mediarouter.media.x;
import androidx.work.impl.WorkDatabase_Impl;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.TreeMap;

/* JADX INFO: loaded from: classes.dex */
public final class h extends z1.b.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public v1.a f34945a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final WorkDatabase_Impl.a f34946b;

    public static abstract class a {
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final boolean f34947a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f34948b;

        public b(boolean z10, String str) {
            this.f34947a = z10;
            this.f34948b = str;
        }
    }

    public h(v1.a aVar, WorkDatabase_Impl.a aVar2) {
        this.f34945a = aVar;
        this.f34946b = aVar2;
    }

    /* JADX WARN: Code duplicated, block: B:102:0x0054 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:15:0x0024  */
    /* JADX WARN: Code duplicated, block: B:18:0x0033 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:19:0x0035  */
    /* JADX WARN: Code duplicated, block: B:20:0x003a  */
    /* JADX WARN: Code duplicated, block: B:24:0x0048  */
    /* JADX WARN: Code duplicated, block: B:91:0x006a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:94:0x006a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:97:? A[LOOP:3: B:11:0x001d->B:97:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:98:0x0067 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:99:0x0059 A[SYNTHETIC] */
    @Override // z1.b.a
    public final void b(a2.a aVar, int i10, int i11) {
        List list;
        TreeMap<Integer, w1.a> treeMap;
        Set<Integer> setKeySet;
        Iterator<Integer> it;
        boolean z10;
        int iIntValue;
        v1.a aVar2 = this.f34945a;
        int i12 = 0;
        WorkDatabase_Impl.a aVar3 = this.f34946b;
        if (aVar2 != null) {
            g.d dVar = aVar2.f34900d;
            dVar.getClass();
            if (i10 == i11) {
                list = Collections.EMPTY_LIST;
            } else {
                boolean z11 = i11 > i10;
                ArrayList arrayList = new ArrayList();
                int i13 = i10;
                while (true) {
                    if (z11) {
                        if (i13 < i11) {
                            treeMap = dVar.f34944a.get(Integer.valueOf(i13));
                            if (treeMap != null) {
                                if (z11) {
                                    setKeySet = treeMap.descendingKeySet();
                                } else {
                                    setKeySet = treeMap.keySet();
                                }
                                it = setKeySet.iterator();
                                while (true) {
                                    if (it.hasNext()) {
                                        z10 = false;
                                        break;
                                    }
                                    Integer next = it.next();
                                    iIntValue = next.intValue();
                                    if (!z11) {
                                        if (iIntValue >= i11 && iIntValue < i13) {
                                            arrayList.add(treeMap.get(next));
                                            i13 = iIntValue;
                                            z10 = true;
                                            break;
                                            break;
                                        }
                                    } else if (iIntValue <= i11 && iIntValue > i13) {
                                        arrayList.add(treeMap.get(next));
                                        i13 = iIntValue;
                                        z10 = true;
                                        break;
                                    }
                                }
                                if (!z10) {
                                }
                            }
                            list = null;
                        } else {
                            list = arrayList;
                        }
                    } else if (i13 > i11) {
                        treeMap = dVar.f34944a.get(Integer.valueOf(i13));
                        if (treeMap != null) {
                            if (z11) {
                                setKeySet = treeMap.descendingKeySet();
                            } else {
                                setKeySet = treeMap.keySet();
                            }
                            it = setKeySet.iterator();
                            while (true) {
                                if (it.hasNext()) {
                                    z10 = false;
                                    break;
                                    break;
                                }
                                Integer next2 = it.next();
                                iIntValue = next2.intValue();
                                if (!z11) {
                                    if (iIntValue <= i11) {
                                        continue;
                                    }
                                } else if (iIntValue >= i11) {
                                    continue;
                                }
                            }
                            if (!z10) {
                            }
                        }
                        list = null;
                    } else {
                        list = arrayList;
                    }
                }
            }
            if (list != null) {
                ArrayList arrayList2 = new ArrayList();
                Cursor cursorH = aVar.h("SELECT name FROM sqlite_master WHERE type = 'trigger'");
                while (cursorH.moveToNext()) {
                    try {
                        arrayList2.add(cursorH.getString(0));
                    } catch (Throwable th2) {
                        cursorH.close();
                        throw th2;
                    }
                }
                cursorH.close();
                int size = arrayList2.size();
                while (i12 < size) {
                    Object obj = arrayList2.get(i12);
                    i12++;
                    String str = (String) obj;
                    if (str.startsWith("room_fts_content_sync_")) {
                        aVar.d("DROP TRIGGER IF EXISTS ".concat(str));
                    }
                }
                Iterator it2 = list.iterator();
                while (it2.hasNext()) {
                    ((w1.a) it2.next()).a(aVar);
                }
                b bVarB = aVar3.b(aVar);
                if (bVarB.f34947a) {
                    c(aVar);
                    return;
                } else {
                    throw new IllegalStateException("Migration didn't properly handle: " + bVarB.f34948b);
                }
            }
        }
        v1.a aVar4 = this.f34945a;
        if (aVar4 != null) {
            if (!((i10 <= i11 || !aVar4.f34905i) && aVar4.f34904h)) {
                aVar.d("DROP TABLE IF EXISTS `Dependency`");
                aVar.d("DROP TABLE IF EXISTS `WorkSpec`");
                aVar.d("DROP TABLE IF EXISTS `WorkTag`");
                aVar.d("DROP TABLE IF EXISTS `SystemIdInfo`");
                aVar.d("DROP TABLE IF EXISTS `WorkName`");
                aVar.d("DROP TABLE IF EXISTS `WorkProgress`");
                aVar.d("DROP TABLE IF EXISTS `Preference`");
                WorkDatabase_Impl workDatabase_Impl = WorkDatabase_Impl.this;
                int i14 = WorkDatabase_Impl.f4277s;
                List<g.b> list2 = workDatabase_Impl.f34928g;
                if (list2 != null) {
                    int size2 = list2.size();
                    while (i12 < size2) {
                        workDatabase_Impl.f34928g.get(i12).getClass();
                        i12++;
                    }
                }
                aVar3.a(aVar);
                return;
            }
        }
        throw new IllegalStateException(x.c("A migration from ", i10, " to ", i11, " was required but not found. Please provide the necessary Migration path via RoomDatabase.Builder.addMigration(Migration ...) or allow for destructive migrations via one of the RoomDatabase.Builder.fallbackToDestructiveMigration* methods."));
    }

    public final void c(z1.a aVar) {
        a2.a aVar2 = (a2.a) aVar;
        aVar2.d("CREATE TABLE IF NOT EXISTS room_master_table (id INTEGER PRIMARY KEY,identity_hash TEXT)");
        aVar2.d("INSERT OR REPLACE INTO room_master_table (id,identity_hash) VALUES(42, 'c103703e120ae8cc73c9248622f3cd1e')");
    }
}
