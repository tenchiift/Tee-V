package u2;

import android.database.Cursor;
import android.os.Build;
import android.text.TextUtils;
import androidx.work.impl.WorkDatabase;
import androidx.work.impl.WorkDatabase_Impl;
import androidx.work.impl.background.systemalarm.RescheduleReceiver;
import androidx.work.impl.workers.ConstraintTrackingWorker;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.UUID;
import k7.u0;
import t2.a0;
import t2.z;

/* JADX INFO: loaded from: classes.dex */
public final class d implements Runnable {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String f34565c = k2.k.e("EnqueueRunnable");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final l2.f f34566a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final l2.b f34567b = new l2.b();

    public d(l2.f fVar) {
        this.f34566a = fVar;
    }

    /* JADX WARN: Code duplicated, block: B:95:0x01b3  */
    public static boolean a(l2.f fVar) throws Throwable {
        boolean z10;
        boolean z11;
        boolean z12;
        List<? extends k2.r> list;
        WorkDatabase workDatabase;
        boolean z13;
        boolean z14;
        boolean z15;
        boolean z16;
        List list2;
        l2.f fVar2 = fVar;
        HashSet hashSetS = l2.f.s(fVar2);
        l2.j jVar = fVar2.f27085a;
        List<? extends k2.r> list3 = fVar2.f27087c;
        String[] strArr = (String[]) hashSetS.toArray(new String[0]);
        k2.f fVar3 = fVar2.f27086b;
        long jCurrentTimeMillis = System.currentTimeMillis();
        WorkDatabase workDatabase2 = jVar.f27098c;
        boolean z17 = strArr != null && strArr.length > 0;
        k2.p pVar = k2.p.f26190c;
        k2.p pVar2 = k2.p.f26193f;
        k2.p pVar3 = k2.p.f26191d;
        if (z17) {
            int length = strArr.length;
            int i10 = 0;
            z10 = true;
            z11 = false;
            z12 = false;
            while (true) {
                if (i10 < length) {
                    String str = strArr[i10];
                    t2.p pVarH = ((z) workDatabase2.n()).h(str);
                    if (pVarH == null) {
                        k2.k.c().b(f34565c, a0.a.b("Prerequisite ", str, " doesn't exist; not enqueuing"), new Throwable[0]);
                    } else {
                        k2.p pVar4 = pVarH.f34067b;
                        z10 &= pVar4 == pVar;
                        if (pVar4 == pVar3) {
                            z12 = true;
                        } else if (pVar4 == pVar2) {
                            z11 = true;
                        }
                        i10++;
                    }
                }
                z14 = true;
                z15 = false;
                fVar2.f27090f = z14;
                return z15;
            }
        }
        z10 = true;
        z11 = false;
        z12 = false;
        boolean zIsEmpty = TextUtils.isEmpty(null);
        k2.p pVar5 = k2.p.f26188a;
        if (zIsEmpty || z17) {
            list = list3;
            workDatabase = workDatabase2;
            z13 = false;
        } else {
            ArrayList arrayListI = ((z) workDatabase2.n()).i();
            if (arrayListI.isEmpty()) {
                list = list3;
                workDatabase = workDatabase2;
            } else {
                k2.f fVar4 = k2.f.f26164b;
                list = list3;
                k2.f fVar5 = k2.f.f26165c;
                if (fVar3 == fVar4 || fVar3 == fVar5) {
                    o7.k kVarI = workDatabase2.i();
                    ArrayList arrayList = new ArrayList();
                    int size = arrayListI.size();
                    workDatabase = workDatabase2;
                    int i11 = 0;
                    while (i11 < size) {
                        Object obj = arrayListI.get(i11);
                        int i12 = i11 + 1;
                        int i13 = size;
                        t2.p.a aVar = (t2.p.a) obj;
                        String str2 = aVar.f34083a;
                        ArrayList arrayList2 = arrayListI;
                        WorkDatabase_Impl workDatabase_Impl = (WorkDatabase_Impl) kVarI.f29693a;
                        o7.k kVar = kVarI;
                        v1.i iVarD = v1.i.d(1, "SELECT COUNT(*)>0 FROM dependency WHERE prerequisite_id=?");
                        if (str2 == null) {
                            iVarD.i(1);
                        } else {
                            iVarD.k(1, str2);
                        }
                        workDatabase_Impl.b();
                        Cursor cursorG = workDatabase_Impl.g(iVarD);
                        try {
                            boolean z18 = cursorG.moveToFirst() && cursorG.getInt(0) != 0;
                            cursorG.close();
                            iVarD.l();
                            if (!z18) {
                                k2.p pVar6 = aVar.f34084b;
                                boolean z19 = z10 & (pVar6 == pVar);
                                if (pVar6 == pVar3) {
                                    z12 = true;
                                } else if (pVar6 == pVar2) {
                                    z11 = true;
                                }
                                arrayList.add(aVar.f34083a);
                                z10 = z19;
                            }
                            i11 = i12;
                            size = i13;
                            arrayListI = arrayList2;
                            kVarI = kVar;
                        } catch (Throwable th2) {
                            cursorG.close();
                            iVarD.l();
                            throw th2;
                        }
                    }
                    if (fVar3 == fVar5 && (z11 || z12)) {
                        z zVar = (z) workDatabase.n();
                        ArrayList arrayListI2 = zVar.i();
                        int size2 = arrayListI2.size();
                        int i14 = 0;
                        while (i14 < size2) {
                            Object obj2 = arrayListI2.get(i14);
                            i14++;
                            zVar.a(((t2.p.a) obj2).f34083a);
                        }
                        z16 = false;
                        z11 = false;
                        list2 = Collections.EMPTY_LIST;
                    } else {
                        z16 = z12;
                        list2 = arrayList;
                    }
                    strArr = (String[]) list2.toArray(strArr);
                    z17 = strArr.length > 0;
                    z12 = z16;
                } else {
                    if (fVar3 == k2.f.f26163a) {
                        int size3 = arrayListI.size();
                        int i15 = 0;
                        while (true) {
                            if (i15 < size3) {
                                Object obj3 = arrayListI.get(i15);
                                i15++;
                                k2.p pVar7 = ((t2.p.a) obj3).f34084b;
                                if (pVar7 == pVar5 || pVar7 == k2.p.f26189b) {
                                    z14 = true;
                                    z15 = false;
                                    fVar2.f27090f = z14;
                                    return z15;
                                }
                            }
                        }
                    }
                    new b(jVar).run();
                    t2.q qVarN = workDatabase2.n();
                    int size4 = arrayListI.size();
                    int i16 = 0;
                    while (i16 < size4) {
                        Object obj4 = arrayListI.get(i16);
                        i16++;
                        t2.q qVar = qVarN;
                        ((z) qVar).a(((t2.p.a) obj4).f34083a);
                        qVarN = qVar;
                    }
                    zIsEmpty = zIsEmpty;
                    workDatabase = workDatabase2;
                    z13 = true;
                }
            }
            z13 = false;
        }
        for (k2.r rVar : list) {
            t2.p pVar8 = rVar.f26196b;
            UUID uuid = rVar.f26195a;
            if (!z17 || z10) {
                if (pVar8.c()) {
                    pVar8.f34078n = 0L;
                } else {
                    pVar8.f34078n = jCurrentTimeMillis;
                }
            } else if (z12) {
                pVar8.f34067b = pVar3;
            } else if (z11) {
                pVar8.f34067b = pVar2;
            } else {
                pVar8.f34067b = k2.p.f26192e;
            }
            int i17 = Build.VERSION.SDK_INT;
            if (i17 >= 23 && i17 <= 25) {
                b(pVar8);
            } else if (i17 <= 22) {
                try {
                    Class<?> cls = Class.forName("androidx.work.impl.background.gcm.GcmScheduler");
                    Iterator<l2.d> it = jVar.f27100e.iterator();
                    while (it.hasNext()) {
                        if (cls.isAssignableFrom(it.next().getClass())) {
                            b(pVar8);
                            break;
                        }
                    }
                } catch (ClassNotFoundException unused) {
                }
            }
            if (pVar8.f34067b == pVar5) {
                z13 = true;
            }
            z zVar2 = (z) workDatabase.n();
            WorkDatabase_Impl workDatabase_Impl2 = zVar2.f34085a;
            workDatabase_Impl2.b();
            workDatabase_Impl2.c();
            try {
                zVar2.f34086b.e(pVar8);
                workDatabase_Impl2.h();
                workDatabase_Impl2.f();
                if (z17) {
                    int length2 = strArr.length;
                    int i18 = 0;
                    while (i18 < length2) {
                        int i19 = length2;
                        t2.a aVar2 = new t2.a(uuid.toString(), strArr[i18]);
                        o7.k kVarI2 = workDatabase.i();
                        WorkDatabase_Impl workDatabase_Impl3 = (WorkDatabase_Impl) kVarI2.f29693a;
                        workDatabase_Impl3.b();
                        workDatabase_Impl3.c();
                        try {
                            ((t2.b) kVarI2.f29694b).e(aVar2);
                            workDatabase_Impl3.h();
                            workDatabase_Impl3.f();
                            i18++;
                            length2 = i19;
                        } catch (Throwable th3) {
                            workDatabase_Impl3.f();
                            throw th3;
                        }
                    }
                }
                for (String str3 : rVar.f26197c) {
                    o7.k kVarO = workDatabase.o();
                    a0 a0Var = new a0(str3, uuid.toString());
                    WorkDatabase_Impl workDatabase_Impl4 = (WorkDatabase_Impl) kVarO.f29693a;
                    workDatabase_Impl4.b();
                    workDatabase_Impl4.c();
                    try {
                        ((t2.b) kVarO.f29694b).e(a0Var);
                        workDatabase_Impl4.h();
                        workDatabase_Impl4.f();
                    } catch (Throwable th4) {
                        workDatabase_Impl4.f();
                        throw th4;
                    }
                }
                if (!zIsEmpty) {
                    u0 u0VarL = workDatabase.l();
                    t2.i iVar = new t2.i(uuid.toString());
                    WorkDatabase_Impl workDatabase_Impl5 = (WorkDatabase_Impl) u0VarL.f26391a;
                    workDatabase_Impl5.b();
                    workDatabase_Impl5.c();
                    try {
                        ((t2.j) u0VarL.f26392b).e(iVar);
                        workDatabase_Impl5.h();
                        workDatabase_Impl5.f();
                    } catch (Throwable th5) {
                        workDatabase_Impl5.f();
                        throw th5;
                    }
                }
            } catch (Throwable th6) {
                workDatabase_Impl2.f();
                throw th6;
            }
        }
        z14 = true;
        fVar2 = fVar;
        z15 = z13;
        fVar2.f27090f = z14;
        return z15;
    }

    public static void b(t2.p pVar) throws Throwable {
        k2.c cVar = pVar.j;
        String str = pVar.f34068c;
        if (str.equals(ConstraintTrackingWorker.class.getName())) {
            return;
        }
        if (cVar.f26153d || cVar.f26154e) {
            androidx.work.b.a aVar = new androidx.work.b.a();
            aVar.a(pVar.f34070e.f4274a);
            aVar.f4275a.put("androidx.work.impl.workers.ConstraintTrackingWorker.ARGUMENT_CLASS_NAME", str);
            pVar.f34068c = ConstraintTrackingWorker.class.getName();
            androidx.work.b bVar = new androidx.work.b(aVar.f4275a);
            androidx.work.b.d(bVar);
            pVar.f34070e = bVar;
        }
    }

    @Override // java.lang.Runnable
    public final void run() {
        boolean z10;
        l2.b bVar = this.f34567b;
        l2.f fVar = this.f34566a;
        l2.j jVar = fVar.f27085a;
        try {
            HashSet hashSet = new HashSet();
            hashSet.addAll(fVar.f27088d);
            HashSet hashSetS = l2.f.s(fVar);
            Iterator it = hashSet.iterator();
            while (true) {
                if (!it.hasNext()) {
                    hashSet.removeAll(fVar.f27088d);
                    z10 = false;
                    break;
                } else if (hashSetS.contains((String) it.next())) {
                    z10 = true;
                    break;
                }
            }
            if (z10) {
                throw new IllegalStateException("WorkContinuation has cycles (" + fVar + ")");
            }
            WorkDatabase workDatabase = jVar.f27098c;
            workDatabase.c();
            try {
                boolean zA = a(fVar);
                workDatabase.h();
                workDatabase.f();
                if (zA) {
                    f.a(jVar.f27096a, RescheduleReceiver.class, true);
                    l2.e.a(jVar.f27097b, jVar.f27098c, jVar.f27100e);
                }
                bVar.a(k2.n.f26182a);
            } catch (Throwable th2) {
                workDatabase.f();
                throw th2;
            }
        } catch (Throwable th3) {
            bVar.a(new k2.n.a.C0259a(th3));
        }
    }
}
