package androidx.appcompat.widget;

import android.content.res.TypedArray;
import android.database.sqlite.SQLiteDatabase;
import android.os.Parcel;
import android.os.RemoteException;
import android.text.method.KeyListener;
import android.text.method.NumberKeyListener;
import android.util.AttributeSet;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.widget.EditText;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.tasks.TaskCompletionSource;
import com.huawei.hms.ads.jsb.constant.Constant;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.ListIterator;
import java.util.Set;
import java.util.concurrent.locks.ReentrantReadWriteLock;

/* JADX INFO: loaded from: classes.dex */
public final class g implements com.google.android.gms.common.api.internal.l, y3.g.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f2064a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f2065b;

    public g(EditText editText) {
        this.f2064a = editText;
        this.f2065b = new g1.a(editText);
    }

    public /* synthetic */ g(Object obj, Object obj2) {
        this.f2064a = obj;
        this.f2065b = obj2;
    }

    public KeyListener a(KeyListener keyListener) {
        if (keyListener instanceof NumberKeyListener) {
            return keyListener;
        }
        ((g1.a) this.f2065b).f23064a.getClass();
        if (keyListener instanceof g1.e) {
            return keyListener;
        }
        if (keyListener == null) {
            return null;
        }
        return keyListener instanceof NumberKeyListener ? keyListener : new g1.e(keyListener);
    }

    @Override // com.google.android.gms.common.api.internal.l
    public void accept(Object obj, Object obj2) throws RemoteException {
        i7.c0 c0Var = (i7.c0) this.f2064a;
        String str = (String) this.f2065b;
        TaskCompletionSource<Status> taskCompletionSource = (TaskCompletionSource) obj2;
        c0Var.g();
        o7.e eVar = (o7.e) ((o7.h0) obj).v();
        Parcel parcelU0 = eVar.U0();
        parcelU0.writeString(str);
        eVar.u1(parcelU0, 5);
        synchronized (c0Var.f24436r) {
            try {
                if (c0Var.f24433o == null) {
                    c0Var.f24433o = taskCompletionSource;
                } else {
                    Status status = new Status(2001, null);
                    taskCompletionSource.setException(status.f10665d != null ? new r7.g(status) : new r7.b(status));
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // y3.g.a
    public Object apply(Object obj) {
        y3.g gVar = (y3.g) this.f2064a;
        s3.c cVar = (s3.c) this.f2065b;
        SQLiteDatabase sQLiteDatabase = (SQLiteDatabase) obj;
        p3.b bVar = y3.g.f37062e;
        ArrayList arrayList = new ArrayList();
        Long lD = y3.g.d(sQLiteDatabase, cVar);
        if (lD != null) {
            y3.g.k(sQLiteDatabase.query("events", new String[]{com.huawei.openalliance.ad.ppskit.db.bean.a.ID, "transport_name", "timestamp_ms", "uptime_ms", "payload_encoding", com.huawei.openalliance.ad.ppskit.constant.k.j, Constant.CALLBACK_KEY_CODE, "inline"}, "context_id = ?", new String[]{lD.toString()}, null, null, null, String.valueOf(gVar.f37066d.c())), new i7.r(gVar, arrayList, cVar));
        }
        HashMap map = new HashMap();
        StringBuilder sb2 = new StringBuilder("event_id IN (");
        for (int i10 = 0; i10 < arrayList.size(); i10++) {
            sb2.append(((y3.d) arrayList.get(i10)).b());
            if (i10 < arrayList.size() - 1) {
                sb2.append(',');
            }
        }
        sb2.append(')');
        y3.g.k(sQLiteDatabase.query("event_metadata", new String[]{"event_id", "name", "value"}, sb2.toString(), null, null, null, null), new bg.g(map));
        ListIterator listIterator = arrayList.listIterator();
        while (listIterator.hasNext()) {
            y3.d dVar = (y3.d) listIterator.next();
            if (map.containsKey(Long.valueOf(dVar.b()))) {
                s3.a.C0335a c0335aI = dVar.a().i();
                for (y3.g.b bVar2 : (Set) map.get(Long.valueOf(dVar.b()))) {
                    c0335aI.a(bVar2.f37067a, bVar2.f37068b);
                }
                listIterator.set(new y3.b(dVar.b(), dVar.c(), c0335aI.b()));
            }
        }
        return arrayList;
    }

    public void b(AttributeSet attributeSet, int i10) {
        TypedArray typedArrayObtainStyledAttributes = ((EditText) this.f2064a).getContext().obtainStyledAttributes(attributeSet, i.a.f24165i, i10, 0);
        try {
            boolean z10 = typedArrayObtainStyledAttributes.hasValue(14) ? typedArrayObtainStyledAttributes.getBoolean(14, true) : true;
            typedArrayObtainStyledAttributes.recycle();
            d(z10);
        } catch (Throwable th2) {
            typedArrayObtainStyledAttributes.recycle();
            throw th2;
        }
    }

    public g1.c c(InputConnection inputConnection, EditorInfo editorInfo) {
        g1.a aVar = (g1.a) this.f2065b;
        if (inputConnection == null) {
            aVar.getClass();
            inputConnection = null;
        } else {
            g1.a.C0230a c0230a = aVar.f23064a;
            c0230a.getClass();
            if (!(inputConnection instanceof g1.c)) {
                inputConnection = new g1.c(c0230a.f23065a, inputConnection, editorInfo);
            }
        }
        return (g1.c) inputConnection;
    }

    public void d(boolean z10) {
        g1.g gVar = ((g1.a) this.f2065b).f23064a.f23066b;
        if (gVar.f23085c != z10) {
            if (gVar.f23084b != null) {
                androidx.emoji2.text.d dVarA = androidx.emoji2.text.d.a();
                g1.g.a aVar = gVar.f23084b;
                dVarA.getClass();
                cd.f.h(aVar, "initCallback cannot be null");
                ReentrantReadWriteLock reentrantReadWriteLock = dVarA.f2650a;
                reentrantReadWriteLock.writeLock().lock();
                try {
                    dVarA.f2651b.remove(aVar);
                    reentrantReadWriteLock.writeLock().unlock();
                } catch (Throwable th2) {
                    reentrantReadWriteLock.writeLock().unlock();
                    throw th2;
                }
            }
            gVar.f23085c = z10;
            if (z10) {
                g1.g.a(gVar.f23083a, androidx.emoji2.text.d.a().b());
            }
        }
    }
}
