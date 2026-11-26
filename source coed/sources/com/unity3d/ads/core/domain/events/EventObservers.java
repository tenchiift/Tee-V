package com.unity3d.ads.core.domain.events;

import cc.l;
import cc.r;
import gc.d;
import hc.a;
import ic.c;
import ic.e;

/* JADX INFO: loaded from: classes3.dex */
public final class EventObservers {
    private final DiagnosticEventObserver diagnosticEventObserver;
    private final OperativeEventObserver operativeEventObserver;
    private final TransactionEventObserver transactionEventObserver;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.events.EventObservers$invoke$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.events.EventObservers", f = "EventObservers.kt", l = {16, 17}, m = "invoke")
    public static final class AnonymousClass1 extends c {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(d<? super AnonymousClass1> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return EventObservers.this.invoke(this);
        }
    }

    public EventObservers(OperativeEventObserver operativeEventObserver, DiagnosticEventObserver diagnosticEventObserver, TransactionEventObserver transactionEventObserver) {
        this.operativeEventObserver = operativeEventObserver;
        this.diagnosticEventObserver = diagnosticEventObserver;
        this.transactionEventObserver = transactionEventObserver;
    }

    public final DiagnosticEventObserver getDiagnosticEventObserver() {
        return this.diagnosticEventObserver;
    }

    public final OperativeEventObserver getOperativeEventObserver() {
        return this.operativeEventObserver;
    }

    public final TransactionEventObserver getTransactionEventObserver() {
        return this.transactionEventObserver;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object invoke(d<? super r> dVar) {
        AnonymousClass1 anonymousClass1;
        EventObservers eventObservers;
        EventObservers eventObservers2;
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
        Object obj = anonymousClass1.result;
        int i11 = anonymousClass1.label;
        a aVar = a.f23978a;
        if (i11 == 0) {
            l.a(obj);
            OperativeEventObserver operativeEventObserver = this.operativeEventObserver;
            anonymousClass1.L$0 = this;
            anonymousClass1.label = 1;
            if (operativeEventObserver.invoke(anonymousClass1) != aVar) {
                eventObservers = this;
            }
            return aVar;
        }
        if (i11 == 1) {
            eventObservers = (EventObservers) anonymousClass1.L$0;
            l.a(obj);
        } else {
            if (i11 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            eventObservers2 = (EventObservers) anonymousClass1.L$0;
            l.a(obj);
        }
        eventObservers2.transactionEventObserver.invoke();
        return r.f5602a;
        DiagnosticEventObserver diagnosticEventObserver = eventObservers.diagnosticEventObserver;
        anonymousClass1.L$0 = eventObservers;
        anonymousClass1.label = 2;
        if (diagnosticEventObserver.invoke(anonymousClass1) != aVar) {
            eventObservers2 = eventObservers;
            eventObservers2.transactionEventObserver.invoke();
            return r.f5602a;
        }
        return aVar;
    }
}
