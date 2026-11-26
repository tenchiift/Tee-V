###### Class oe.b (oe.b)
.class public final enum Loe/b;
.super Ljava/lang/Enum;


# static fields
.field public static final enum A:Loe/b;

.field public static final enum B:Loe/b;

.field public static final enum C:Loe/b;

.field public static final enum D:Loe/b;

.field public static final enum E:Loe/b;

.field public static final enum F:Loe/b;

.field public static final enum G:Loe/b;

.field public static final enum H:Loe/b;

.field public static final enum I:Loe/b;

.field public static final enum J:Loe/b;

.field public static final enum K:Loe/b;

.field public static final L:[Loe/b;

.field public static final synthetic M:[Loe/b;

.field public static final enum b:Loe/b;

.field public static final enum c:Loe/b;

.field public static final enum d:Loe/b;

.field public static final enum e:Loe/b;

.field public static final enum f:Loe/b;

.field public static final enum g:Loe/b;

.field public static final enum h:Loe/b;

.field public static final enum i:Loe/b;

.field public static final enum j:Loe/b;

.field public static final enum k:Loe/b;

.field public static final enum l:Loe/b;

.field public static final enum m:Loe/b;

.field public static final enum n:Loe/b;

.field public static final enum o:Loe/b;

.field public static final enum p:Loe/b;

.field public static final enum q:Loe/b;

.field public static final enum r:Loe/b;

.field public static final enum s:Loe/b;

.field public static final enum t:Loe/b;

.field public static final enum u:Loe/b;

.field public static final enum v:Loe/b;

.field public static final enum w:Loe/b;

.field public static final enum x:Loe/b;

.field public static final enum y:Loe/b;

.field public static final enum z:Loe/b;


# instance fields
.field public final a:Lpe/a;


# direct methods
.method static constructor <clinit>()V
    .registers 61

    new-instance v0, Loe/b;

    const-string v1, "POSFIXINT"

    const/4 v2, 0x0

    sget-object v3, Lpe/a;->c:Lpe/a;

    invoke-direct {v0, v1, v2, v3}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v0, Loe/b;->b:Loe/b;

    new-instance v1, Loe/b;

    const-string v4, "FIXMAP"

    const/4 v5, 0x1

    sget-object v6, Lpe/a;->h:Lpe/a;

    invoke-direct {v1, v4, v5, v6}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v1, Loe/b;->c:Loe/b;

    new-instance v4, Loe/b;

    const-string v7, "FIXARRAY"

    const/4 v8, 0x2

    sget-object v9, Lpe/a;->g:Lpe/a;

    invoke-direct {v4, v7, v8, v9}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v4, Loe/b;->d:Loe/b;

    new-instance v7, Loe/b;

    const-string v10, "FIXSTR"

    const/4 v11, 0x3

    sget-object v12, Lpe/a;->e:Lpe/a;

    invoke-direct {v7, v10, v11, v12}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v7, Loe/b;->e:Loe/b;

    new-instance v10, Loe/b;

    sget-object v13, Lpe/a;->a:Lpe/a;

    const-string v14, "NIL"

    const/4 v15, 0x4

    invoke-direct {v10, v14, v15, v13}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v10, Loe/b;->f:Loe/b;

    new-instance v13, Loe/b;

    const/4 v14, 0x0

    const/16 v16, 0x0

    const-string v2, "NEVER_USED"

    const/16 v17, 0x1

    const/4 v5, 0x5

    invoke-direct {v13, v2, v5, v14}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v13, Loe/b;->g:Loe/b;

    new-instance v2, Loe/b;

    sget-object v14, Lpe/a;->b:Lpe/a;

    const/16 v18, 0x5

    const-string v5, "BOOLEAN"

    const/16 v19, 0x2

    const/4 v8, 0x6

    invoke-direct {v2, v5, v8, v14}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v2, Loe/b;->h:Loe/b;

    new-instance v5, Loe/b;

    const-string v14, "BIN8"

    const/16 v20, 0x6

    const/4 v8, 0x7

    const/16 v21, 0x3

    sget-object v11, Lpe/a;->f:Lpe/a;

    invoke-direct {v5, v14, v8, v11}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v5, Loe/b;->i:Loe/b;

    new-instance v14, Loe/b;

    const/16 v22, 0x7

    const-string v8, "BIN16"

    const/16 v23, 0x4

    const/16 v15, 0x8

    invoke-direct {v14, v8, v15, v11}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v14, Loe/b;->j:Loe/b;

    new-instance v8, Loe/b;

    const/16 v24, 0x8

    const-string v15, "BIN32"

    move-object/from16 v25, v0

    const/16 v0, 0x9

    invoke-direct {v8, v15, v0, v11}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v8, Loe/b;->k:Loe/b;

    new-instance v11, Loe/b;

    const-string v15, "EXT8"

    const/16 v26, 0x9

    const/16 v0, 0xa

    move-object/from16 v27, v1

    sget-object v1, Lpe/a;->i:Lpe/a;

    invoke-direct {v11, v15, v0, v1}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v11, Loe/b;->l:Loe/b;

    new-instance v15, Loe/b;

    const/16 v28, 0xa

    const-string v0, "EXT16"

    move-object/from16 v29, v2

    const/16 v2, 0xb

    invoke-direct {v15, v0, v2, v1}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v15, Loe/b;->m:Loe/b;

    new-instance v0, Loe/b;

    const/16 v30, 0xb

    const-string v2, "EXT32"

    move-object/from16 v31, v4

    const/16 v4, 0xc

    invoke-direct {v0, v2, v4, v1}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v0, Loe/b;->n:Loe/b;

    new-instance v2, Loe/b;

    const/16 v32, 0xc

    const-string v4, "FLOAT32"

    move-object/from16 v33, v0

    const/16 v0, 0xd

    move-object/from16 v34, v5

    sget-object v5, Lpe/a;->d:Lpe/a;

    invoke-direct {v2, v4, v0, v5}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v2, Loe/b;->o:Loe/b;

    new-instance v4, Loe/b;

    const/16 v35, 0xd

    const-string v0, "FLOAT64"

    move-object/from16 v36, v2

    const/16 v2, 0xe

    invoke-direct {v4, v0, v2, v5}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v4, Loe/b;->p:Loe/b;

    new-instance v0, Loe/b;

    const-string v5, "UINT8"

    const/16 v37, 0xe

    const/16 v2, 0xf

    invoke-direct {v0, v5, v2, v3}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v0, Loe/b;->q:Loe/b;

    new-instance v5, Loe/b;

    const/16 v38, 0xf

    const-string v2, "UINT16"

    move-object/from16 v39, v0

    const/16 v0, 0x10

    invoke-direct {v5, v2, v0, v3}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v5, Loe/b;->r:Loe/b;

    new-instance v2, Loe/b;

    const/16 v40, 0x10

    const-string v0, "UINT32"

    move-object/from16 v41, v4

    const/16 v4, 0x11

    invoke-direct {v2, v0, v4, v3}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v2, Loe/b;->s:Loe/b;

    new-instance v0, Loe/b;

    const/16 v42, 0x11

    const-string v4, "UINT64"

    move-object/from16 v43, v2

    const/16 v2, 0x12

    invoke-direct {v0, v4, v2, v3}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v0, Loe/b;->t:Loe/b;

    new-instance v4, Loe/b;

    const/16 v44, 0x12

    const-string v2, "INT8"

    move-object/from16 v45, v0

    const/16 v0, 0x13

    invoke-direct {v4, v2, v0, v3}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v4, Loe/b;->u:Loe/b;

    new-instance v2, Loe/b;

    const/16 v46, 0x13

    const-string v0, "INT16"

    move-object/from16 v47, v4

    const/16 v4, 0x14

    invoke-direct {v2, v0, v4, v3}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v2, Loe/b;->v:Loe/b;

    new-instance v0, Loe/b;

    const/16 v48, 0x14

    const-string v4, "INT32"

    move-object/from16 v49, v2

    const/16 v2, 0x15

    invoke-direct {v0, v4, v2, v3}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v0, Loe/b;->w:Loe/b;

    new-instance v4, Loe/b;

    const/16 v50, 0x15

    const-string v2, "INT64"

    move-object/from16 v51, v0

    const/16 v0, 0x16

    invoke-direct {v4, v2, v0, v3}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v4, Loe/b;->x:Loe/b;

    new-instance v0, Loe/b;

    const-string v2, "FIXEXT1"

    move-object/from16 v52, v4

    const/16 v4, 0x17

    invoke-direct {v0, v2, v4, v1}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v0, Loe/b;->y:Loe/b;

    new-instance v2, Loe/b;

    const-string v4, "FIXEXT2"

    move-object/from16 v53, v0

    const/16 v0, 0x18

    invoke-direct {v2, v4, v0, v1}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v2, Loe/b;->z:Loe/b;

    new-instance v0, Loe/b;

    const-string v4, "FIXEXT4"

    move-object/from16 v54, v2

    const/16 v2, 0x19

    invoke-direct {v0, v4, v2, v1}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v0, Loe/b;->A:Loe/b;

    new-instance v2, Loe/b;

    const-string v4, "FIXEXT8"

    move-object/from16 v55, v0

    const/16 v0, 0x1a

    invoke-direct {v2, v4, v0, v1}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v2, Loe/b;->B:Loe/b;

    new-instance v0, Loe/b;

    const-string v4, "FIXEXT16"

    move-object/from16 v56, v2

    const/16 v2, 0x1b

    invoke-direct {v0, v4, v2, v1}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v0, Loe/b;->C:Loe/b;

    new-instance v1, Loe/b;

    const-string v2, "STR8"

    const/16 v4, 0x1c

    invoke-direct {v1, v2, v4, v12}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v1, Loe/b;->D:Loe/b;

    new-instance v2, Loe/b;

    const-string v4, "STR16"

    move-object/from16 v57, v0

    const/16 v0, 0x1d

    invoke-direct {v2, v4, v0, v12}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v2, Loe/b;->E:Loe/b;

    new-instance v0, Loe/b;

    const-string v4, "STR32"

    move-object/from16 v58, v1

    const/16 v1, 0x1e

    invoke-direct {v0, v4, v1, v12}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v0, Loe/b;->F:Loe/b;

    new-instance v1, Loe/b;

    const-string v4, "ARRAY16"

    const/16 v12, 0x1f

    invoke-direct {v1, v4, v12, v9}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v1, Loe/b;->G:Loe/b;

    new-instance v4, Loe/b;

    const-string v12, "ARRAY32"

    move-object/from16 v59, v0

    const/16 v0, 0x20

    invoke-direct {v4, v12, v0, v9}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v4, Loe/b;->H:Loe/b;

    new-instance v0, Loe/b;

    const-string v9, "MAP16"

    const/16 v12, 0x21

    invoke-direct {v0, v9, v12, v6}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v0, Loe/b;->I:Loe/b;

    new-instance v9, Loe/b;

    const-string v12, "MAP32"

    move-object/from16 v60, v0

    const/16 v0, 0x22

    invoke-direct {v9, v12, v0, v6}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v9, Loe/b;->J:Loe/b;

    new-instance v0, Loe/b;

    const-string v6, "NEGFIXINT"

    const/16 v12, 0x23

    invoke-direct {v0, v6, v12, v3}, Loe/b;-><init>(Ljava/lang/String;ILpe/a;)V

    sput-object v0, Loe/b;->K:Loe/b;

    const/16 v3, 0x24

    new-array v3, v3, [Loe/b;

    aput-object v25, v3, v16

    aput-object v27, v3, v17

    aput-object v31, v3, v19

    aput-object v7, v3, v21

    aput-object v10, v3, v23

    aput-object v13, v3, v18

    aput-object v29, v3, v20

    aput-object v34, v3, v22

    aput-object v14, v3, v24

    aput-object v8, v3, v26

    aput-object v11, v3, v28

    aput-object v15, v3, v30

    aput-object v33, v3, v32

    aput-object v36, v3, v35

    aput-object v41, v3, v37

    aput-object v39, v3, v38

    aput-object v5, v3, v40

    aput-object v43, v3, v42

    aput-object v45, v3, v44

    aput-object v47, v3, v46

    aput-object v49, v3, v48

    aput-object v51, v3, v50

    const/16 v5, 0x16

    aput-object v52, v3, v5

    const/16 v5, 0x17

    aput-object v53, v3, v5

    const/16 v5, 0x18

    aput-object v54, v3, v5

    const/16 v5, 0x19

    aput-object v55, v3, v5

    const/16 v5, 0x1a

    aput-object v56, v3, v5

    const/16 v5, 0x1b

    aput-object v57, v3, v5

    const/16 v5, 0x1c

    aput-object v58, v3, v5

    const/16 v5, 0x1d

    aput-object v2, v3, v5

    const/16 v2, 0x1e

    aput-object v59, v3, v2

    const/16 v2, 0x1f

    aput-object v1, v3, v2

    const/16 v1, 0x20

    aput-object v4, v3, v1

    const/16 v1, 0x21

    aput-object v60, v3, v1

    const/16 v1, 0x22

    aput-object v9, v3, v1

    const/16 v1, 0x23

    aput-object v0, v3, v1

    sput-object v3, Loe/b;->M:[Loe/b;

    const/16 v0, 0x100

    new-array v0, v0, [Loe/b;

    sput-object v0, Loe/b;->L:[Loe/b;

    const/4 v2, 0x0

    :goto_262
    const/16 v0, 0xff

    if-gt v2, v0, :cond_2ff

    int-to-byte v0, v2

    and-int/lit8 v1, v0, -0x80

    if-nez v1, :cond_26f

    sget-object v0, Loe/b;->b:Loe/b;

    goto/16 :goto_2f7

    :cond_26f
    and-int/lit8 v1, v0, -0x20

    const/16 v3, -0x20

    if-ne v1, v3, :cond_279

    sget-object v0, Loe/b;->K:Loe/b;

    goto/16 :goto_2f7

    :cond_279
    const/16 v3, -0x60

    if-ne v1, v3, :cond_281

    sget-object v0, Loe/b;->e:Loe/b;

    goto/16 :goto_2f7

    :cond_281
    and-int/lit8 v1, v0, -0x10

    const/16 v3, -0x70

    if-ne v1, v3, :cond_28b

    sget-object v0, Loe/b;->d:Loe/b;

    goto/16 :goto_2f7

    :cond_28b
    const/16 v3, -0x80

    if-ne v1, v3, :cond_293

    sget-object v0, Loe/b;->c:Loe/b;

    goto/16 :goto_2f7

    :cond_293
    packed-switch v0, :pswitch_data_300

    :pswitch_296
    sget-object v0, Loe/b;->g:Loe/b;

    goto/16 :goto_2f7

    :pswitch_29a
    sget-object v0, Loe/b;->J:Loe/b;

    goto/16 :goto_2f7

    :pswitch_29e
    sget-object v0, Loe/b;->I:Loe/b;

    goto/16 :goto_2f7

    :pswitch_2a2
    sget-object v0, Loe/b;->H:Loe/b;

    goto/16 :goto_2f7

    :pswitch_2a6
    sget-object v0, Loe/b;->G:Loe/b;

    goto/16 :goto_2f7

    :pswitch_2aa
    sget-object v0, Loe/b;->F:Loe/b;

    goto :goto_2f7

    :pswitch_2ad
    sget-object v0, Loe/b;->E:Loe/b;

    goto :goto_2f7

    :pswitch_2b0
    sget-object v0, Loe/b;->D:Loe/b;

    goto :goto_2f7

    :pswitch_2b3
    sget-object v0, Loe/b;->C:Loe/b;

    goto :goto_2f7

    :pswitch_2b6
    sget-object v0, Loe/b;->B:Loe/b;

    goto :goto_2f7

    :pswitch_2b9
    sget-object v0, Loe/b;->A:Loe/b;

    goto :goto_2f7

    :pswitch_2bc
    sget-object v0, Loe/b;->z:Loe/b;

    goto :goto_2f7

    :pswitch_2bf
    sget-object v0, Loe/b;->y:Loe/b;

    goto :goto_2f7

    :pswitch_2c2
    sget-object v0, Loe/b;->x:Loe/b;

    goto :goto_2f7

    :pswitch_2c5
    sget-object v0, Loe/b;->w:Loe/b;

    goto :goto_2f7

    :pswitch_2c8
    sget-object v0, Loe/b;->v:Loe/b;

    goto :goto_2f7

    :pswitch_2cb
    sget-object v0, Loe/b;->u:Loe/b;

    goto :goto_2f7

    :pswitch_2ce
    sget-object v0, Loe/b;->t:Loe/b;

    goto :goto_2f7

    :pswitch_2d1
    sget-object v0, Loe/b;->s:Loe/b;

    goto :goto_2f7

    :pswitch_2d4
    sget-object v0, Loe/b;->r:Loe/b;

    goto :goto_2f7

    :pswitch_2d7
    sget-object v0, Loe/b;->q:Loe/b;

    goto :goto_2f7

    :pswitch_2da
    sget-object v0, Loe/b;->p:Loe/b;

    goto :goto_2f7

    :pswitch_2dd
    sget-object v0, Loe/b;->o:Loe/b;

    goto :goto_2f7

    :pswitch_2e0
    sget-object v0, Loe/b;->n:Loe/b;

    goto :goto_2f7

    :pswitch_2e3
    sget-object v0, Loe/b;->m:Loe/b;

    goto :goto_2f7

    :pswitch_2e6
    sget-object v0, Loe/b;->l:Loe/b;

    goto :goto_2f7

    :pswitch_2e9
    sget-object v0, Loe/b;->k:Loe/b;

    goto :goto_2f7

    :pswitch_2ec
    sget-object v0, Loe/b;->j:Loe/b;

    goto :goto_2f7

    :pswitch_2ef
    sget-object v0, Loe/b;->i:Loe/b;

    goto :goto_2f7

    :pswitch_2f2
    sget-object v0, Loe/b;->h:Loe/b;

    goto :goto_2f7

    :pswitch_2f5
    sget-object v0, Loe/b;->f:Loe/b;

    :goto_2f7
    sget-object v1, Loe/b;->L:[Loe/b;

    aput-object v0, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_262

    :cond_2ff
    return-void

    :pswitch_data_300
    .packed-switch -0x40
        :pswitch_2f5
        :pswitch_296
        :pswitch_2f2
        :pswitch_2f2
        :pswitch_2ef
        :pswitch_2ec
        :pswitch_2e9
        :pswitch_2e6
        :pswitch_2e3
        :pswitch_2e0
        :pswitch_2dd
        :pswitch_2da
        :pswitch_2d7
        :pswitch_2d4
        :pswitch_2d1
        :pswitch_2ce
        :pswitch_2cb
        :pswitch_2c8
        :pswitch_2c5
        :pswitch_2c2
        :pswitch_2bf
        :pswitch_2bc
        :pswitch_2b9
        :pswitch_2b6
        :pswitch_2b3
        :pswitch_2b0
        :pswitch_2ad
        :pswitch_2aa
        :pswitch_2a6
        :pswitch_2a2
        :pswitch_29e
        :pswitch_29a
    .end packed-switch
.end method

.method public constructor <init>(Ljava/lang/String;ILpe/a;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpe/a;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Loe/b;->a:Lpe/a;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Loe/b;
    .registers 2

    const-class v0, Loe/b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Loe/b;

    return-object p0
.end method

.method public static values()[Loe/b;
    .registers 1

    sget-object v0, Loe/b;->M:[Loe/b;

    invoke-virtual {v0}, [Loe/b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Loe/b;

    return-object v0
.end method
