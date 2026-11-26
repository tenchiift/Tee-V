package i7;

import android.database.Cursor;
import android.os.Handler;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.tasks.TaskCompletionSource;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import okhttp3.Call;
import okhttp3.Callback;
import okhttp3.Response;
import okhttp3.ResponseBody;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class r implements com.google.android.gms.common.api.internal.l, z3.b.a, y3.g.a, Callback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f24461a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f24462b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f24463c;

    public /* synthetic */ r(Object obj, Object obj2, Object obj3) {
        this.f24461a = obj;
        this.f24462b = obj2;
        this.f24463c = obj3;
    }

    @Override // com.google.android.gms.common.api.internal.l
    public void accept(Object obj, Object obj2) throws RemoteException {
        c0 c0Var = (c0) this.f24461a;
        String str = (String) this.f24462b;
        a.d dVar = (a.d) this.f24463c;
        o7.h0 h0Var = (o7.h0) obj;
        TaskCompletionSource taskCompletionSource = (TaskCompletionSource) obj2;
        t7.g.h("Not active connection", c0Var.E != 1);
        o7.e eVar = (o7.e) h0Var.v();
        Parcel parcelU0 = eVar.U0();
        parcelU0.writeString(str);
        eVar.u1(parcelU0, 12);
        if (dVar != null) {
            o7.e eVar2 = (o7.e) h0Var.v();
            Parcel parcelU1 = eVar2.U0();
            parcelU1.writeString(str);
            eVar2.u1(parcelU1, 11);
        }
        taskCompletionSource.setResult(null);
    }

    @Override // y3.g.a
    public Object apply(Object obj) {
        y3.g gVar;
        y3.g gVar2 = (y3.g) this.f24461a;
        ArrayList arrayList = (ArrayList) this.f24462b;
        s3.c cVar = (s3.c) this.f24463c;
        Cursor cursor = (Cursor) obj;
        p3.b bVar = y3.g.f37062e;
        while (cursor.moveToNext()) {
            long j = cursor.getLong(0);
            boolean z10 = cursor.getInt(7) != 0;
            s3.a.C0335a c0335a = new s3.a.C0335a();
            c0335a.f32379f = new HashMap();
            String string = cursor.getString(1);
            if (string == null) {
                throw new NullPointerException("Null transportName");
            }
            c0335a.f32374a = string;
            c0335a.f32377d = Long.valueOf(cursor.getLong(2));
            c0335a.f32378e = Long.valueOf(cursor.getLong(3));
            if (z10) {
                String string2 = cursor.getString(4);
                c0335a.f32376c = new s3.e(string2 == null ? y3.g.f37062e : new p3.b(string2), cursor.getBlob(5));
                gVar = gVar2;
            } else {
                String string3 = cursor.getString(4);
                p3.b bVar2 = string3 == null ? y3.g.f37062e : new p3.b(string3);
                Cursor cursorQuery = gVar2.b().query("event_payloads", new String[]{"bytes"}, "event_id = ?", new String[]{String.valueOf(j)}, null, null, "sequence_num");
                try {
                    Cursor cursor2 = cursorQuery;
                    p3.b bVar3 = y3.g.f37062e;
                    ArrayList arrayList2 = new ArrayList();
                    int length = 0;
                    while (cursor2.moveToNext()) {
                        byte[] blob = cursor2.getBlob(0);
                        arrayList2.add(blob);
                        length += blob.length;
                    }
                    byte[] bArr = new byte[length];
                    int i10 = 0;
                    int length2 = 0;
                    while (i10 < arrayList2.size()) {
                        byte[] bArr2 = (byte[]) arrayList2.get(i10);
                        y3.g gVar3 = gVar2;
                        System.arraycopy(bArr2, 0, bArr, length2, bArr2.length);
                        length2 += bArr2.length;
                        i10++;
                        gVar2 = gVar3;
                    }
                    gVar = gVar2;
                    cursorQuery.close();
                    c0335a.f32376c = new s3.e(bVar2, bArr);
                } catch (Throwable th2) {
                    cursorQuery.close();
                    throw th2;
                }
            }
            if (!cursor.isNull(6)) {
                c0335a.f32375b = Integer.valueOf(cursor.getInt(6));
            }
            arrayList.add(new y3.b(j, cVar, c0335a.b()));
            gVar2 = gVar;
        }
        return null;
    }

    @Override // z3.b.a
    public Object execute() {
        w3.b bVar = (w3.b) this.f24461a;
        s3.c cVar = (s3.c) this.f24462b;
        bVar.f36091d.E(cVar, (s3.f) this.f24463c);
        bVar.f36088a.a(cVar, 1);
        return null;
    }

    @Override // okhttp3.Callback
    public void onFailure(Call call, IOException iOException) {
        cc.n nVar = ag.g0.f588c;
        pc.p pVar = (pc.p) this.f24461a;
        zf.e eVar = (zf.e) this.f24462b;
        Integer num = -1;
        long jLongValue = num.longValue();
        zf.c cVar = new zf.c(pVar, eVar, iOException);
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(cVar);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(cVar, jLongValue);
        }
    }

    @Override // okhttp3.Callback
    public void onResponse(Call call, Response response) {
        String strE;
        String strString;
        ResponseBody responseBodyBody = response.body();
        if (responseBodyBody == null || (strString = responseBodyBody.string()) == null || (strE = ag.h0.E(strString)) == null) {
            strE = "";
        }
        String str = strE;
        boolean zIsSuccessful = response.isSuccessful();
        int iCode = response.code();
        cc.n nVar = ag.g0.f588c;
        pc.l lVar = (pc.l) this.f24463c;
        pc.p pVar = (pc.p) this.f24461a;
        Integer num = -1;
        long jLongValue = num.longValue();
        zf.d dVar = new zf.d(zIsSuccessful, lVar, str, pVar, iCode);
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(dVar);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(dVar, jLongValue);
        }
    }
}
