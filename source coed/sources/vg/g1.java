package vg;

import android.net.Uri;
import com.applovin.sdk.AppLovinEventParameters;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class g1 extends x {
    public final String u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final String f35657v;

    public g1(Object obj) {
        super(null, null, null, 13);
        this.u = "get.php";
        this.f35657v = "xmltv.php";
    }

    @Override // vg.x
    public final Uri R() {
        og.a0.a aVar = this.f30064a;
        String str = (aVar != null ? aVar : null).f29890e;
        if (str != null) {
            String str2 = (aVar != null ? aVar : null).f29891f;
            if (str2 != null) {
                if (aVar == null) {
                    aVar = null;
                }
                String str3 = aVar.f29892g;
                if (str3 != null) {
                    ag.c0 c0VarA = ag.c0.a.a(6, str, null);
                    ag.c0.c(c0VarA, this.u);
                    c0VarA.a(str2, AppLovinEventParameters.USER_ACCOUNT_IDENTIFIER);
                    c0VarA.a(str3, "password");
                    c0VarA.a("m3u_plus", "type");
                    c0VarA.a("ts", "output");
                    return c0VarA.f570a.build();
                }
            }
        }
        return null;
    }

    @Override // vg.x, og.m
    public final List<String> h(hh.o oVar) {
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        String str = aVar.f29890e;
        if (str == null) {
            return dc.u.f21755a;
        }
        ag.c0 c0VarA = ag.c0.a.a(6, str, null);
        ag.c0.c(c0VarA, this.f35657v);
        og.a0.a aVar2 = this.f30064a;
        if (aVar2 == null) {
            aVar2 = null;
        }
        c0VarA.a(aVar2.f29891f, AppLovinEventParameters.USER_ACCOUNT_IDENTIFIER);
        og.a0.a aVar3 = this.f30064a;
        c0VarA.a((aVar3 != null ? aVar3 : null).f29892g, "password");
        return Collections.singletonList(c0VarA.f570a.toString());
    }
}
