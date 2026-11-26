package com.unity3d.ads.core.data.datasource;

import android.content.Context;
import android.os.RemoteException;
import cc.l;
import cc.r;
import com.android.installreferrer.api.InstallReferrerClient;
import com.android.installreferrer.api.InstallReferrerStateListener;
import com.android.installreferrer.api.ReferrerDetails;
import com.unity3d.ads.core.domain.SendDiagnosticEvent;
import gatewayprotocol.v1.InitializationRequestOuterClass;
import gatewayprotocol.v1.InstallReferrerKt;
import gc.d;
import hc.a;
import ic.c;
import ic.e;
import ic.i;
import java.util.regex.Pattern;
import kotlin.jvm.internal.g;
import pc.p;
import zc.c0;
import zc.e2;
import zc.g2;
import zc.h;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidInstallReferrerDataSource implements InstallReferrerDataSource {
    public static final Companion Companion = new Companion(null);
    private static final long TIME_OUT_MS = 500;
    private final Context appContext;
    private final SendDiagnosticEvent sendDiagnosticEvent;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.datasource.AndroidInstallReferrerDataSource$invoke$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.data.datasource.AndroidInstallReferrerDataSource", f = "AndroidInstallReferrerDataSource.kt", l = {31}, m = "invoke")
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
            return AndroidInstallReferrerDataSource.this.invoke(this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.datasource.AndroidInstallReferrerDataSource$invoke$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.data.datasource.AndroidInstallReferrerDataSource$invoke$2", f = "AndroidInstallReferrerDataSource.kt", l = {95}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends i implements p<c0, d<? super InitializationRequestOuterClass.InstallReferrer>, Object> {
        Object L$0;
        int label;

        public AnonymousClass2(d<? super AnonymousClass2> dVar) {
            super(2, dVar);
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return AndroidInstallReferrerDataSource.this.new AnonymousClass2(dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super InitializationRequestOuterClass.InstallReferrer> dVar) {
            return ((AnonymousClass2) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.label;
            if (i10 != 0) {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
                return obj;
            }
            l.a(obj);
            final AndroidInstallReferrerDataSource androidInstallReferrerDataSource = AndroidInstallReferrerDataSource.this;
            this.L$0 = androidInstallReferrerDataSource;
            this.label = 1;
            final zc.i iVar = new zc.i(1, androidx.appcompat.widget.i.n(this));
            iVar.s();
            try {
                final InstallReferrerClient installReferrerClientBuild = InstallReferrerClient.newBuilder(androidInstallReferrerDataSource.appContext).build();
                installReferrerClientBuild.startConnection(new InstallReferrerStateListener() { // from class: com.unity3d.ads.core.data.datasource.AndroidInstallReferrerDataSource$invoke$2$1$1
                    public void onInstallReferrerServiceDisconnected() {
                        if (iVar.isActive()) {
                            iVar.resumeWith(null);
                            SendDiagnosticEvent.DefaultImpls.invoke$default(androidInstallReferrerDataSource.sendDiagnosticEvent, "install_referral_fetch_failed", null, null, null, null, null, 62, null);
                        }
                    }

                    public void onInstallReferrerSetupFinished(int i11) {
                        if (i11 != 0) {
                            if (iVar.isActive()) {
                                iVar.resumeWith(null);
                                SendDiagnosticEvent.DefaultImpls.invoke$default(androidInstallReferrerDataSource.sendDiagnosticEvent, "install_referral_fetch_failed", null, null, null, null, null, 62, null);
                                return;
                            }
                            return;
                        }
                        try {
                            ReferrerDetails installReferrer = installReferrerClientBuild.getInstallReferrer();
                            String installReferrer2 = installReferrer.getInstallReferrer();
                            String strReplaceAll = installReferrer2 != null ? Pattern.compile("[^a-zA-Z0-9]").matcher(installReferrer2).replaceAll("") : null;
                            if (iVar.isActive()) {
                                h<InitializationRequestOuterClass.InstallReferrer> hVar = iVar;
                                InstallReferrerKt.Dsl dsl_create = InstallReferrerKt.Dsl.Companion._create(InitializationRequestOuterClass.InstallReferrer.newBuilder());
                                if (strReplaceAll != null) {
                                    dsl_create.setUrl(strReplaceAll);
                                }
                                dsl_create.setClickTime(installReferrer.getReferrerClickTimestampSeconds());
                                dsl_create.setInstallTime(installReferrer.getInstallBeginTimestampServerSeconds());
                                dsl_create.setInstantExperienceLunch(installReferrer.getGooglePlayInstantParam());
                                hVar.k(AndroidInstallReferrerDataSource$invoke$2$1$1$onInstallReferrerSetupFinished$2.INSTANCE, dsl_create._build());
                            }
                            installReferrerClientBuild.endConnection();
                            SendDiagnosticEvent.DefaultImpls.invoke$default(androidInstallReferrerDataSource.sendDiagnosticEvent, "install_referral_fetch_completed", null, null, null, null, null, 62, null);
                        } catch (RemoteException unused) {
                            if (iVar.isActive()) {
                                iVar.resumeWith(null);
                                SendDiagnosticEvent.DefaultImpls.invoke$default(androidInstallReferrerDataSource.sendDiagnosticEvent, "install_referral_fetch_failed", null, null, null, null, null, 62, null);
                            }
                        }
                    }
                });
            } catch (Throwable unused) {
                if (iVar.isActive()) {
                    iVar.resumeWith(null);
                    SendDiagnosticEvent.DefaultImpls.invoke$default(androidInstallReferrerDataSource.sendDiagnosticEvent, "install_referral_fetch_failed", null, null, null, null, null, 62, null);
                }
            }
            Object objR = iVar.r();
            a aVar = a.f23978a;
            return objR == aVar ? aVar : objR;
        }
    }

    public AndroidInstallReferrerDataSource(Context context, SendDiagnosticEvent sendDiagnosticEvent) {
        this.appContext = context;
        this.sendDiagnosticEvent = sendDiagnosticEvent;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.unity3d.ads.core.data.datasource.InstallReferrerDataSource
    public Object invoke(d<? super InitializationRequestOuterClass.InstallReferrer> dVar) {
        AnonymousClass1 anonymousClass1;
        AndroidInstallReferrerDataSource androidInstallReferrerDataSource;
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
        Object objB = anonymousClass1.result;
        int i11 = anonymousClass1.label;
        if (i11 == 0) {
            l.a(objB);
            try {
                AnonymousClass2 anonymousClass2 = new AnonymousClass2(null);
                anonymousClass1.L$0 = this;
                anonymousClass1.label = 1;
                objB = g2.b(500L, anonymousClass2, anonymousClass1);
                a aVar = a.f23978a;
                if (objB == aVar) {
                    return aVar;
                }
                androidInstallReferrerDataSource = this;
            } catch (e2 unused) {
                androidInstallReferrerDataSource = this;
                SendDiagnosticEvent.DefaultImpls.invoke$default(androidInstallReferrerDataSource.sendDiagnosticEvent, "install_referral_fetch_timed_out", null, null, null, null, null, 62, null);
                return null;
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            androidInstallReferrerDataSource = (AndroidInstallReferrerDataSource) anonymousClass1.L$0;
            try {
                l.a(objB);
            } catch (e2 unused2) {
                SendDiagnosticEvent.DefaultImpls.invoke$default(androidInstallReferrerDataSource.sendDiagnosticEvent, "install_referral_fetch_timed_out", null, null, null, null, null, 62, null);
                return null;
            }
        }
        return (InitializationRequestOuterClass.InstallReferrer) objB;
    }
}
