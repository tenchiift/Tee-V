package lh;

import com.huawei.hms.framework.common.NetworkUtil;
import java.io.IOException;
import java.util.regex.Matcher;
import wh.t0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class s implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f27960a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f27961b;

    public /* synthetic */ s(Object obj, int i10) {
        this.f27960a = i10;
        this.f27961b = obj;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        switch (this.f27960a) {
            case 0:
                return Boolean.valueOf(!((t) this.f27961b).f27966e.contains(obj));
            case 1:
                return Boolean.valueOf(((String) ((cc.j) obj).f5588a).length() > ((String) this.f27961b).length());
            case 2:
                pc.l lVar = (pc.l) this.f27961b;
                t0 t0VarA = t0.c.a((String) obj);
                wh.a.d(t0VarA);
                lVar.invoke(t0VarA);
                return cc.r.f5602a;
            case 3:
                xc.f.b bVar = (xc.f.b) this.f27961b;
                int iIntValue = ((Integer) obj).intValue();
                Matcher matcher = xc.f.this.f36832a;
                uc.f fVarW = uc.j.w(matcher.start(iIntValue), matcher.end(iIntValue));
                if (fVarW.f34756a >= 0) {
                    return new xc.d(matcher.group(iIntValue), fVarW);
                }
                return null;
            default:
                int iIndexOf = ((xg.c) this.f27961b).c().indexOf(((xg.c.a) obj).f36869c);
                if (iIndexOf < 0) {
                    iIndexOf = NetworkUtil.UNAVAILABLE;
                }
                return Integer.valueOf(iIndexOf);
        }
    }
}
