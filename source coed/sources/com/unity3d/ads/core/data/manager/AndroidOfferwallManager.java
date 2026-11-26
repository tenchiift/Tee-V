package com.unity3d.ads.core.data.manager;

import cc.l;
import cc.r;
import cd.f;
import cd.i0;
import cd.s;
import cd.x0;
import com.TryRoom;
import com.unity3d.ads.core.data.model.exception.LoadException;
import com.unity3d.ads.core.domain.offerwall.OfferwallEventData;
import com.unity3d.services.ads.offerwall.OfferwallAdapterBridge;
import com.unity3d.services.ads.offerwall.OfferwallEvent;
import com.unity3d.services.core.log.DeviceLog;
import dc.k;
import gc.d;
import ic.c;
import ic.e;
import ic.i;
import java.util.Arrays;
import pc.p;
import pc.q;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidOfferwallManager implements OfferwallManager {
    private final OfferwallAdapterBridge offerwallBridge;

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.manager.AndroidOfferwallManager$loadAd$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.data.manager.AndroidOfferwallManager", f = "AndroidOfferwallManager.kt", l = {28}, m = "loadAd")
    public static final class AnonymousClass1 extends c {
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(d<? super AnonymousClass1> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AndroidOfferwallManager.this.loadAd(null, this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.manager.AndroidOfferwallManager$loadAd$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.data.manager.AndroidOfferwallManager$loadAd$2", f = "AndroidOfferwallManager.kt", l = {}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends i implements p<cd.e<? super OfferwallEventData>, d<? super r>, Object> {
        final /* synthetic */ String $placementName;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(String str, d<? super AnonymousClass2> dVar) {
            super(2, dVar);
            this.$placementName = str;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return AndroidOfferwallManager.this.new AnonymousClass2(this.$placementName, dVar);
        }

        @Override // pc.p
        public final Object invoke(cd.e<? super OfferwallEventData> eVar, d<? super r> dVar) {
            return ((AnonymousClass2) create(eVar, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            OfferwallAdapterBridge unused = AndroidOfferwallManager.this.offerwallBridge;
            String str = this.$placementName;
            TryRoom.DianePie();
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.manager.AndroidOfferwallManager$loadAd$3, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.data.manager.AndroidOfferwallManager$loadAd$3", f = "AndroidOfferwallManager.kt", l = {}, m = "invokeSuspend")
    public static final class AnonymousClass3 extends i implements p<OfferwallEventData, d<? super Boolean>, Object> {
        final /* synthetic */ String $placementName;
        /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass3(String str, d<? super AnonymousClass3> dVar) {
            super(2, dVar);
            this.$placementName = str;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            AnonymousClass3 anonymousClass3 = new AnonymousClass3(this.$placementName, dVar);
            anonymousClass3.L$0 = obj;
            return anonymousClass3;
        }

        @Override // pc.p
        public final Object invoke(OfferwallEventData offerwallEventData, d<? super Boolean> dVar) {
            return ((AnonymousClass3) create(offerwallEventData, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            OfferwallEventData offerwallEventData = (OfferwallEventData) this.L$0;
            boolean z10 = false;
            if (Arrays.asList(OfferwallEvent.REQUEST_SUCCESS, OfferwallEvent.REQUEST_FAILED).contains(offerwallEventData.getOfferwallEvent()) && kotlin.jvm.internal.l.a(offerwallEventData.getPlacementName(), this.$placementName)) {
                z10 = true;
            }
            return Boolean.valueOf(z10);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.manager.AndroidOfferwallManager$showAd$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.data.manager.AndroidOfferwallManager$showAd$1", f = "AndroidOfferwallManager.kt", l = {}, m = "invokeSuspend")
    public static final class C04521 extends i implements p<cd.e<? super OfferwallEventData>, d<? super r>, Object> {
        final /* synthetic */ String $placementName;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04521(String str, d<? super C04521> dVar) {
            super(2, dVar);
            this.$placementName = str;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return AndroidOfferwallManager.this.new C04521(this.$placementName, dVar);
        }

        @Override // pc.p
        public final Object invoke(cd.e<? super OfferwallEventData> eVar, d<? super r> dVar) {
            return ((C04521) create(eVar, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            OfferwallAdapterBridge unused = AndroidOfferwallManager.this.offerwallBridge;
            String str = this.$placementName;
            TryRoom.DianePie();
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.manager.AndroidOfferwallManager$showAd$2, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.data.manager.AndroidOfferwallManager$showAd$2", f = "AndroidOfferwallManager.kt", l = {44}, m = "invokeSuspend")
    public static final class C04532 extends i implements q<cd.e<? super OfferwallEventData>, OfferwallEventData, d<? super Boolean>, Object> {
        private /* synthetic */ Object L$0;
        /* synthetic */ Object L$1;
        int label;

        public C04532(d<? super C04532> dVar) {
            super(3, dVar);
        }

        @Override // pc.q
        public final Object invoke(cd.e<? super OfferwallEventData> eVar, OfferwallEventData offerwallEventData, d<? super Boolean> dVar) {
            C04532 c04532 = new C04532(dVar);
            c04532.L$0 = eVar;
            c04532.L$1 = offerwallEventData;
            return c04532.invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            OfferwallEventData offerwallEventData;
            int i10 = this.label;
            if (i10 == 0) {
                l.a(obj);
                cd.e eVar = (cd.e) this.L$0;
                offerwallEventData = (OfferwallEventData) this.L$1;
                this.L$0 = offerwallEventData;
                this.label = 1;
                Object objEmit = eVar.emit(offerwallEventData, this);
                hc.a aVar = hc.a.f23978a;
                if (objEmit == aVar) {
                    return aVar;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                offerwallEventData = (OfferwallEventData) this.L$0;
                l.a(obj);
            }
            return Boolean.valueOf(!(k.y(new OfferwallEvent[]{OfferwallEvent.ON_CONTENT_DISMISS, OfferwallEvent.SHOW_FAILED}, offerwallEventData.getOfferwallEvent()) >= 0));
        }
    }

    public AndroidOfferwallManager(OfferwallAdapterBridge offerwallAdapterBridge) {
        this.offerwallBridge = offerwallAdapterBridge;
    }

    @Override // com.unity3d.ads.core.data.manager.OfferwallManager
    public Object getVersion(d<? super String> dVar) {
        return this.offerwallBridge.getVersion();
    }

    @Override // com.unity3d.ads.core.data.manager.OfferwallManager
    public Object isAdReady(String str, d<? super Boolean> dVar) {
        return Boolean.valueOf(this.offerwallBridge.isAdReady(str));
    }

    @Override // com.unity3d.ads.core.data.manager.OfferwallManager
    public Object isConnected(d<? super Boolean> dVar) {
        return Boolean.valueOf(this.offerwallBridge.isConnected());
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.unity3d.ads.core.data.manager.OfferwallManager
    public Object loadAd(String str, d<? super r> dVar) throws LoadException {
        AnonymousClass1 anonymousClass1;
        if (dVar instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) dVar;
            int i10 = anonymousClass1.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label = i10 - Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(dVar);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(dVar);
        }
        Object objL = anonymousClass1.result;
        int i11 = anonymousClass1.label;
        if (i11 == 0) {
            l.a(objL);
            DeviceLog.debug("Offerwall Manager - loadAd: " + str);
            x0 x0Var = new x0(this.offerwallBridge.getOfferwallEventFlow(), new AnonymousClass2(str, null));
            AnonymousClass3 anonymousClass3 = new AnonymousClass3(str, null);
            anonymousClass1.label = 1;
            objL = f.l(x0Var, anonymousClass3, anonymousClass1);
            hc.a aVar = hc.a.f23978a;
            if (objL == aVar) {
                return aVar;
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(objL);
        }
        OfferwallEventData offerwallEventData = (OfferwallEventData) (((OfferwallEventData) objL).getOfferwallEvent() != OfferwallEvent.REQUEST_SUCCESS ? objL : null);
        if (offerwallEventData == null) {
            return r.f5602a;
        }
        Integer errorCode = offerwallEventData.getErrorCode();
        int iIntValue = errorCode != null ? errorCode.intValue() : 0;
        StringBuilder sb2 = new StringBuilder("Error loading offerwall ad: ");
        Object errorMessage = offerwallEventData.getErrorMessage();
        if (errorMessage == null) {
            errorMessage = offerwallEventData.getOfferwallEvent();
        }
        sb2.append(errorMessage);
        throw new LoadException(iIntValue, sb2.toString());
    }

    @Override // com.unity3d.ads.core.data.manager.OfferwallManager
    public cd.d<OfferwallEventData> showAd(String str) {
        DeviceLog.debug("Offerwall Manager - showAd: " + str);
        return new i0(new s(new x0(this.offerwallBridge.getOfferwallEventFlow(), new C04521(str, null)), new C04532(null), null));
    }
}
