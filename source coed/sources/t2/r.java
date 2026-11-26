package t2;

import android.os.Build;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.ObjectOutputStream;
import java.util.HashSet;

/* JADX INFO: loaded from: classes.dex */
public final class r extends v1.b {
    @Override // v1.k
    public final String b() {
        return "INSERT OR IGNORE INTO `WorkSpec` (`id`,`state`,`worker_class_name`,`input_merger_class_name`,`input`,`output`,`initial_delay`,`interval_duration`,`flex_duration`,`run_attempt_count`,`backoff_policy`,`backoff_delay_duration`,`period_start_time`,`minimum_retention_duration`,`schedule_requested_at`,`run_in_foreground`,`out_of_quota_policy`,`required_network_type`,`requires_charging`,`requires_device_idle`,`requires_battery_not_low`,`requires_storage_not_low`,`trigger_content_update_delay`,`trigger_max_content_delay`,`content_uri_triggers`) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
    }

    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:72:0x01a3 -> B:101:0x01a6). Please report as a decompilation issue!!! */
    @Override // v1.b
    public final void d(a2.e eVar, Object obj) throws Throwable {
        int i10;
        int i11;
        Throwable th2;
        p pVar = (p) obj;
        String str = pVar.f34066a;
        int i12 = 1;
        if (str == null) {
            eVar.d(1);
        } else {
            eVar.h(1, str);
        }
        eVar.b(2, b0.f(pVar.f34067b));
        String str2 = pVar.f34068c;
        if (str2 == null) {
            eVar.d(3);
        } else {
            eVar.h(3, str2);
        }
        String str3 = pVar.f34069d;
        if (str3 == null) {
            eVar.d(4);
        } else {
            eVar.h(4, str3);
        }
        byte[] bArrD = androidx.work.b.d(pVar.f34070e);
        if (bArrD == null) {
            eVar.d(5);
        } else {
            eVar.a(5, bArrD);
        }
        byte[] bArrD2 = androidx.work.b.d(pVar.f34071f);
        if (bArrD2 == null) {
            eVar.d(6);
        } else {
            eVar.a(6, bArrD2);
        }
        eVar.b(7, pVar.f34072g);
        eVar.b(8, pVar.f34073h);
        eVar.b(9, pVar.f34074i);
        eVar.b(10, pVar.f34075k);
        k2.a aVar = pVar.f34076l;
        int iOrdinal = aVar.ordinal();
        if (iOrdinal == 0) {
            i10 = 0;
        } else {
            if (iOrdinal != 1) {
                throw new IllegalArgumentException("Could not convert " + aVar + " to int");
            }
            i10 = 1;
        }
        eVar.b(11, i10);
        eVar.b(12, pVar.f34077m);
        eVar.b(13, pVar.f34078n);
        eVar.b(14, pVar.f34079o);
        eVar.b(15, pVar.f34080p);
        eVar.b(16, pVar.f34081q ? 1L : 0L);
        k2.o oVar = pVar.f34082r;
        int iOrdinal2 = oVar.ordinal();
        if (iOrdinal2 == 0) {
            i11 = 0;
        } else {
            if (iOrdinal2 != 1) {
                throw new IllegalArgumentException("Could not convert " + oVar + " to int");
            }
            i11 = 1;
        }
        eVar.b(17, i11);
        k2.c cVar = pVar.j;
        if (cVar == null) {
            eVar.d(18);
            eVar.d(19);
            eVar.d(20);
            eVar.d(21);
            eVar.d(22);
            eVar.d(23);
            eVar.d(24);
            eVar.d(25);
            return;
        }
        k2.l lVar = cVar.f26150a;
        int iOrdinal3 = lVar.ordinal();
        if (iOrdinal3 == 0) {
            i12 = 0;
        } else if (iOrdinal3 != 1) {
            if (iOrdinal3 == 2) {
                i12 = 2;
            } else if (iOrdinal3 == 3) {
                i12 = 3;
            } else if (iOrdinal3 == 4) {
                i12 = 4;
            } else {
                if (Build.VERSION.SDK_INT < 30 || lVar != k2.l.f26180f) {
                    throw new IllegalArgumentException("Could not convert " + lVar + " to int");
                }
                i12 = 5;
            }
        }
        eVar.b(18, i12);
        eVar.b(19, cVar.f26151b ? 1L : 0L);
        eVar.b(20, cVar.f26152c ? 1L : 0L);
        eVar.b(21, cVar.f26153d ? 1L : 0L);
        eVar.b(22, cVar.f26154e ? 1L : 0L);
        eVar.b(23, cVar.f26155f);
        eVar.b(24, cVar.f26156g);
        k2.d dVar = cVar.f26157h;
        HashSet hashSet = dVar.f26158a;
        HashSet<k2.d.a> hashSet2 = dVar.f26158a;
        byte[] byteArray = null;
        objectOutputStream = null;
        ObjectOutputStream objectOutputStream = null;
        if (hashSet.size() != 0) {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            try {
                try {
                    try {
                        ObjectOutputStream objectOutputStream2 = new ObjectOutputStream(byteArrayOutputStream);
                        try {
                            objectOutputStream2.writeInt(hashSet2.size());
                            for (k2.d.a aVar2 : hashSet2) {
                                objectOutputStream2.writeUTF(aVar2.f26159a.toString());
                                objectOutputStream2.writeBoolean(aVar2.f26160b);
                            }
                            objectOutputStream2.close();
                        } catch (IOException e10) {
                            e = e10;
                            objectOutputStream = objectOutputStream2;
                            e.printStackTrace();
                            if (objectOutputStream != null) {
                                objectOutputStream.close();
                            }
                        } catch (Throwable th3) {
                            th2 = th3;
                            objectOutputStream = objectOutputStream2;
                            if (objectOutputStream != null) {
                                try {
                                    objectOutputStream.close();
                                } catch (IOException e11) {
                                    e11.printStackTrace();
                                }
                            }
                            try {
                                byteArrayOutputStream.close();
                                throw th2;
                            } catch (IOException e12) {
                                e12.printStackTrace();
                                throw th2;
                            }
                        }
                    } catch (IOException e13) {
                        e13.printStackTrace();
                    }
                } catch (IOException e14) {
                    e = e14;
                }
                try {
                    byteArrayOutputStream.close();
                } catch (IOException e15) {
                    e15.printStackTrace();
                }
                byteArray = byteArrayOutputStream.toByteArray();
            } catch (Throwable th4) {
                th2 = th4;
            }
        }
        if (byteArray == null) {
            eVar.d(25);
        } else {
            eVar.a(25, byteArray);
        }
    }
}
