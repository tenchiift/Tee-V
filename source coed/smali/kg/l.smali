###### Class kg.l (kg.l)
.class public final Lkg/l;
.super Lkg/z0;


# direct methods
.method public constructor <init>()V
    .registers 32

    new-instance v2, Lah/c4;

    const/16 v0, 0xa

    invoke-direct {v2, v0}, Lah/c4;-><init>(I)V

    new-instance v5, Lah/d4;

    const/16 v0, 0xc

    invoke-direct {v5, v0}, Lah/d4;-><init>(I)V

    new-instance v6, Lkg/z0;

    new-instance v8, Lah/v4;

    const/16 v0, 0xb

    invoke-direct {v8, v0}, Lah/v4;-><init>(I)V

    sget-object v14, Lkg/g3;->s0:Lkg/g3;

    new-instance v1, Lah/m5;

    invoke-direct {v1, v0}, Lah/m5;-><init>(I)V

    const/16 v28, 0x0

    const v29, 0x7fbf7d

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v21, v1

    invoke-direct/range {v6 .. v29}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    new-instance v7, Lkg/z0;

    new-instance v9, Lah/g4;

    const/16 v0, 0xd

    invoke-direct {v9, v0}, Lah/g4;-><init>(I)V

    sget-object v15, Lkg/g3;->r0:Lkg/g3;

    new-instance v1, Lah/n5;

    invoke-direct {v1, v0}, Lah/n5;-><init>(I)V

    const/16 v29, 0x0

    const v30, 0x7fbf7d

    const/4 v8, 0x0

    const/4 v14, 0x0

    const/16 v21, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v22, v1

    invoke-direct/range {v7 .. v30}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    const/4 v0, 0x2

    new-array v0, v0, [Lkg/z0;

    const/4 v1, 0x0

    aput-object v6, v0, v1

    const/4 v1, 0x1

    aput-object v7, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v14

    const/16 v22, 0x0

    const v23, 0x7fdfed

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v23}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    return-void
.end method
