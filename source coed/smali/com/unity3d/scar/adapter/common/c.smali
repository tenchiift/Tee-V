###### Class com.unity3d.scar.adapter.common.c (com.unity3d.scar.adapter.common.c)
.class public final enum Lcom/unity3d/scar/adapter/common/c;
.super Ljava/lang/Enum;


# static fields
.field public static final enum A:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum B:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum C:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum D:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum E:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum F:Lcom/unity3d/scar/adapter/common/c;

.field public static final synthetic G:[Lcom/unity3d/scar/adapter/common/c;

.field public static final enum a:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum b:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum c:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum d:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum e:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum f:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum g:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum h:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum i:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum j:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum k:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum l:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum m:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum n:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum o:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum p:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum q:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum r:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum s:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum t:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum u:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum v:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum w:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum x:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum y:Lcom/unity3d/scar/adapter/common/c;

.field public static final enum z:Lcom/unity3d/scar/adapter/common/c;


# direct methods
.method static constructor <clinit>()V
    .registers 57

    new-instance v0, Lcom/unity3d/scar/adapter/common/c;

    const-string v1, "SCAR_PRESENT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/unity3d/scar/adapter/common/c;->a:Lcom/unity3d/scar/adapter/common/c;

    new-instance v1, Lcom/unity3d/scar/adapter/common/c;

    const-string v3, "SCAR_NOT_PRESENT"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/unity3d/scar/adapter/common/c;->b:Lcom/unity3d/scar/adapter/common/c;

    new-instance v3, Lcom/unity3d/scar/adapter/common/c;

    const-string v5, "ALREADY_INITIALIZED"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/unity3d/scar/adapter/common/c;->c:Lcom/unity3d/scar/adapter/common/c;

    new-instance v5, Lcom/unity3d/scar/adapter/common/c;

    const-string v7, "INIT_SUCCESS"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/unity3d/scar/adapter/common/c;->d:Lcom/unity3d/scar/adapter/common/c;

    new-instance v7, Lcom/unity3d/scar/adapter/common/c;

    const-string v9, "INIT_ERROR"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/unity3d/scar/adapter/common/c;->e:Lcom/unity3d/scar/adapter/common/c;

    new-instance v9, Lcom/unity3d/scar/adapter/common/c;

    const-string v11, "VERSION"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/unity3d/scar/adapter/common/c;->f:Lcom/unity3d/scar/adapter/common/c;

    new-instance v11, Lcom/unity3d/scar/adapter/common/c;

    const-string v13, "SCAR_UNSUPPORTED"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/unity3d/scar/adapter/common/c;->g:Lcom/unity3d/scar/adapter/common/c;

    new-instance v13, Lcom/unity3d/scar/adapter/common/c;

    const-string v15, "SIGNALS"

    const/16 v16, 0x0

    const/4 v2, 0x7

    invoke-direct {v13, v15, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/unity3d/scar/adapter/common/c;->h:Lcom/unity3d/scar/adapter/common/c;

    new-instance v15, Lcom/unity3d/scar/adapter/common/c;

    const/16 v17, 0x7

    const-string v2, "SIGNALS_ERROR"

    const/16 v18, 0x1

    const/16 v4, 0x8

    invoke-direct {v15, v2, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lcom/unity3d/scar/adapter/common/c;->i:Lcom/unity3d/scar/adapter/common/c;

    new-instance v2, Lcom/unity3d/scar/adapter/common/c;

    const/16 v19, 0x8

    const-string v4, "INTERNAL_SIGNALS_ERROR"

    const/16 v20, 0x2

    const/16 v6, 0x9

    invoke-direct {v2, v4, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/unity3d/scar/adapter/common/c;->j:Lcom/unity3d/scar/adapter/common/c;

    new-instance v4, Lcom/unity3d/scar/adapter/common/c;

    const/16 v21, 0x9

    const-string v6, "AD_LOADED"

    const/16 v22, 0x3

    const/16 v8, 0xa

    invoke-direct {v4, v6, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/unity3d/scar/adapter/common/c;->k:Lcom/unity3d/scar/adapter/common/c;

    new-instance v6, Lcom/unity3d/scar/adapter/common/c;

    const/16 v23, 0xa

    const-string v8, "INTERSTITIAL_IMPRESSION_RECORDED"

    const/16 v24, 0x4

    const/16 v10, 0xb

    invoke-direct {v6, v8, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcom/unity3d/scar/adapter/common/c;->l:Lcom/unity3d/scar/adapter/common/c;

    new-instance v8, Lcom/unity3d/scar/adapter/common/c;

    const/16 v25, 0xb

    const-string v10, "REWARDED_IMPRESSION_RECORDED"

    const/16 v26, 0x5

    const/16 v12, 0xc

    invoke-direct {v8, v10, v12}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lcom/unity3d/scar/adapter/common/c;->m:Lcom/unity3d/scar/adapter/common/c;

    new-instance v10, Lcom/unity3d/scar/adapter/common/c;

    const/16 v27, 0xc

    const-string v12, "INTERNAL_LOAD_ERROR"

    const/16 v28, 0x6

    const/16 v14, 0xd

    invoke-direct {v10, v12, v14}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v10, Lcom/unity3d/scar/adapter/common/c;->n:Lcom/unity3d/scar/adapter/common/c;

    new-instance v12, Lcom/unity3d/scar/adapter/common/c;

    const/16 v29, 0xd

    const-string v14, "QUERY_NOT_FOUND_ERROR"

    move-object/from16 v30, v0

    const/16 v0, 0xe

    invoke-direct {v12, v14, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v14, Lcom/unity3d/scar/adapter/common/c;

    const/16 v31, 0xe

    const-string v0, "LOAD_ERROR"

    move-object/from16 v32, v1

    const/16 v1, 0xf

    invoke-direct {v14, v0, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v14, Lcom/unity3d/scar/adapter/common/c;->o:Lcom/unity3d/scar/adapter/common/c;

    new-instance v0, Lcom/unity3d/scar/adapter/common/c;

    const/16 v33, 0xf

    const-string v1, "NO_AD_ERROR"

    move-object/from16 v34, v2

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/unity3d/scar/adapter/common/c;->p:Lcom/unity3d/scar/adapter/common/c;

    new-instance v1, Lcom/unity3d/scar/adapter/common/c;

    const/16 v35, 0x10

    const-string v2, "AD_STARTED"

    move-object/from16 v36, v0

    const/16 v0, 0x11

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/unity3d/scar/adapter/common/c;->q:Lcom/unity3d/scar/adapter/common/c;

    new-instance v2, Lcom/unity3d/scar/adapter/common/c;

    const/16 v37, 0x11

    const-string v0, "INTERNAL_SHOW_ERROR"

    move-object/from16 v38, v1

    const/16 v1, 0x12

    invoke-direct {v2, v0, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/unity3d/scar/adapter/common/c;->r:Lcom/unity3d/scar/adapter/common/c;

    new-instance v0, Lcom/unity3d/scar/adapter/common/c;

    const/16 v39, 0x12

    const-string v1, "AD_NOT_LOADED_ERROR"

    move-object/from16 v40, v2

    const/16 v2, 0x13

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/unity3d/scar/adapter/common/c;->s:Lcom/unity3d/scar/adapter/common/c;

    new-instance v1, Lcom/unity3d/scar/adapter/common/c;

    const/16 v41, 0x13

    const-string v2, "REWARDED_SHOW_ERROR"

    move-object/from16 v42, v0

    const/16 v0, 0x14

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/unity3d/scar/adapter/common/c;->t:Lcom/unity3d/scar/adapter/common/c;

    new-instance v2, Lcom/unity3d/scar/adapter/common/c;

    const/16 v43, 0x14

    const-string v0, "INTERSTITIAL_SHOW_ERROR"

    move-object/from16 v44, v1

    const/16 v1, 0x15

    invoke-direct {v2, v0, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/unity3d/scar/adapter/common/c;->u:Lcom/unity3d/scar/adapter/common/c;

    new-instance v0, Lcom/unity3d/scar/adapter/common/c;

    const/16 v45, 0x15

    const-string v1, "FIRST_QUARTILE"

    move-object/from16 v46, v2

    const/16 v2, 0x16

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/unity3d/scar/adapter/common/c;->v:Lcom/unity3d/scar/adapter/common/c;

    new-instance v1, Lcom/unity3d/scar/adapter/common/c;

    const-string v2, "MIDPOINT"

    move-object/from16 v47, v0

    const/16 v0, 0x17

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/unity3d/scar/adapter/common/c;->w:Lcom/unity3d/scar/adapter/common/c;

    new-instance v0, Lcom/unity3d/scar/adapter/common/c;

    const-string v2, "THIRD_QUARTILE"

    move-object/from16 v48, v1

    const/16 v1, 0x18

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/unity3d/scar/adapter/common/c;->x:Lcom/unity3d/scar/adapter/common/c;

    new-instance v1, Lcom/unity3d/scar/adapter/common/c;

    const-string v2, "LAST_QUARTILE"

    move-object/from16 v49, v0

    const/16 v0, 0x19

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/unity3d/scar/adapter/common/c;->y:Lcom/unity3d/scar/adapter/common/c;

    new-instance v0, Lcom/unity3d/scar/adapter/common/c;

    const-string v2, "AD_EARNED_REWARD"

    move-object/from16 v50, v1

    const/16 v1, 0x1a

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/unity3d/scar/adapter/common/c;->z:Lcom/unity3d/scar/adapter/common/c;

    new-instance v1, Lcom/unity3d/scar/adapter/common/c;

    const-string v2, "AD_CLICKED"

    move-object/from16 v51, v0

    const/16 v0, 0x1b

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/unity3d/scar/adapter/common/c;->A:Lcom/unity3d/scar/adapter/common/c;

    new-instance v0, Lcom/unity3d/scar/adapter/common/c;

    const-string v2, "AD_SKIPPED"

    move-object/from16 v52, v1

    const/16 v1, 0x1c

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/unity3d/scar/adapter/common/c;->B:Lcom/unity3d/scar/adapter/common/c;

    new-instance v1, Lcom/unity3d/scar/adapter/common/c;

    const-string v2, "AD_LEFT_APPLICATION"

    move-object/from16 v53, v0

    const/16 v0, 0x1d

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/unity3d/scar/adapter/common/c;->C:Lcom/unity3d/scar/adapter/common/c;

    new-instance v0, Lcom/unity3d/scar/adapter/common/c;

    const-string v2, "AD_CLOSED"

    move-object/from16 v54, v1

    const/16 v1, 0x1e

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/unity3d/scar/adapter/common/c;->D:Lcom/unity3d/scar/adapter/common/c;

    new-instance v1, Lcom/unity3d/scar/adapter/common/c;

    const-string v2, "METHOD_ERROR"

    move-object/from16 v55, v0

    const/16 v0, 0x1f

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/unity3d/scar/adapter/common/c;->E:Lcom/unity3d/scar/adapter/common/c;

    new-instance v0, Lcom/unity3d/scar/adapter/common/c;

    const-string v2, "BANNER"

    move-object/from16 v56, v1

    const/16 v1, 0x20

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/unity3d/scar/adapter/common/c;->F:Lcom/unity3d/scar/adapter/common/c;

    const/16 v1, 0x21

    new-array v1, v1, [Lcom/unity3d/scar/adapter/common/c;

    aput-object v30, v1, v16

    aput-object v32, v1, v18

    aput-object v3, v1, v20

    aput-object v5, v1, v22

    aput-object v7, v1, v24

    aput-object v9, v1, v26

    aput-object v11, v1, v28

    aput-object v13, v1, v17

    aput-object v15, v1, v19

    aput-object v34, v1, v21

    aput-object v4, v1, v23

    aput-object v6, v1, v25

    aput-object v8, v1, v27

    aput-object v10, v1, v29

    aput-object v12, v1, v31

    aput-object v14, v1, v33

    aput-object v36, v1, v35

    aput-object v38, v1, v37

    aput-object v40, v1, v39

    aput-object v42, v1, v41

    aput-object v44, v1, v43

    aput-object v46, v1, v45

    const/16 v2, 0x16

    aput-object v47, v1, v2

    const/16 v2, 0x17

    aput-object v48, v1, v2

    const/16 v2, 0x18

    aput-object v49, v1, v2

    const/16 v2, 0x19

    aput-object v50, v1, v2

    const/16 v2, 0x1a

    aput-object v51, v1, v2

    const/16 v2, 0x1b

    aput-object v52, v1, v2

    const/16 v2, 0x1c

    aput-object v53, v1, v2

    const/16 v2, 0x1d

    aput-object v54, v1, v2

    const/16 v2, 0x1e

    aput-object v55, v1, v2

    const/16 v2, 0x1f

    aput-object v56, v1, v2

    const/16 v2, 0x20

    aput-object v0, v1, v2

    sput-object v1, Lcom/unity3d/scar/adapter/common/c;->G:[Lcom/unity3d/scar/adapter/common/c;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/unity3d/scar/adapter/common/c;
    .registers 2

    const-class v0, Lcom/unity3d/scar/adapter/common/c;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/unity3d/scar/adapter/common/c;

    return-object p0
.end method

.method public static values()[Lcom/unity3d/scar/adapter/common/c;
    .registers 1

    sget-object v0, Lcom/unity3d/scar/adapter/common/c;->G:[Lcom/unity3d/scar/adapter/common/c;

    invoke-virtual {v0}, [Lcom/unity3d/scar/adapter/common/c;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/unity3d/scar/adapter/common/c;

    return-object v0
.end method
