package rg;

import a5.j;
import a5.l;
import android.content.Context;
import android.net.Uri;
import android.os.Handler;
import c4.h0;
import c4.r;
import c4.y;
import u4.i;

/* JADX INFO: loaded from: classes4.dex */
public final class d implements a.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f32166a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f32167b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Uri f32168c;

    public d(Context context, Uri uri, String str) {
        this.f32166a = context;
        this.f32167b = str;
        this.f32168c = uri;
    }

    @Override // rg.a.b
    public final void a(a aVar) {
        a5.h hVar = new a5.h();
        Handler handler = aVar.f32144e;
        j jVar = new j(handler, null);
        Context context = this.f32166a;
        i4.g gVar = new i4.g(this.f32168c, new l(context, jVar, this.f32167b), hVar, handler, aVar, new i4.e[0]);
        y yVar = new y(this.f32166a, gVar, false, handler, aVar);
        r rVar = new r(gVar, handler, aVar, d4.a.a(context));
        i iVar = new i(gVar, aVar, handler.getLooper(), new u4.f[0]);
        h0[] h0VarArr = new h0[4];
        h0VarArr[0] = yVar;
        h0VarArr[1] = rVar;
        h0VarArr[2] = iVar;
        aVar.v(h0VarArr, jVar);
    }

    @Override // rg.a.b
    public final void cancel() {
    }
}
