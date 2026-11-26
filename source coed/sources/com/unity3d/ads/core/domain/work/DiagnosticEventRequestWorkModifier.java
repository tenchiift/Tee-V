package com.unity3d.ads.core.domain.work;

import com.google.protobuf.kotlin.DslList;
import com.unity3d.ads.core.data.repository.SessionRepository;
import dc.m;
import gatewayprotocol.v1.DiagnosticEventKt;
import gatewayprotocol.v1.DiagnosticEventRequestKt;
import gatewayprotocol.v1.DiagnosticEventRequestOuterClass;
import gatewayprotocol.v1.UniversalRequestKt;
import gatewayprotocol.v1.UniversalRequestOuterClass;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes3.dex */
public final class DiagnosticEventRequestWorkModifier {
    private final SessionRepository sessionRepository;

    public DiagnosticEventRequestWorkModifier(SessionRepository sessionRepository) {
        this.sessionRepository = sessionRepository;
    }

    public final UniversalRequestOuterClass.UniversalRequest invoke(UniversalRequestOuterClass.UniversalRequest universalRequest) {
        UniversalRequestKt.Dsl dsl_create = UniversalRequestKt.Dsl.Companion._create(universalRequest.toBuilder());
        UniversalRequestKt.PayloadKt.Dsl dsl_create2 = UniversalRequestKt.PayloadKt.Dsl.Companion._create(dsl_create.getPayload().toBuilder());
        DiagnosticEventRequestKt.Dsl dsl_create3 = DiagnosticEventRequestKt.Dsl.Companion._create(dsl_create2.getDiagnosticEventRequest().toBuilder());
        DslList batch = dsl_create3.getBatch();
        ArrayList arrayList = new ArrayList(m.O(batch));
        Iterator<E> it = batch.iterator();
        while (it.hasNext()) {
            DiagnosticEventKt.Dsl dsl_create4 = DiagnosticEventKt.Dsl.Companion._create(((DiagnosticEventRequestOuterClass.DiagnosticEvent) it.next()).toBuilder());
            dsl_create4.setStringTags(dsl_create4.getStringTagsMap(), "same_session", String.valueOf(l.a(universalRequest.getSharedData().getSessionToken(), this.sessionRepository.getSessionToken())));
            arrayList.add(dsl_create4._build());
        }
        dsl_create3.clearBatch(dsl_create3.getBatch());
        dsl_create3.plusAssignAllBatch(dsl_create3.getBatch(), arrayList);
        dsl_create2.setDiagnosticEventRequest(dsl_create3._build());
        dsl_create.setPayload(dsl_create2._build());
        return dsl_create._build();
    }
}
