package bd;

import com.unity3d.ads.core.data.datasource.VolumeSettingsChange;
import zc.c0;

/* JADX INFO: loaded from: classes3.dex */
@ic.e(c = "kotlinx.coroutines.channels.ChannelsKt__ChannelsKt$trySendBlocking$2", f = "Channels.kt", l = {39}, m = "invokeSuspend")
public final class m extends ic.i implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f4650a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public /* synthetic */ Object f4651b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ x<Object> f4652c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ VolumeSettingsChange f4653d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(x xVar, VolumeSettingsChange volumeSettingsChange, gc.d dVar) {
        super(2, dVar);
        this.f4652c = xVar;
        this.f4653d = volumeSettingsChange;
    }

    @Override // ic.a
    public final gc.d<cc.r> create(Object obj, gc.d<?> dVar) {
        m mVar = new m(this.f4652c, this.f4653d, dVar);
        mVar.f4651b = obj;
        return mVar;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((m) create((c0) obj, (gc.d) obj2)).invokeSuspend(cc.r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        Object aVar;
        int i10 = this.f4650a;
        try {
            if (i10 == 0) {
                cc.l.a(obj);
                x<Object> xVar = this.f4652c;
                VolumeSettingsChange volumeSettingsChange = this.f4653d;
                this.f4650a = 1;
                Object objB = xVar.b(this, volumeSettingsChange);
                hc.a aVar2 = hc.a.f23978a;
                if (objB == aVar2) {
                    return aVar2;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                cc.l.a(obj);
            }
            aVar = cc.r.f5602a;
        } catch (Throwable th2) {
            aVar = new cc.k.a(th2);
        }
        return new k(!(aVar instanceof cc.k.a) ? cc.r.f5602a : new k.a(cc.k.a(aVar)));
    }
}
