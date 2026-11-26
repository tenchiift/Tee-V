package com.unity3d.ads.core.data.repository;

import android.content.Context;
import android.text.TextUtils;
import android.webkit.WebView;
import cc.l;
import cc.r;
import cd.g0;
import cd.t0;
import com.google.protobuf.ByteString;
import com.unity3d.ads.core.data.manager.OmidManager;
import com.unity3d.ads.core.data.model.OMData;
import com.unity3d.ads.core.data.model.OMResult;
import com.unity3d.ads.core.data.model.OmidOptions;
import com.unity3d.ads.core.extensions.ExceptionExtensionsKt;
import com.unity3d.services.UnityAdsConstants;
import dc.b0;
import dc.v;
import dc.w;
import gc.d;
import ic.e;
import ic.i;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;
import oa.b;
import oa.c;
import oa.f;
import oa.j;
import pc.p;
import qa.g;
import zc.c0;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidOpenMeasurementRepository implements OpenMeasurementRepository {
    private final g0<Boolean> _isOMActive;
    private final g0<Map<String, b>> activeSessions;
    private final g0<Set<String>> finishedSessions;
    private final y mainDispatcher;
    private final OmidManager omidManager;
    private final j partner;

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.AndroidOpenMeasurementRepository$activateOM$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.data.repository.AndroidOpenMeasurementRepository$activateOM$2", f = "AndroidOpenMeasurementRepository.kt", l = {}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends i implements p<c0, d<? super OMResult>, Object> {
        final /* synthetic */ Context $context;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(Context context, d<? super AnonymousClass2> dVar) {
            super(2, dVar);
            this.$context = context;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return AndroidOpenMeasurementRepository.this.new AnonymousClass2(this.$context, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super OMResult> dVar) {
            return ((AnonymousClass2) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            if (AndroidOpenMeasurementRepository.this.isOMActive()) {
                return new OMResult.Failure("om_already_active", null, 2, null);
            }
            try {
                OmidManager unused = AndroidOpenMeasurementRepository.this.omidManager;
                Context context = this.$context;
                AndroidOpenMeasurementRepository androidOpenMeasurementRepository = AndroidOpenMeasurementRepository.this;
                androidOpenMeasurementRepository.setOMActive(androidOpenMeasurementRepository.omidManager.isActive());
                return AndroidOpenMeasurementRepository.this.isOMActive() ? OMResult.Success.INSTANCE : new OMResult.Failure("om_activate_failure_time", null, 2, null);
            } catch (Throwable th2) {
                return new OMResult.Failure("uncaught_exception", ExceptionExtensionsKt.getShortenedStackTrace$default(th2, 0, 1, null));
            }
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.AndroidOpenMeasurementRepository$finishSession$2, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.data.repository.AndroidOpenMeasurementRepository$finishSession$2", f = "AndroidOpenMeasurementRepository.kt", l = {}, m = "invokeSuspend")
    public static final class C04622 extends i implements p<c0, d<? super OMResult>, Object> {
        final /* synthetic */ ByteString $opportunityId;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04622(ByteString byteString, d<? super C04622> dVar) {
            super(2, dVar);
            this.$opportunityId = byteString;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return AndroidOpenMeasurementRepository.this.new C04622(this.$opportunityId, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super OMResult> dVar) {
            return ((C04622) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            if (!AndroidOpenMeasurementRepository.this.isOMActive()) {
                return new OMResult.Failure("om_not_active", null, 2, null);
            }
            b session = AndroidOpenMeasurementRepository.this.getSession(this.$opportunityId);
            if (session == null) {
                return new OMResult.Failure("om_session_not_found", null, 2, null);
            }
            session.a();
            AndroidOpenMeasurementRepository.this.sessionFinished(this.$opportunityId);
            return OMResult.Success.INSTANCE;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.AndroidOpenMeasurementRepository$impressionOccurred$2, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.data.repository.AndroidOpenMeasurementRepository$impressionOccurred$2", f = "AndroidOpenMeasurementRepository.kt", l = {}, m = "invokeSuspend")
    public static final class C04632 extends i implements p<c0, d<? super OMResult>, Object> {
        final /* synthetic */ ByteString $opportunityId;
        final /* synthetic */ boolean $signalLoaded;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04632(ByteString byteString, boolean z10, d<? super C04632> dVar) {
            super(2, dVar);
            this.$opportunityId = byteString;
            this.$signalLoaded = z10;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return AndroidOpenMeasurementRepository.this.new C04632(this.$opportunityId, this.$signalLoaded, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super OMResult> dVar) {
            return ((C04632) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            b session = AndroidOpenMeasurementRepository.this.getSession(this.$opportunityId);
            if (session == null) {
                return new OMResult.Failure("om_session_not_found", null, 2, null);
            }
            oa.a aVarCreateAdEvents = AndroidOpenMeasurementRepository.this.omidManager.createAdEvents(session);
            boolean z10 = this.$signalLoaded;
            oa.i iVar = oa.i.NATIVE;
            g gVar = g.f31619a;
            if (z10) {
                oa.l lVar = aVarCreateAdEvents.f29746a;
                if (!lVar.f29792f) {
                    throw new IllegalStateException("AdSession is not started");
                }
                if (lVar.f29793g) {
                    throw new IllegalStateException("AdSession is finished");
                }
                if (iVar != lVar.f29788b.f29747a) {
                    throw new IllegalStateException("Impression event is not expected from the Native AdSession");
                }
                if (lVar.j) {
                    throw new IllegalStateException("Loaded event can only be sent once");
                }
                sa.a aVar = lVar.f29791e;
                gVar.a(aVar.f(), "publishLoadedEvent", null, aVar.f32634a);
                lVar.j = true;
            }
            oa.l lVar2 = aVarCreateAdEvents.f29746a;
            boolean z11 = lVar2.f29793g;
            if (z11) {
                throw new IllegalStateException("AdSession is finished");
            }
            if (iVar != lVar2.f29788b.f29747a) {
                throw new IllegalStateException("Impression event is not expected from the Native AdSession");
            }
            if (!lVar2.f29792f || z11) {
                try {
                    lVar2.c();
                } catch (Exception unused) {
                }
            }
            if (lVar2.f29792f && !lVar2.f29793g) {
                if (lVar2.f29795i) {
                    throw new IllegalStateException("Impression event can only be sent once");
                }
                sa.a aVar2 = lVar2.f29791e;
                gVar.a(aVar2.f(), "publishImpressionEvent", aVar2.f32634a);
                lVar2.f29795i = true;
            }
            return OMResult.Success.INSTANCE;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.AndroidOpenMeasurementRepository$startSession$2, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.data.repository.AndroidOpenMeasurementRepository$startSession$2", f = "AndroidOpenMeasurementRepository.kt", l = {}, m = "invokeSuspend")
    public static final class C04642 extends i implements p<c0, d<? super OMResult>, Object> {
        final /* synthetic */ ByteString $opportunityId;
        final /* synthetic */ OmidOptions $options;
        final /* synthetic */ WebView $webView;
        int label;

        /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.AndroidOpenMeasurementRepository$startSession$2$WhenMappings */
        public /* synthetic */ class WhenMappings {
            public static final /* synthetic */ int[] $EnumSwitchMapping$0;

            static {
                int[] iArr = new int[f.values().length];
                try {
                    iArr[1] = 1;
                } catch (NoSuchFieldError unused) {
                }
                try {
                    iArr[3] = 2;
                } catch (NoSuchFieldError unused2) {
                }
                $EnumSwitchMapping$0 = iArr;
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04642(ByteString byteString, OmidOptions omidOptions, WebView webView, d<? super C04642> dVar) {
            super(2, dVar);
            this.$opportunityId = byteString;
            this.$options = omidOptions;
            this.$webView = webView;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return AndroidOpenMeasurementRepository.this.new C04642(this.$opportunityId, this.$options, this.$webView, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super OMResult> dVar) {
            return ((C04642) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            oa.d dVarCreateHtmlAdSessionContext;
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            try {
                if (!AndroidOpenMeasurementRepository.this.isOMActive()) {
                    return new OMResult.Failure("om_not_active", null, 2, null);
                }
                if (((Map) AndroidOpenMeasurementRepository.this.activeSessions.getValue()).containsKey(this.$opportunityId.toStringUtf8())) {
                    return new OMResult.Failure("om_session_already_exists", null, 2, null);
                }
                f creativeType = this.$options.getCreativeType();
                if (creativeType == null) {
                    return new OMResult.Failure("om_creative_type_null", null, 2, null);
                }
                OmidManager omidManager = AndroidOpenMeasurementRepository.this.omidManager;
                oa.g impressionType = this.$options.getImpressionType();
                if (impressionType == null) {
                    impressionType = oa.g.DEFINED_BY_JAVASCRIPT;
                }
                oa.g gVar = impressionType;
                oa.i impressionOwner = this.$options.getImpressionOwner();
                oa.i iVar = oa.i.JAVASCRIPT;
                if (impressionOwner == null) {
                    impressionOwner = iVar;
                }
                oa.i videoEventsOwner = this.$options.getVideoEventsOwner();
                if (videoEventsOwner == null) {
                    videoEventsOwner = iVar;
                }
                c cVarCreateAdSessionConfiguration = omidManager.createAdSessionConfiguration(creativeType, gVar, impressionOwner, videoEventsOwner, this.$options.getIsolateVerificationScripts());
                int iOrdinal = creativeType.ordinal();
                if (iOrdinal == 1) {
                    dVarCreateHtmlAdSessionContext = AndroidOpenMeasurementRepository.this.omidManager.createHtmlAdSessionContext(AndroidOpenMeasurementRepository.this.partner, this.$webView, null, this.$options.getCustomReferenceData());
                } else {
                    if (iOrdinal != 3) {
                        return new OMResult.Failure("om_creative_type_invalid", null, 2, null);
                    }
                    dVarCreateHtmlAdSessionContext = AndroidOpenMeasurementRepository.this.omidManager.createJavaScriptAdSessionContext(AndroidOpenMeasurementRepository.this.partner, this.$webView, null, this.$options.getCustomReferenceData());
                }
                b bVarCreateAdSession = AndroidOpenMeasurementRepository.this.omidManager.createAdSession(cVarCreateAdSessionConfiguration, dVarCreateHtmlAdSessionContext);
                bVarCreateAdSession.b(this.$webView);
                bVarCreateAdSession.c();
                AndroidOpenMeasurementRepository.this.addSession(this.$opportunityId, bVarCreateAdSession);
                return OMResult.Success.INSTANCE;
            } catch (Throwable th2) {
                return new OMResult.Failure("uncaught_exception", ExceptionExtensionsKt.getShortenedStackTrace$default(th2, 0, 1, null));
            }
        }
    }

    public AndroidOpenMeasurementRepository(y yVar, OmidManager omidManager) {
        this.mainDispatcher = yVar;
        this.omidManager = omidManager;
        if (TextUtils.isEmpty(UnityAdsConstants.OpenMeasurement.OM_PARTNER_NAME)) {
            throw new IllegalArgumentException("Name is null or empty");
        }
        if (TextUtils.isEmpty("4.17.0")) {
            throw new IllegalArgumentException("Version is null or empty");
        }
        this.partner = new j();
        this.activeSessions = t0.a(v.f21756a);
        this.finishedSessions = t0.a(w.f21757a);
        this._isOMActive = t0.a(Boolean.FALSE);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void addSession(ByteString byteString, b bVar) {
        Object value;
        g0<Map<String, b>> g0Var = this.activeSessions;
        do {
            value = g0Var.getValue();
        } while (!g0Var.f(value, b0.j((Map) value, new cc.j(byteString.toStringUtf8(), bVar))));
    }

    private final OMData buildOmData() {
        return new OMData(this.omidManager.getVersion(), UnityAdsConstants.OpenMeasurement.OM_PARTNER_NAME, "1");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final b getSession(ByteString byteString) {
        return (b) ((Map) this.activeSessions.getValue()).get(byteString.toStringUtf8());
    }

    private final void removeSession(ByteString byteString) {
        Object value;
        Map mapSingletonMap;
        g0<Map<String, b>> g0Var = this.activeSessions;
        do {
            value = g0Var.getValue();
            String stringUtf8 = byteString.toStringUtf8();
            LinkedHashMap linkedHashMap = new LinkedHashMap((Map) value);
            linkedHashMap.remove(stringUtf8);
            int size = linkedHashMap.size();
            if (size == 0) {
                mapSingletonMap = v.f21756a;
            } else if (size == 1) {
                mapSingletonMap = linkedHashMap;
                Map.Entry entry = (Map.Entry) linkedHashMap.entrySet().iterator().next();
                mapSingletonMap = Collections.singletonMap(entry.getKey(), entry.getValue());
            }
            mapSingletonMap = linkedHashMap;
        } while (!g0Var.f(value, mapSingletonMap));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void sessionFinished(ByteString byteString) {
        Object value;
        g0<Set<String>> g0Var = this.finishedSessions;
        do {
            value = g0Var.getValue();
        } while (!g0Var.f(value, dc.g0.m((Set) value, byteString.toStringUtf8())));
        removeSession(byteString);
    }

    @Override // com.unity3d.ads.core.data.repository.OpenMeasurementRepository
    public Object activateOM(Context context, d<? super OMResult> dVar) {
        return zc.f.d(this.mainDispatcher, new AnonymousClass2(context, null), dVar);
    }

    @Override // com.unity3d.ads.core.data.repository.OpenMeasurementRepository
    public Object finishSession(ByteString byteString, d<? super OMResult> dVar) {
        return zc.f.d(this.mainDispatcher, new C04622(byteString, null), dVar);
    }

    @Override // com.unity3d.ads.core.data.repository.OpenMeasurementRepository
    public OMData getOmData() {
        return buildOmData();
    }

    @Override // com.unity3d.ads.core.data.repository.OpenMeasurementRepository
    public boolean hasSessionFinished(ByteString byteString) {
        return ((Set) this.finishedSessions.getValue()).contains(byteString.toStringUtf8());
    }

    @Override // com.unity3d.ads.core.data.repository.OpenMeasurementRepository
    public Object impressionOccurred(ByteString byteString, boolean z10, d<? super OMResult> dVar) {
        return zc.f.d(this.mainDispatcher, new C04632(byteString, z10, null), dVar);
    }

    @Override // com.unity3d.ads.core.data.repository.OpenMeasurementRepository
    public boolean isOMActive() {
        return ((Boolean) this._isOMActive.getValue()).booleanValue();
    }

    @Override // com.unity3d.ads.core.data.repository.OpenMeasurementRepository
    public void setOMActive(boolean z10) {
        Object value;
        g0<Boolean> g0Var = this._isOMActive;
        do {
            value = g0Var.getValue();
            ((Boolean) value).getClass();
        } while (!g0Var.f(value, Boolean.valueOf(z10)));
    }

    @Override // com.unity3d.ads.core.data.repository.OpenMeasurementRepository
    public Object startSession(ByteString byteString, WebView webView, OmidOptions omidOptions, d<? super OMResult> dVar) {
        return zc.f.d(this.mainDispatcher, new C04642(byteString, omidOptions, webView, null), dVar);
    }
}
