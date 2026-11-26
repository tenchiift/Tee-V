package i7;

import android.content.ContentValues;
import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import android.os.Parcel;
import android.os.RemoteException;
import android.util.Base64;
import com.google.android.gms.tasks.TaskCompletionSource;
import com.huawei.hms.ads.jsb.constant.Constant;
import j$.util.DesugarCollections;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class u implements com.google.android.gms.common.api.internal.l, u3.b, y3.g.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f24470a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f24471b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f24472c;

    public /* synthetic */ u(Object obj, Object obj2, Object obj3) {
        this.f24470a = obj;
        this.f24471b = obj2;
        this.f24472c = obj3;
    }

    @Override // com.google.android.gms.common.api.internal.l
    public void accept(Object obj, Object obj2) {
        c0 c0Var = (c0) this.f24470a;
        String str = (String) this.f24471b;
        String str2 = (String) this.f24472c;
        o7.h0 h0Var = (o7.h0) obj;
        TaskCompletionSource taskCompletionSource = (TaskCompletionSource) obj2;
        HashMap map = c0Var.A;
        long jIncrementAndGet = c0Var.f24434p.incrementAndGet();
        c0Var.g();
        try {
            map.put(Long.valueOf(jIncrementAndGet), taskCompletionSource);
            o7.e eVar = (o7.e) h0Var.v();
            Parcel parcelU0 = eVar.U0();
            parcelU0.writeString(str);
            parcelU0.writeString(str2);
            parcelU0.writeLong(jIncrementAndGet);
            eVar.u1(parcelU0, 9);
        } catch (RemoteException e10) {
            map.remove(Long.valueOf(jIncrementAndGet));
            taskCompletionSource.setException(e10);
        }
    }

    @Override // y3.g.a
    public Object apply(Object obj) {
        long jInsert;
        y3.g gVar = (y3.g) this.f24470a;
        s3.c cVar = (s3.c) this.f24471b;
        s3.f fVar = (s3.f) this.f24472c;
        SQLiteDatabase sQLiteDatabase = (SQLiteDatabase) obj;
        p3.b bVar = y3.g.f37062e;
        long jSimpleQueryForLong = gVar.b().compileStatement("PRAGMA page_size").simpleQueryForLong() * gVar.b().compileStatement("PRAGMA page_count").simpleQueryForLong();
        y3.a aVar = gVar.f37066d;
        if (jSimpleQueryForLong >= aVar.e()) {
            return -1L;
        }
        Long lD = y3.g.d(sQLiteDatabase, cVar);
        if (lD != null) {
            jInsert = lD.longValue();
        } else {
            ContentValues contentValues = new ContentValues();
            contentValues.put("backend_name", cVar.f32385a);
            contentValues.put("priority", Integer.valueOf(b4.a.a(cVar.f32387c)));
            contentValues.put("next_request_ms", (Integer) 0);
            byte[] bArr = cVar.f32386b;
            if (bArr != null) {
                contentValues.put("extras", Base64.encodeToString(bArr, 0));
            }
            jInsert = sQLiteDatabase.insert("transport_contexts", null, contentValues);
        }
        int iD = aVar.d();
        byte[] bArr2 = fVar.d().f32395b;
        boolean z10 = bArr2.length <= iD;
        ContentValues contentValues2 = new ContentValues();
        contentValues2.put("context_id", Long.valueOf(jInsert));
        contentValues2.put("transport_name", fVar.g());
        contentValues2.put("timestamp_ms", Long.valueOf(fVar.e()));
        contentValues2.put("uptime_ms", Long.valueOf(fVar.h()));
        contentValues2.put("payload_encoding", fVar.d().f32394a.f30778a);
        contentValues2.put(Constant.CALLBACK_KEY_CODE, fVar.c());
        contentValues2.put("num_attempts", (Integer) 0);
        contentValues2.put("inline", Boolean.valueOf(z10));
        contentValues2.put(com.huawei.openalliance.ad.ppskit.constant.k.j, z10 ? bArr2 : new byte[0]);
        long jInsert2 = sQLiteDatabase.insert("events", null, contentValues2);
        if (!z10) {
            int iCeil = (int) Math.ceil(((double) bArr2.length) / ((double) iD));
            for (int i10 = 1; i10 <= iCeil; i10++) {
                byte[] bArrCopyOfRange = Arrays.copyOfRange(bArr2, (i10 - 1) * iD, Math.min(i10 * iD, bArr2.length));
                ContentValues contentValues3 = new ContentValues();
                contentValues3.put("event_id", Long.valueOf(jInsert2));
                contentValues3.put("sequence_num", Integer.valueOf(i10));
                contentValues3.put("bytes", bArrCopyOfRange);
                sQLiteDatabase.insert("event_payloads", null, contentValues3);
            }
        }
        for (Map.Entry entry : DesugarCollections.unmodifiableMap(fVar.b()).entrySet()) {
            ContentValues contentValues4 = new ContentValues();
            contentValues4.put("event_id", Long.valueOf(jInsert2));
            contentValues4.put("name", (String) entry.getKey());
            contentValues4.put("value", (String) entry.getValue());
            sQLiteDatabase.insert("event_metadata", null, contentValues4);
        }
        return Long.valueOf(jInsert2);
    }

    @Override // bc.a
    public Object get() {
        return new x3.d((Context) ((bc.a) this.f24470a).get(), (y3.c) ((bc.a) this.f24471b).get(), (x3.f) ((d7.j) this.f24472c).get());
    }
}
