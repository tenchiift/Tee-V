package o7;

import android.text.TextUtils;
import android.util.Log;
import com.google.android.gms.tasks.OnFailureListener;
import i7.x0;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class s {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f29723a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f29724b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public k7.y f29725c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final List<q> f29726d;

    public s(String str) {
        a.b(str);
        this.f29724b = str;
        b bVar = new b("MediaControlChannel");
        this.f29723a = bVar;
        if (!TextUtils.isEmpty(null)) {
            bVar.f29673c = TextUtils.isEmpty(null) ? null : "[null] ";
        }
        this.f29726d = DesugarCollections.synchronizedList(new ArrayList());
    }

    public final void a(q qVar) {
        this.f29726d.add(qVar);
    }

    public final long b() {
        k7.y yVar = this.f29725c;
        if (yVar != null) {
            return yVar.f26409b.getAndIncrement();
        }
        b bVar = this.f29723a;
        Log.e(bVar.f29671a, bVar.d("Attempt to generate requestId without a sink", new Object[0]));
        return 0L;
    }

    public final void c(final long j, String str) throws IllegalStateException {
        final k7.y yVar = this.f29725c;
        if (yVar == null) {
            b bVar = this.f29723a;
            Log.e(bVar.f29671a, bVar.d("Attempt to send text message without a sink", new Object[0]));
            return;
        }
        x0 x0Var = yVar.f26408a;
        if (x0Var == null) {
            throw new IllegalStateException("Device is not connected");
        }
        i7.c0 c0Var = (i7.c0) x0Var;
        String str2 = this.f29724b;
        a.b(str2);
        if (TextUtils.isEmpty(str)) {
            throw new IllegalArgumentException("The message payload cannot be null or empty");
        }
        if (str.length() > 524288) {
            b bVar2 = i7.c0.F;
            Log.w(bVar2.f29671a, bVar2.d("Message send failed. Message exceeds maximum size", new Object[0]));
            throw new IllegalArgumentException("Message exceeds maximum size524288");
        }
        com.google.android.gms.common.api.internal.m.a aVarA = com.google.android.gms.common.api.internal.m.a();
        aVarA.f10763a = new i7.u(c0Var, str2, str);
        aVarA.f10766d = 8405;
        c0Var.c(1, aVarA.a()).addOnFailureListener(new OnFailureListener() { // from class: k7.x
            @Override // com.google.android.gms.tasks.OnFailureListener
            public final void onFailure(Exception exc) {
                int i10 = exc instanceof r7.b ? ((r7.b) exc).f32102a.f10663b : 13;
                Iterator<o7.q> it = yVar.f26410c.f26334c.f29726d.iterator();
                while (it.hasNext()) {
                    it.next().b(j, i10, null);
                }
            }
        });
    }
}
