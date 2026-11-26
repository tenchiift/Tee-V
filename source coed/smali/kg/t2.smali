###### Class kg.t2 (kg.t2)
.class public final Lkg/t2;
.super Lkg/z0;


# direct methods
.method public synthetic constructor <init>(Lpc/l;)V
    .registers 4

    new-instance v0, Lah/v4;

    const/16 v1, 0xe

    invoke-direct {v0, v1}, Lah/v4;-><init>(I)V

    invoke-direct {p0, p1, v0}, Lkg/t2;-><init>(Lpc/l;Lpc/l;)V

    return-void
.end method

.method public constructor <init>(Lpc/l;Lpc/l;)V
    .registers 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Lkg/k;",
            "Ljava/lang/String;",
            ">;",
            "Lpc/l<",
            "-",
            "Lkg/k;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    const/16 v22, 0x0

    const v23, 0x7feffc

    const/4 v1, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v13, p2

    invoke-direct/range {v0 .. v23}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    return-void
.end method
