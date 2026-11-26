package com.unity3d.ads.core.domain;

import android.app.Activity;
import cc.l;
import cc.r;
import cd.g0;
import cd.t0;
import com.unity3d.ads.core.data.repository.FocusRepository;
import com.unity3d.ads.core.data.repository.FocusState;
import com.unity3d.ads.core.data.repository.SessionRepository;
import gc.d;
import ic.e;
import ic.i;
import j$.util.concurrent.ConcurrentHashMap;
import kotlin.jvm.internal.b0;
import kotlin.jvm.internal.g;
import pc.p;
import yc.b;
import yc.f;
import yc.h;
import zc.d0;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidHandleFocusCounters {
    private final y defaultDispatcher;
    private final FocusRepository focusRepository;
    private final ConcurrentHashMap<String, yc.a> focusTimesPerActivity;
    private final AndroidGetIsAdActivity isAdActivity;
    private volatile String latestKnownActivityResumed;
    private final g0<FocusState> previousFocusState;
    private final SessionRepository sessionRepository;
    private final h timeSource;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidHandleFocusCounters$invoke$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.AndroidHandleFocusCounters$invoke$1", f = "AndroidHandleFocusCounters.kt", l = {}, m = "invokeSuspend")
    public static final class AnonymousClass1 extends i implements p<FocusState, d<? super r>, Object> {
        /* synthetic */ Object L$0;
        int label;

        public AnonymousClass1(d<? super AnonymousClass1> dVar) {
            super(2, dVar);
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            AnonymousClass1 anonymousClass1 = AndroidHandleFocusCounters.this.new AnonymousClass1(dVar);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        @Override // pc.p
        public final Object invoke(FocusState focusState, d<? super r> dVar) {
            return ((AnonymousClass1) create(focusState, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            String strK;
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            FocusState focusState = (FocusState) this.L$0;
            AndroidHandleFocusCounters.this.onFocusStateChange(focusState);
            Activity activity = focusState.getActivity().get();
            if (activity == null || (strK = b0.a(activity.getClass()).k()) == null) {
                strK = "unknown_activity_name";
            }
            if (!AndroidHandleFocusCounters.this.isAdActivity.invoke(strK)) {
                return r.f5602a;
            }
            AndroidHandleFocusCounters.this.sessionRepository.incrementGlobalAdsFocusChangeCount();
            if (focusState instanceof FocusState.Focused) {
                AndroidHandleFocusCounters.this.onResume(strK);
            } else if (focusState instanceof FocusState.Unfocused) {
                AndroidHandleFocusCounters.this.onPause(strK);
            }
            return r.f5602a;
        }
    }

    public AndroidHandleFocusCounters(SessionRepository sessionRepository, FocusRepository focusRepository, AndroidGetIsAdActivity androidGetIsAdActivity, y yVar, h hVar) {
        this.sessionRepository = sessionRepository;
        this.focusRepository = focusRepository;
        this.isAdActivity = androidGetIsAdActivity;
        this.defaultDispatcher = yVar;
        this.timeSource = hVar;
        this.focusTimesPerActivity = new ConcurrentHashMap();
        this.previousFocusState = t0.a(null);
    }

    public /* synthetic */ AndroidHandleFocusCounters(SessionRepository sessionRepository, FocusRepository focusRepository, AndroidGetIsAdActivity androidGetIsAdActivity, y yVar, h hVar, int i10, g gVar) {
        this(sessionRepository, focusRepository, androidGetIsAdActivity, yVar, (i10 & 16) != 0 ? yc.g.f37174a : hVar);
    }

    public static /* synthetic */ void getLatestKnownActivityResumed$annotations() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void onFocusStateChange(FocusState focusState) {
        Object value;
        FocusState focusState2;
        g0<FocusState> g0Var = this.previousFocusState;
        do {
            value = g0Var.getValue();
            focusState2 = (FocusState) value;
        } while (!g0Var.f(value, focusState));
        if (focusState2 == null || focusState.getClass() == focusState2.getClass()) {
            return;
        }
        this.sessionRepository.incrementFocusChangeCount();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void onPause(String str) {
        long jG;
        String str2 = this.latestKnownActivityResumed;
        if (str2 == null || str2.equals(str)) {
            f fVarA = (yc.a) this.focusTimesPerActivity.remove(str);
            if (fVarA == null) {
                fVarA = this.timeSource.a();
            }
            long jA = fVarA.a();
            SessionRepository sessionRepository = this.sessionRepository;
            if ((((int) jA) & 1) == 1) {
                if (!b.d(jA)) {
                    jG = jA >> 1;
                }
                sessionRepository.addTimeToGlobalAdsFocusTime((int) jG);
            }
            int i10 = b.f37161d;
            jG = b.g(jA, yc.d.MILLISECONDS);
            sessionRepository.addTimeToGlobalAdsFocusTime((int) jG);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void onResume(String str) {
        this.latestKnownActivityResumed = str;
        this.focusTimesPerActivity.put(str, this.timeSource.a());
    }

    public final String getLatestKnownActivityResumed() {
        return this.latestKnownActivityResumed;
    }

    public final void invoke() {
        cd.f.o(new cd.b0(this.focusRepository.getFocusState(), new AnonymousClass1(null)), d0.a(this.defaultDispatcher));
    }

    public final void setLatestKnownActivityResumed(String str) {
        this.latestKnownActivityResumed = str;
    }
}
