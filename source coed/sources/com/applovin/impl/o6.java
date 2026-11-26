package com.applovin.impl;

import android.text.TextUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.sdk.AppLovinErrorCodes;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public abstract class o6 extends k5 implements r0.e {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final com.applovin.impl.sdk.network.a f7733g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final r0.e f7734h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private f6.b f7735i;
    private z4 j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private z4 f7736k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private String f7737l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    protected r0.b f7738m;

    public class a implements r0.e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ com.applovin.impl.sdk.l f7739a;

        public a(com.applovin.impl.sdk.l lVar) {
            this.f7739a = lVar;
        }

        @Override // com.applovin.impl.r0.e
        public void a(String str, int i10, String str2, Object obj) {
            long millis;
            boolean z10 = false;
            boolean z11 = i10 < 200 || i10 >= 500;
            boolean z12 = i10 == 429;
            boolean z13 = i10 != -1009 || o6.this.f7733g.q();
            boolean z14 = (i10 == -900 || i10 == -1000) ? false : true;
            if (!z13 || !z14 || (!z11 && !z12 && !o6.this.f7733g.p())) {
                o6 o6Var = o6.this;
                o6Var.a(o6Var.f7733g.f(), i10, str2, obj);
                return;
            }
            String strA = o6.this.f7733g.a();
            if (o6.this.f7733g.j() <= 0) {
                if (strA == null || !strA.equals(o6.this.f7733g.f())) {
                    o6 o6Var2 = o6.this;
                    o6Var2.a(o6Var2.j);
                } else {
                    o6 o6Var3 = o6.this;
                    o6Var3.a(o6Var3.f7736k);
                }
                o6 o6Var4 = o6.this;
                o6Var4.a(o6Var4.f7733g.f(), i10, str2, obj);
                return;
            }
            com.applovin.impl.sdk.p pVar = o6.this.f7031c;
            if (com.applovin.impl.sdk.p.a()) {
                o6 o6Var5 = o6.this;
                com.applovin.impl.sdk.p pVar2 = o6Var5.f7031c;
                String str3 = o6Var5.f7030b;
                StringBuilder sbB = androidx.appcompat.widget.p.b(i10, "Unable to send request due to server failure (code ", "). ");
                sbB.append(o6.this.f7733g.j());
                sbB.append(" attempts left, retrying in ");
                sbB.append(TimeUnit.MILLISECONDS.toSeconds(o6.this.f7733g.k()));
                sbB.append(" seconds...");
                pVar2.k(str3, sbB.toString());
            }
            int iJ = o6.this.f7733g.j() - 1;
            o6.this.f7733g.a(iJ);
            if (iJ == 0) {
                o6 o6Var6 = o6.this;
                o6Var6.a(o6Var6.j);
                if (StringUtils.isValidString(strA) && strA.length() >= 4) {
                    com.applovin.impl.sdk.p pVar3 = o6.this.f7031c;
                    if (com.applovin.impl.sdk.p.a()) {
                        o6 o6Var7 = o6.this;
                        o6Var7.f7031c.d(o6Var7.f7030b, "Switching to backup endpoint ".concat(strA));
                    }
                    o6 o6Var8 = o6.this;
                    o6Var8.f7737l = o6Var8.f7733g.f();
                    o6.this.f7733g.b(strA);
                    z10 = true;
                }
            }
            if (((Boolean) this.f7739a.a(z4.f9086l3)).booleanValue() && z10) {
                millis = 0;
            } else {
                millis = o6.this.f7733g.n() ? TimeUnit.SECONDS.toMillis((long) Math.pow(2.0d, o6.this.f7733g.c())) : o6.this.f7733g.k();
            }
            f6 f6VarS0 = this.f7739a.s0();
            o6 o6Var9 = o6.this;
            f6VarS0.a(o6Var9, o6Var9.f7735i, millis);
        }

        @Override // com.applovin.impl.r0.e
        public void a(String str, Object obj, int i10) {
            o6.this.b().x().b(o6.this.f7737l);
            o6.this.f7733g.a(0);
            o6.this.a(str, obj, i10);
        }
    }

    public o6(com.applovin.impl.sdk.network.a aVar, com.applovin.impl.sdk.l lVar) {
        this(aVar, lVar, false);
    }

    public o6(com.applovin.impl.sdk.network.a aVar, com.applovin.impl.sdk.l lVar, boolean z10) {
        super("TaskRepeatRequest", lVar, z10);
        this.f7735i = f6.b.OTHER;
        if (aVar == null) {
            throw new IllegalArgumentException("No request specified");
        }
        a(aVar.f());
        this.f7733g = aVar;
        this.f7738m = new r0.b();
        this.f7734h = new a(lVar);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(z4 z4Var) {
        if (z4Var != null) {
            b().q0().a(z4Var, z4Var.a());
        }
    }

    private void e() {
        if (((Boolean) this.f7029a.a(z4.f9205z3)).booleanValue() && b().x().a(StringUtils.getHostAndPath(this.f7733g.f()))) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.d(this.f7030b, "Swapping primary endpoint with backup endpoint " + this.f7733g.a());
            }
            String strF = this.f7733g.f();
            com.applovin.impl.sdk.network.a aVar = this.f7733g;
            aVar.b(aVar.a());
            this.f7733g.a(strF);
        }
    }

    public void a(f6.b bVar) {
        this.f7735i = bVar;
    }

    public abstract void a(String str, int i10, String str2, Object obj);

    public abstract void a(String str, Object obj, int i10);

    public void b(z4 z4Var) {
        this.f7736k = z4Var;
    }

    public void c(z4 z4Var) {
        this.j = z4Var;
    }

    @Override // java.lang.Runnable
    public void run() {
        r0 r0VarX = b().x();
        if (!b().G0() && !b().D0()) {
            com.applovin.impl.sdk.p.h("AppLovinSdk", "AppLovin SDK is disabled");
            a(this.f7733g.f(), -22, null, null);
            return;
        }
        e();
        if (!StringUtils.isValidString(this.f7733g.f()) || this.f7733g.f().length() < 4) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.b(this.f7030b, "Task has an invalid or null request endpoint.");
            }
            a(this.f7733g.f(), AppLovinErrorCodes.INVALID_URL, null, null);
        } else {
            if (TextUtils.isEmpty(this.f7733g.h())) {
                this.f7733g.c(this.f7733g.b() != null ? "POST" : "GET");
            }
            r0VarX.a(this.f7733g, this.f7738m, this.f7734h);
        }
    }
}
