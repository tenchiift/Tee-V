package cg;

import android.app.Activity;
import android.content.Intent;
import fh.i0;
import java.io.IOException;
import java.text.SimpleDateFormat;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.StudioActivity;
import vh.m1;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class q implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5897a;

    public /* synthetic */ q(int i10) {
        this.f5897a = i10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) throws IOException {
        int iA = 0;
        switch (this.f5897a) {
            case 0:
                oe.m mVar = (oe.m) obj;
                if (((Byte) obj2).byteValue() >= 3) {
                    int iS = mVar.s();
                    if (iS == 0) {
                        return new s(new byte[0]);
                    }
                    byte[] bArr = new byte[iS];
                    mVar.p(bArr);
                    return new s(bArr);
                }
                int iF = mVar.F();
                if (iF <= 0) {
                    return new s(new byte[0]);
                }
                byte[] bArr2 = new byte[iF];
                while (iA < iF) {
                    bArr2[iA] = mVar.v();
                    iA++;
                }
                return new s(bArr2);
            case 1:
                i0.b bVar = (i0.b) obj;
                String str = (String) obj2;
                if (str != null) {
                    i0.f22972e.getClass();
                    iA = i0.a.a(str);
                }
                ag.x<SimpleDateFormat> xVar = vh.n.f35940a;
                return ((SimpleDateFormat) vh.n.f35941b.f621b.get()).format(Long.valueOf(((long) (bVar.f22984b + iA)) * 1000));
            case 2:
                Activity activity = (Activity) obj;
                String[] strArr = xa.k.f36809a;
                ah.a.f(114168820662272L, strArr);
                ah.a.f(114186000531456L, strArr);
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                if (studio.scillarium.ottnavigator.b.a.a().l()) {
                    activity.startActivity(new Intent(activity, (Class<?>) StudioActivity.class));
                } else {
                    boolean z10 = m1.f35931a;
                    String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.feature_requires_premium);
                    ah.a.f(114246130073600L, strArr);
                    m1.B(activity, string, null);
                }
                return cc.r.f5602a;
            default:
                mg.v.a((ag.n) obj, (ng.e) obj2);
                return cc.r.f5602a;
        }
    }
}
