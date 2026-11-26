package com.google.android.gms.internal.cast;

import android.content.SharedPreferences;
import java.io.IOException;
import java.util.HashMap;
import java.util.UUID;
import java.util.logging.Logger;
import org.checkerframework.dataflow.qual.Pure;

/* JADX INFO: loaded from: classes.dex */
public final class j0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final s3.j f11032a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f11033b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f11034c;

    public j0(SharedPreferences sharedPreferences, s3.j jVar, long j) {
        this.f11032a = jVar;
        String string = sharedPreferences.getString("client_sender_id", null);
        if (string == null) {
            string = UUID.randomUUID().toString();
            sharedPreferences.edit().putString("client_sender_id", string).apply();
        }
        this.f11033b = string;
        this.f11034c = j == 0 ? 1 : 2;
    }

    @Pure
    public final void a(x2 x2Var, int i10) {
        w2 w2VarK = x2.k(x2Var);
        if (w2VarK.f11006c) {
            w2VarK.f();
            w2VarK.f11006c = false;
        }
        x2.u((x2) w2VarK.f11005b, this.f11033b);
        x2 x2Var2 = (x2) w2VarK.d();
        p3.a aVar = this.f11034c + (-1) != 0 ? new p3.a(Integer.valueOf(i10 - 1), x2Var2, p3.c.f30779a) : new p3.a(Integer.valueOf(i10 - 1), x2Var2, p3.c.f30780b);
        s3.j jVar = this.f11032a;
        s3.k kVar = jVar.f32401c;
        s3.b bVar = new s3.b(jVar.f32399a, aVar, jVar.f32400b);
        w3.d dVar = kVar.f32405c;
        p3.a aVar2 = bVar.f32382c;
        p3.c cVar = aVar2.f30777c;
        s3.c cVar2 = bVar.f32380a;
        cVar2.getClass();
        String str = cVar2.f32385a;
        if (str == null) {
            throw new NullPointerException("Null backendName");
        }
        if (cVar == null) {
            throw new NullPointerException("Null priority");
        }
        s3.c cVar3 = new s3.c(str, cVar2.f32386b, cVar);
        s3.a.C0335a c0335a = new s3.a.C0335a();
        c0335a.f32379f = new HashMap();
        c0335a.f32377d = Long.valueOf(kVar.f32403a.a());
        c0335a.f32378e = Long.valueOf(kVar.f32404b.a());
        String str2 = bVar.f32381b;
        if (str2 == null) {
            throw new NullPointerException("Null transportName");
        }
        c0335a.f32374a = str2;
        x2 x2Var3 = aVar2.f30776b;
        bVar.f32383d.getClass();
        try {
            int iM = x2Var3.m();
            byte[] bArr = new byte[iM];
            Logger logger = x5.f11224d;
            v5 v5Var = new v5(bArr, iM);
            t7 t7VarA = q7.f11139c.a(x2.class);
            y5 y5Var = v5Var.f11226c;
            if (y5Var == null) {
                y5Var = new y5(v5Var);
            }
            t7VarA.c(x2Var3, y5Var);
            if (iM - v5Var.f11212h != 0) {
                throw new IllegalStateException("Did not write as much data as expected.");
            }
            c0335a.f32376c = new s3.e(bVar.f32384e, bArr);
            c0335a.f32375b = aVar2.f30775a;
            dVar.a(cVar3, c0335a.b());
        } catch (IOException e10) {
            String name = x2Var3.getClass().getName();
            throw new RuntimeException(androidx.appcompat.app.q.c(new StringBuilder(name.length() + 72), "Serializing ", name, " to a byte array threw an IOException (should never happen)."), e10);
        }
    }
}
