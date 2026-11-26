package c4;

import android.app.Activity;
import android.database.Cursor;
import android.os.Handler;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class a0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Object f4745a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object f4746b;

    public /* synthetic */ a0(Object obj, Object obj2) {
        this.f4745a = obj;
        this.f4746b = obj2;
    }

    public Long a(String str) {
        v1.g gVar = (v1.g) this.f4745a;
        v1.i iVarD = v1.i.d(1, "SELECT long_value FROM Preference where `key`=?");
        iVarD.k(1, str);
        gVar.b();
        Cursor cursorG = gVar.g(iVarD);
        try {
            Long lValueOf = null;
            if (cursorG.moveToFirst() && !cursorG.isNull(0)) {
                lValueOf = Long.valueOf(cursorG.getLong(0));
            }
            return lValueOf;
        } finally {
            cursorG.close();
            iVarD.l();
        }
    }

    public void b(t2.c cVar) {
        v1.g gVar = (v1.g) this.f4745a;
        gVar.b();
        gVar.c();
        try {
            ((t2.d) this.f4746b).e(cVar);
            gVar.h();
        } finally {
            gVar.f();
        }
    }

    public boolean c() {
        Activity activity = (Activity) ((WeakReference) this.f4745a).get();
        return (activity == null || activity.isFinishing()) ? false : true;
    }

    public void d() {
        if (c()) {
            cc.n nVar = ag.g0.f588c;
            Integer num = -1;
            long jLongValue = num.longValue();
            wf.e eVar = new wf.e(this);
            if (jLongValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(eVar);
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(eVar, jLongValue);
            }
        }
    }
}
