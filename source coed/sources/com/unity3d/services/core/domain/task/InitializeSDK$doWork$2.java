package com.unity3d.services.core.domain.task;

import cc.k;
import cc.r;
import gc.d;
import ic.e;
import ic.i;
import pc.p;
import zc.c0;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.services.core.domain.task.InitializeSDK$doWork$2", f = "InitializeSDK.kt", l = {48, 53, 58, 60, 65, 67, 71, 74, 89, 92, 100, 103, 106}, m = "invokeSuspend")
public final class InitializeSDK$doWork$2 extends i implements p<c0, d<? super k<? extends r>>, Object> {
    private /* synthetic */ Object L$0;
    Object L$1;
    Object L$2;
    Object L$3;
    int label;
    final /* synthetic */ InitializeSDK this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public InitializeSDK$doWork$2(InitializeSDK initializeSDK, d<? super InitializeSDK$doWork$2> dVar) {
        super(2, dVar);
        this.this$0 = initializeSDK;
    }

    @Override // ic.a
    public final d<r> create(Object obj, d<?> dVar) {
        InitializeSDK$doWork$2 initializeSDK$doWork$2 = new InitializeSDK$doWork$2(this.this$0, dVar);
        initializeSDK$doWork$2.L$0 = obj;
        return initializeSDK$doWork$2;
    }

    @Override // pc.p
    public final Object invoke(c0 c0Var, d<? super k<r>> dVar) {
        return ((InitializeSDK$doWork$2) create(c0Var, dVar)).invokeSuspend(r.f5602a);
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0253 A[Catch: all -> 0x001d, CancellationException -> 0x0020, TryCatch #2 {CancellationException -> 0x0020, all -> 0x001d, blocks: (B:6:0x0014, B:129:0x031f, B:13:0x0029, B:126:0x0302, B:16:0x0034, B:121:0x02eb, B:123:0x02ef, B:19:0x0045, B:114:0x02b6, B:117:0x02c7, B:22:0x0050, B:109:0x029d, B:111:0x02a1, B:26:0x005e, B:94:0x0236, B:96:0x023c, B:97:0x0247, B:29:0x0076, B:89:0x0218, B:91:0x021c, B:98:0x0248, B:100:0x0253, B:102:0x025d, B:104:0x0263, B:105:0x0277, B:115:0x02c1, B:130:0x0325, B:131:0x032c, B:32:0x0090, B:86:0x01f6, B:35:0x00a1, B:81:0x01db, B:83:0x01df, B:38:0x00af, B:73:0x01ab, B:75:0x01b1, B:76:0x01bc, B:41:0x00c5, B:68:0x0190, B:70:0x0194, B:77:0x01bd, B:44:0x00d9, B:59:0x0150, B:61:0x0156, B:62:0x0169, B:65:0x0173, B:47:0x00e9, B:55:0x0133, B:50:0x00f7, B:52:0x0112), top: B:142:0x0009 }] */
    /* JADX WARN: Code duplicated, block: B:102:0x025d A[Catch: all -> 0x001d, CancellationException -> 0x0020, TryCatch #2 {CancellationException -> 0x0020, all -> 0x001d, blocks: (B:6:0x0014, B:129:0x031f, B:13:0x0029, B:126:0x0302, B:16:0x0034, B:121:0x02eb, B:123:0x02ef, B:19:0x0045, B:114:0x02b6, B:117:0x02c7, B:22:0x0050, B:109:0x029d, B:111:0x02a1, B:26:0x005e, B:94:0x0236, B:96:0x023c, B:97:0x0247, B:29:0x0076, B:89:0x0218, B:91:0x021c, B:98:0x0248, B:100:0x0253, B:102:0x025d, B:104:0x0263, B:105:0x0277, B:115:0x02c1, B:130:0x0325, B:131:0x032c, B:32:0x0090, B:86:0x01f6, B:35:0x00a1, B:81:0x01db, B:83:0x01df, B:38:0x00af, B:73:0x01ab, B:75:0x01b1, B:76:0x01bc, B:41:0x00c5, B:68:0x0190, B:70:0x0194, B:77:0x01bd, B:44:0x00d9, B:59:0x0150, B:61:0x0156, B:62:0x0169, B:65:0x0173, B:47:0x00e9, B:55:0x0133, B:50:0x00f7, B:52:0x0112), top: B:142:0x0009 }] */
    /* JADX WARN: Code duplicated, block: B:107:0x0298  */
    /* JADX WARN: Code duplicated, block: B:108:0x029a  */
    /* JADX WARN: Code duplicated, block: B:111:0x02a1 A[Catch: all -> 0x001d, CancellationException -> 0x0020, TryCatch #2 {CancellationException -> 0x0020, all -> 0x001d, blocks: (B:6:0x0014, B:129:0x031f, B:13:0x0029, B:126:0x0302, B:16:0x0034, B:121:0x02eb, B:123:0x02ef, B:19:0x0045, B:114:0x02b6, B:117:0x02c7, B:22:0x0050, B:109:0x029d, B:111:0x02a1, B:26:0x005e, B:94:0x0236, B:96:0x023c, B:97:0x0247, B:29:0x0076, B:89:0x0218, B:91:0x021c, B:98:0x0248, B:100:0x0253, B:102:0x025d, B:104:0x0263, B:105:0x0277, B:115:0x02c1, B:130:0x0325, B:131:0x032c, B:32:0x0090, B:86:0x01f6, B:35:0x00a1, B:81:0x01db, B:83:0x01df, B:38:0x00af, B:73:0x01ab, B:75:0x01b1, B:76:0x01bc, B:41:0x00c5, B:68:0x0190, B:70:0x0194, B:77:0x01bd, B:44:0x00d9, B:59:0x0150, B:61:0x0156, B:62:0x0169, B:65:0x0173, B:47:0x00e9, B:55:0x0133, B:50:0x00f7, B:52:0x0112), top: B:142:0x0009 }] */
    /* JADX WARN: Code duplicated, block: B:113:0x02b5  */
    /* JADX WARN: Code duplicated, block: B:115:0x02c1 A[Catch: all -> 0x001d, CancellationException -> 0x0020, TryCatch #2 {CancellationException -> 0x0020, all -> 0x001d, blocks: (B:6:0x0014, B:129:0x031f, B:13:0x0029, B:126:0x0302, B:16:0x0034, B:121:0x02eb, B:123:0x02ef, B:19:0x0045, B:114:0x02b6, B:117:0x02c7, B:22:0x0050, B:109:0x029d, B:111:0x02a1, B:26:0x005e, B:94:0x0236, B:96:0x023c, B:97:0x0247, B:29:0x0076, B:89:0x0218, B:91:0x021c, B:98:0x0248, B:100:0x0253, B:102:0x025d, B:104:0x0263, B:105:0x0277, B:115:0x02c1, B:130:0x0325, B:131:0x032c, B:32:0x0090, B:86:0x01f6, B:35:0x00a1, B:81:0x01db, B:83:0x01df, B:38:0x00af, B:73:0x01ab, B:75:0x01b1, B:76:0x01bc, B:41:0x00c5, B:68:0x0190, B:70:0x0194, B:77:0x01bd, B:44:0x00d9, B:59:0x0150, B:61:0x0156, B:62:0x0169, B:65:0x0173, B:47:0x00e9, B:55:0x0133, B:50:0x00f7, B:52:0x0112), top: B:142:0x0009 }] */
    /* JADX WARN: Code duplicated, block: B:119:0x02e8  */
    /* JADX WARN: Code duplicated, block: B:120:0x02e9  */
    /* JADX WARN: Code duplicated, block: B:123:0x02ef A[Catch: all -> 0x001d, CancellationException -> 0x0020, TryCatch #2 {CancellationException -> 0x0020, all -> 0x001d, blocks: (B:6:0x0014, B:129:0x031f, B:13:0x0029, B:126:0x0302, B:16:0x0034, B:121:0x02eb, B:123:0x02ef, B:19:0x0045, B:114:0x02b6, B:117:0x02c7, B:22:0x0050, B:109:0x029d, B:111:0x02a1, B:26:0x005e, B:94:0x0236, B:96:0x023c, B:97:0x0247, B:29:0x0076, B:89:0x0218, B:91:0x021c, B:98:0x0248, B:100:0x0253, B:102:0x025d, B:104:0x0263, B:105:0x0277, B:115:0x02c1, B:130:0x0325, B:131:0x032c, B:32:0x0090, B:86:0x01f6, B:35:0x00a1, B:81:0x01db, B:83:0x01df, B:38:0x00af, B:73:0x01ab, B:75:0x01b1, B:76:0x01bc, B:41:0x00c5, B:68:0x0190, B:70:0x0194, B:77:0x01bd, B:44:0x00d9, B:59:0x0150, B:61:0x0156, B:62:0x0169, B:65:0x0173, B:47:0x00e9, B:55:0x0133, B:50:0x00f7, B:52:0x0112), top: B:142:0x0009 }] */
    /* JADX WARN: Code duplicated, block: B:125:0x0301  */
    /* JADX WARN: Code duplicated, block: B:126:0x0302 A[Catch: all -> 0x001d, CancellationException -> 0x0020, PHI: r0 r1
      0x0302: PHI (r0v47 java.lang.Object) = (r0v45 java.lang.Object), (r0v45 java.lang.Object), (r0v50 java.lang.Object) binds: [B:122:0x02ed, B:124:0x02ff, B:13:0x0029] A[DONT_GENERATE, DONT_INLINE]
      0x0302: PHI (r1v32 com.unity3d.services.core.domain.task.InitializeSDK) = 
      (r1v29 com.unity3d.services.core.domain.task.InitializeSDK)
      (r1v29 com.unity3d.services.core.domain.task.InitializeSDK)
      (r1v35 com.unity3d.services.core.domain.task.InitializeSDK)
     binds: [B:122:0x02ed, B:124:0x02ff, B:13:0x0029] A[DONT_GENERATE, DONT_INLINE], TryCatch #2 {CancellationException -> 0x0020, all -> 0x001d, blocks: (B:6:0x0014, B:129:0x031f, B:13:0x0029, B:126:0x0302, B:16:0x0034, B:121:0x02eb, B:123:0x02ef, B:19:0x0045, B:114:0x02b6, B:117:0x02c7, B:22:0x0050, B:109:0x029d, B:111:0x02a1, B:26:0x005e, B:94:0x0236, B:96:0x023c, B:97:0x0247, B:29:0x0076, B:89:0x0218, B:91:0x021c, B:98:0x0248, B:100:0x0253, B:102:0x025d, B:104:0x0263, B:105:0x0277, B:115:0x02c1, B:130:0x0325, B:131:0x032c, B:32:0x0090, B:86:0x01f6, B:35:0x00a1, B:81:0x01db, B:83:0x01df, B:38:0x00af, B:73:0x01ab, B:75:0x01b1, B:76:0x01bc, B:41:0x00c5, B:68:0x0190, B:70:0x0194, B:77:0x01bd, B:44:0x00d9, B:59:0x0150, B:61:0x0156, B:62:0x0169, B:65:0x0173, B:47:0x00e9, B:55:0x0133, B:50:0x00f7, B:52:0x0112), top: B:142:0x0009 }] */
    /* JADX WARN: Code duplicated, block: B:130:0x0325 A[Catch: all -> 0x001d, CancellationException -> 0x0020, TryCatch #2 {CancellationException -> 0x0020, all -> 0x001d, blocks: (B:6:0x0014, B:129:0x031f, B:13:0x0029, B:126:0x0302, B:16:0x0034, B:121:0x02eb, B:123:0x02ef, B:19:0x0045, B:114:0x02b6, B:117:0x02c7, B:22:0x0050, B:109:0x029d, B:111:0x02a1, B:26:0x005e, B:94:0x0236, B:96:0x023c, B:97:0x0247, B:29:0x0076, B:89:0x0218, B:91:0x021c, B:98:0x0248, B:100:0x0253, B:102:0x025d, B:104:0x0263, B:105:0x0277, B:115:0x02c1, B:130:0x0325, B:131:0x032c, B:32:0x0090, B:86:0x01f6, B:35:0x00a1, B:81:0x01db, B:83:0x01df, B:38:0x00af, B:73:0x01ab, B:75:0x01b1, B:76:0x01bc, B:41:0x00c5, B:68:0x0190, B:70:0x0194, B:77:0x01bd, B:44:0x00d9, B:59:0x0150, B:61:0x0156, B:62:0x0169, B:65:0x0173, B:47:0x00e9, B:55:0x0133, B:50:0x00f7, B:52:0x0112), top: B:142:0x0009 }] */
    /* JADX WARN: Code duplicated, block: B:143:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:144:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:30:0x007d A[PHI: r0 r1 r3 r6 r12
      0x007d: PHI (r0v27 com.unity3d.services.core.configuration.Configuration) = 
      (r0v24 com.unity3d.services.core.configuration.Configuration)
      (r0v33 com.unity3d.services.core.configuration.Configuration)
     binds: [B:87:0x0214, B:29:0x0076] A[DONT_GENERATE, DONT_INLINE]
      0x007d: PHI (r1v18 java.lang.Object) = (r1v16 java.lang.Object), (r1v20 java.lang.Object) binds: [B:87:0x0214, B:29:0x0076] A[DONT_GENERATE, DONT_INLINE]
      0x007d: PHI (r3v17 com.unity3d.services.core.domain.task.InitializeSDK) = 
      (r3v14 com.unity3d.services.core.domain.task.InitializeSDK)
      (r3v19 com.unity3d.services.core.domain.task.InitializeSDK)
     binds: [B:87:0x0214, B:29:0x0076] A[DONT_GENERATE, DONT_INLINE]
      0x007d: PHI (r6v16 zc.c0) = (r6v13 zc.c0), (r6v18 zc.c0) binds: [B:87:0x0214, B:29:0x0076] A[DONT_GENERATE, DONT_INLINE]
      0x007d: PHI (r12v37 java.lang.Object) = (r12v36 java.lang.Object), (r12v50 java.lang.Object) binds: [B:87:0x0214, B:29:0x0076] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:42:0x00cc A[PHI: r0 r1 r3 r12
      0x00cc: PHI (r0v10 com.unity3d.services.core.configuration.Configuration) = 
      (r0v7 com.unity3d.services.core.configuration.Configuration)
      (r0v16 com.unity3d.services.core.configuration.Configuration)
     binds: [B:66:0x018c, B:41:0x00c5] A[DONT_GENERATE, DONT_INLINE]
      0x00cc: PHI (r1v8 com.unity3d.services.core.domain.task.InitializeSDK) = (r1v5 com.unity3d.services.core.domain.task.InitializeSDK), (r1v11 com.unity3d.services.core.domain.task.InitializeSDK) binds: [B:66:0x018c, B:41:0x00c5] A[DONT_GENERATE, DONT_INLINE]
      0x00cc: PHI (r3v5 zc.c0) = (r3v2 zc.c0), (r3v9 zc.c0) binds: [B:66:0x018c, B:41:0x00c5] A[DONT_GENERATE, DONT_INLINE]
      0x00cc: PHI (r12v22 java.lang.Object) = (r12v18 java.lang.Object), (r12v26 java.lang.Object) binds: [B:66:0x018c, B:41:0x00c5] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:55:0x0133 A[Catch: all -> 0x001d, CancellationException -> 0x0020, PHI: r1 r6
      0x0133: PHI (r1v2 com.unity3d.services.core.domain.task.InitializeSDK) = 
      (r1v1 com.unity3d.services.core.domain.task.InitializeSDK)
      (r1v1 com.unity3d.services.core.domain.task.InitializeSDK)
      (r1v4 com.unity3d.services.core.domain.task.InitializeSDK)
     binds: [B:51:0x0110, B:53:0x012f, B:47:0x00e9] A[DONT_GENERATE, DONT_INLINE]
      0x0133: PHI (r6v2 zc.c0) = (r6v1 zc.c0), (r6v1 zc.c0), (r6v4 zc.c0) binds: [B:51:0x0110, B:53:0x012f, B:47:0x00e9] A[DONT_GENERATE, DONT_INLINE], TryCatch #2 {CancellationException -> 0x0020, all -> 0x001d, blocks: (B:6:0x0014, B:129:0x031f, B:13:0x0029, B:126:0x0302, B:16:0x0034, B:121:0x02eb, B:123:0x02ef, B:19:0x0045, B:114:0x02b6, B:117:0x02c7, B:22:0x0050, B:109:0x029d, B:111:0x02a1, B:26:0x005e, B:94:0x0236, B:96:0x023c, B:97:0x0247, B:29:0x0076, B:89:0x0218, B:91:0x021c, B:98:0x0248, B:100:0x0253, B:102:0x025d, B:104:0x0263, B:105:0x0277, B:115:0x02c1, B:130:0x0325, B:131:0x032c, B:32:0x0090, B:86:0x01f6, B:35:0x00a1, B:81:0x01db, B:83:0x01df, B:38:0x00af, B:73:0x01ab, B:75:0x01b1, B:76:0x01bc, B:41:0x00c5, B:68:0x0190, B:70:0x0194, B:77:0x01bd, B:44:0x00d9, B:59:0x0150, B:61:0x0156, B:62:0x0169, B:65:0x0173, B:47:0x00e9, B:55:0x0133, B:50:0x00f7, B:52:0x0112), top: B:142:0x0009 }] */
    /* JADX WARN: Code duplicated, block: B:57:0x014d  */
    /* JADX WARN: Code duplicated, block: B:58:0x014f  */
    /* JADX WARN: Code duplicated, block: B:61:0x0156 A[Catch: all -> 0x001d, CancellationException -> 0x0020, TryCatch #2 {CancellationException -> 0x0020, all -> 0x001d, blocks: (B:6:0x0014, B:129:0x031f, B:13:0x0029, B:126:0x0302, B:16:0x0034, B:121:0x02eb, B:123:0x02ef, B:19:0x0045, B:114:0x02b6, B:117:0x02c7, B:22:0x0050, B:109:0x029d, B:111:0x02a1, B:26:0x005e, B:94:0x0236, B:96:0x023c, B:97:0x0247, B:29:0x0076, B:89:0x0218, B:91:0x021c, B:98:0x0248, B:100:0x0253, B:102:0x025d, B:104:0x0263, B:105:0x0277, B:115:0x02c1, B:130:0x0325, B:131:0x032c, B:32:0x0090, B:86:0x01f6, B:35:0x00a1, B:81:0x01db, B:83:0x01df, B:38:0x00af, B:73:0x01ab, B:75:0x01b1, B:76:0x01bc, B:41:0x00c5, B:68:0x0190, B:70:0x0194, B:77:0x01bd, B:44:0x00d9, B:59:0x0150, B:61:0x0156, B:62:0x0169, B:65:0x0173, B:47:0x00e9, B:55:0x0133, B:50:0x00f7, B:52:0x0112), top: B:142:0x0009 }] */
    /* JADX WARN: Code duplicated, block: B:64:0x0172  */
    /* JADX WARN: Code duplicated, block: B:67:0x018e  */
    /* JADX WARN: Code duplicated, block: B:70:0x0194 A[Catch: all -> 0x001d, CancellationException -> 0x0020, TryCatch #2 {CancellationException -> 0x0020, all -> 0x001d, blocks: (B:6:0x0014, B:129:0x031f, B:13:0x0029, B:126:0x0302, B:16:0x0034, B:121:0x02eb, B:123:0x02ef, B:19:0x0045, B:114:0x02b6, B:117:0x02c7, B:22:0x0050, B:109:0x029d, B:111:0x02a1, B:26:0x005e, B:94:0x0236, B:96:0x023c, B:97:0x0247, B:29:0x0076, B:89:0x0218, B:91:0x021c, B:98:0x0248, B:100:0x0253, B:102:0x025d, B:104:0x0263, B:105:0x0277, B:115:0x02c1, B:130:0x0325, B:131:0x032c, B:32:0x0090, B:86:0x01f6, B:35:0x00a1, B:81:0x01db, B:83:0x01df, B:38:0x00af, B:73:0x01ab, B:75:0x01b1, B:76:0x01bc, B:41:0x00c5, B:68:0x0190, B:70:0x0194, B:77:0x01bd, B:44:0x00d9, B:59:0x0150, B:61:0x0156, B:62:0x0169, B:65:0x0173, B:47:0x00e9, B:55:0x0133, B:50:0x00f7, B:52:0x0112), top: B:142:0x0009 }] */
    /* JADX WARN: Code duplicated, block: B:72:0x01a9  */
    /* JADX WARN: Code duplicated, block: B:75:0x01b1 A[Catch: all -> 0x001d, CancellationException -> 0x0020, TryCatch #2 {CancellationException -> 0x0020, all -> 0x001d, blocks: (B:6:0x0014, B:129:0x031f, B:13:0x0029, B:126:0x0302, B:16:0x0034, B:121:0x02eb, B:123:0x02ef, B:19:0x0045, B:114:0x02b6, B:117:0x02c7, B:22:0x0050, B:109:0x029d, B:111:0x02a1, B:26:0x005e, B:94:0x0236, B:96:0x023c, B:97:0x0247, B:29:0x0076, B:89:0x0218, B:91:0x021c, B:98:0x0248, B:100:0x0253, B:102:0x025d, B:104:0x0263, B:105:0x0277, B:115:0x02c1, B:130:0x0325, B:131:0x032c, B:32:0x0090, B:86:0x01f6, B:35:0x00a1, B:81:0x01db, B:83:0x01df, B:38:0x00af, B:73:0x01ab, B:75:0x01b1, B:76:0x01bc, B:41:0x00c5, B:68:0x0190, B:70:0x0194, B:77:0x01bd, B:44:0x00d9, B:59:0x0150, B:61:0x0156, B:62:0x0169, B:65:0x0173, B:47:0x00e9, B:55:0x0133, B:50:0x00f7, B:52:0x0112), top: B:142:0x0009 }] */
    /* JADX WARN: Code duplicated, block: B:77:0x01bd A[Catch: all -> 0x001d, CancellationException -> 0x0020, TryCatch #2 {CancellationException -> 0x0020, all -> 0x001d, blocks: (B:6:0x0014, B:129:0x031f, B:13:0x0029, B:126:0x0302, B:16:0x0034, B:121:0x02eb, B:123:0x02ef, B:19:0x0045, B:114:0x02b6, B:117:0x02c7, B:22:0x0050, B:109:0x029d, B:111:0x02a1, B:26:0x005e, B:94:0x0236, B:96:0x023c, B:97:0x0247, B:29:0x0076, B:89:0x0218, B:91:0x021c, B:98:0x0248, B:100:0x0253, B:102:0x025d, B:104:0x0263, B:105:0x0277, B:115:0x02c1, B:130:0x0325, B:131:0x032c, B:32:0x0090, B:86:0x01f6, B:35:0x00a1, B:81:0x01db, B:83:0x01df, B:38:0x00af, B:73:0x01ab, B:75:0x01b1, B:76:0x01bc, B:41:0x00c5, B:68:0x0190, B:70:0x0194, B:77:0x01bd, B:44:0x00d9, B:59:0x0150, B:61:0x0156, B:62:0x0169, B:65:0x0173, B:47:0x00e9, B:55:0x0133, B:50:0x00f7, B:52:0x0112), top: B:142:0x0009 }] */
    /* JADX WARN: Code duplicated, block: B:79:0x01d5  */
    /* JADX WARN: Code duplicated, block: B:80:0x01d7  */
    /* JADX WARN: Code duplicated, block: B:83:0x01df A[Catch: all -> 0x001d, CancellationException -> 0x0020, TryCatch #2 {CancellationException -> 0x0020, all -> 0x001d, blocks: (B:6:0x0014, B:129:0x031f, B:13:0x0029, B:126:0x0302, B:16:0x0034, B:121:0x02eb, B:123:0x02ef, B:19:0x0045, B:114:0x02b6, B:117:0x02c7, B:22:0x0050, B:109:0x029d, B:111:0x02a1, B:26:0x005e, B:94:0x0236, B:96:0x023c, B:97:0x0247, B:29:0x0076, B:89:0x0218, B:91:0x021c, B:98:0x0248, B:100:0x0253, B:102:0x025d, B:104:0x0263, B:105:0x0277, B:115:0x02c1, B:130:0x0325, B:131:0x032c, B:32:0x0090, B:86:0x01f6, B:35:0x00a1, B:81:0x01db, B:83:0x01df, B:38:0x00af, B:73:0x01ab, B:75:0x01b1, B:76:0x01bc, B:41:0x00c5, B:68:0x0190, B:70:0x0194, B:77:0x01bd, B:44:0x00d9, B:59:0x0150, B:61:0x0156, B:62:0x0169, B:65:0x0173, B:47:0x00e9, B:55:0x0133, B:50:0x00f7, B:52:0x0112), top: B:142:0x0009 }] */
    /* JADX WARN: Code duplicated, block: B:85:0x01f4  */
    /* JADX WARN: Code duplicated, block: B:86:0x01f6 A[Catch: all -> 0x001d, CancellationException -> 0x0020, PHI: r0 r1 r3 r6
      0x01f6: PHI (r0v24 com.unity3d.services.core.configuration.Configuration) = 
      (r0v21 com.unity3d.services.core.configuration.Configuration)
      (r0v21 com.unity3d.services.core.configuration.Configuration)
      (r0v26 com.unity3d.services.core.configuration.Configuration)
     binds: [B:82:0x01dd, B:84:0x01f2, B:32:0x0090] A[DONT_GENERATE, DONT_INLINE]
      0x01f6: PHI (r1v16 java.lang.Object) = (r1v12 java.lang.Object), (r1v12 java.lang.Object), (r1v17 java.lang.Object) binds: [B:82:0x01dd, B:84:0x01f2, B:32:0x0090] A[DONT_GENERATE, DONT_INLINE]
      0x01f6: PHI (r3v14 com.unity3d.services.core.domain.task.InitializeSDK) = 
      (r3v10 com.unity3d.services.core.domain.task.InitializeSDK)
      (r3v10 com.unity3d.services.core.domain.task.InitializeSDK)
      (r3v16 com.unity3d.services.core.domain.task.InitializeSDK)
     binds: [B:82:0x01dd, B:84:0x01f2, B:32:0x0090] A[DONT_GENERATE, DONT_INLINE]
      0x01f6: PHI (r6v13 zc.c0) = (r6v11 zc.c0), (r6v11 zc.c0), (r6v15 zc.c0) binds: [B:82:0x01dd, B:84:0x01f2, B:32:0x0090] A[DONT_GENERATE, DONT_INLINE], TryCatch #2 {CancellationException -> 0x0020, all -> 0x001d, blocks: (B:6:0x0014, B:129:0x031f, B:13:0x0029, B:126:0x0302, B:16:0x0034, B:121:0x02eb, B:123:0x02ef, B:19:0x0045, B:114:0x02b6, B:117:0x02c7, B:22:0x0050, B:109:0x029d, B:111:0x02a1, B:26:0x005e, B:94:0x0236, B:96:0x023c, B:97:0x0247, B:29:0x0076, B:89:0x0218, B:91:0x021c, B:98:0x0248, B:100:0x0253, B:102:0x025d, B:104:0x0263, B:105:0x0277, B:115:0x02c1, B:130:0x0325, B:131:0x032c, B:32:0x0090, B:86:0x01f6, B:35:0x00a1, B:81:0x01db, B:83:0x01df, B:38:0x00af, B:73:0x01ab, B:75:0x01b1, B:76:0x01bc, B:41:0x00c5, B:68:0x0190, B:70:0x0194, B:77:0x01bd, B:44:0x00d9, B:59:0x0150, B:61:0x0156, B:62:0x0169, B:65:0x0173, B:47:0x00e9, B:55:0x0133, B:50:0x00f7, B:52:0x0112), top: B:142:0x0009 }] */
    /* JADX WARN: Code duplicated, block: B:88:0x0216  */
    /* JADX WARN: Code duplicated, block: B:91:0x021c A[Catch: all -> 0x001d, CancellationException -> 0x0020, TryCatch #2 {CancellationException -> 0x0020, all -> 0x001d, blocks: (B:6:0x0014, B:129:0x031f, B:13:0x0029, B:126:0x0302, B:16:0x0034, B:121:0x02eb, B:123:0x02ef, B:19:0x0045, B:114:0x02b6, B:117:0x02c7, B:22:0x0050, B:109:0x029d, B:111:0x02a1, B:26:0x005e, B:94:0x0236, B:96:0x023c, B:97:0x0247, B:29:0x0076, B:89:0x0218, B:91:0x021c, B:98:0x0248, B:100:0x0253, B:102:0x025d, B:104:0x0263, B:105:0x0277, B:115:0x02c1, B:130:0x0325, B:131:0x032c, B:32:0x0090, B:86:0x01f6, B:35:0x00a1, B:81:0x01db, B:83:0x01df, B:38:0x00af, B:73:0x01ab, B:75:0x01b1, B:76:0x01bc, B:41:0x00c5, B:68:0x0190, B:70:0x0194, B:77:0x01bd, B:44:0x00d9, B:59:0x0150, B:61:0x0156, B:62:0x0169, B:65:0x0173, B:47:0x00e9, B:55:0x0133, B:50:0x00f7, B:52:0x0112), top: B:142:0x0009 }] */
    /* JADX WARN: Code duplicated, block: B:93:0x0234  */
    /* JADX WARN: Code duplicated, block: B:96:0x023c A[Catch: all -> 0x001d, CancellationException -> 0x0020, TryCatch #2 {CancellationException -> 0x0020, all -> 0x001d, blocks: (B:6:0x0014, B:129:0x031f, B:13:0x0029, B:126:0x0302, B:16:0x0034, B:121:0x02eb, B:123:0x02ef, B:19:0x0045, B:114:0x02b6, B:117:0x02c7, B:22:0x0050, B:109:0x029d, B:111:0x02a1, B:26:0x005e, B:94:0x0236, B:96:0x023c, B:97:0x0247, B:29:0x0076, B:89:0x0218, B:91:0x021c, B:98:0x0248, B:100:0x0253, B:102:0x025d, B:104:0x0263, B:105:0x0277, B:115:0x02c1, B:130:0x0325, B:131:0x032c, B:32:0x0090, B:86:0x01f6, B:35:0x00a1, B:81:0x01db, B:83:0x01df, B:38:0x00af, B:73:0x01ab, B:75:0x01b1, B:76:0x01bc, B:41:0x00c5, B:68:0x0190, B:70:0x0194, B:77:0x01bd, B:44:0x00d9, B:59:0x0150, B:61:0x0156, B:62:0x0169, B:65:0x0173, B:47:0x00e9, B:55:0x0133, B:50:0x00f7, B:52:0x0112), top: B:142:0x0009 }] */
    /* JADX WARN: Code duplicated, block: B:98:0x0248 A[Catch: all -> 0x001d, CancellationException -> 0x0020, TryCatch #2 {CancellationException -> 0x0020, all -> 0x001d, blocks: (B:6:0x0014, B:129:0x031f, B:13:0x0029, B:126:0x0302, B:16:0x0034, B:121:0x02eb, B:123:0x02ef, B:19:0x0045, B:114:0x02b6, B:117:0x02c7, B:22:0x0050, B:109:0x029d, B:111:0x02a1, B:26:0x005e, B:94:0x0236, B:96:0x023c, B:97:0x0247, B:29:0x0076, B:89:0x0218, B:91:0x021c, B:98:0x0248, B:100:0x0253, B:102:0x025d, B:104:0x0263, B:105:0x0277, B:115:0x02c1, B:130:0x0325, B:131:0x032c, B:32:0x0090, B:86:0x01f6, B:35:0x00a1, B:81:0x01db, B:83:0x01df, B:38:0x00af, B:73:0x01ab, B:75:0x01b1, B:76:0x01bc, B:41:0x00c5, B:68:0x0190, B:70:0x0194, B:77:0x01bd, B:44:0x00d9, B:59:0x0150, B:61:0x0156, B:62:0x0169, B:65:0x0173, B:47:0x00e9, B:55:0x0133, B:50:0x00f7, B:52:0x0112), top: B:142:0x0009 }] */
    /* JADX WARN: Code restructure failed: missing block: B:127:0x031c, code lost:
    
        if (r12 == r5) goto L128;
     */
    /* JADX WARN: Instruction removed from duplicated block: B:61:0x0156, please report this as an issue */
    @Override // ic.a
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r12) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 876
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.unity3d.services.core.domain.task.InitializeSDK$doWork$2.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
