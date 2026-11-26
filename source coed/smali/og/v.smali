###### Class og.v (og.v)
.class public final Log/v;
.super Ljava/lang/Object;


# static fields
.field public static final p:Log/v$a;

.field public static q:Lag/d;

.field public static final r:Lcc/n;

.field public static final s:Lcc/n;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:I

.field public final d:I

.field public final e:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Log/a0$a;",
            "Log/m;",
            ">;"
        }
    .end annotation
.end field

.field public final f:I

.field public final g:[Ljava/lang/String;

.field public final h:[Ljava/lang/String;

.field public final i:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final j:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public k:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public final l:Lah/a3;

.field public m:Z

.field public final n:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Ljava/util/List<",
            "Log/o;",
            ">;>;"
        }
    .end annotation
.end field

.field public o:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-wide v0, 0x5e7b00000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    const-wide v0, 0x5e8300000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    new-instance v0, Log/v$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Log/v;->p:Log/v$a;

    new-instance v0, Lah/r1;

    const/16 v1, 0xc

    invoke-direct {v0, v1}, Lah/r1;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Log/v;->r:Lcc/n;

    new-instance v0, Lfh/e;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Lfh/e;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Log/v;->s:Lcc/n;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V
    .registers 27

    move/from16 v0, p12

    and-int/lit8 v1, v0, 0x2

    const/4 v2, 0x0

    if-eqz v1, :cond_9

    move-object v1, v2

    goto :goto_b

    :cond_9
    move-object/from16 v1, p2

    :goto_b
    and-int/lit8 v3, v0, 0x4

    const/4 v4, 0x0

    if-eqz v3, :cond_12

    const/4 v3, 0x0

    goto :goto_15

    :cond_12
    const v3, 0x7f13044b

    :goto_15
    and-int/lit8 v5, v0, 0x8

    if-eqz v5, :cond_1b

    const/4 v5, 0x0

    goto :goto_1d

    :cond_1b
    move/from16 v5, p3

    :goto_1d
    and-int/lit8 v6, v0, 0x40

    if-eqz v6, :cond_24

    new-array v6, v4, [Ljava/lang/String;

    goto :goto_26

    :cond_24
    move-object/from16 v6, p6

    :goto_26
    and-int/lit16 v7, v0, 0x80

    if-eqz v7, :cond_2d

    new-array v7, v4, [Ljava/lang/String;

    goto :goto_2f

    :cond_2d
    move-object/from16 v7, p7

    :goto_2f
    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    and-int/lit16 v8, v0, 0x800

    if-eqz v8, :cond_3b

    sget-object v8, Ldc/v;->a:Ldc/v;

    goto :goto_3d

    :cond_3b
    move-object/from16 v8, p8

    :goto_3d
    and-int/lit16 v9, v0, 0x1000

    if-eqz v9, :cond_44

    sget-object v9, Ldc/u;->a:Ldc/u;

    goto :goto_46

    :cond_44
    move-object/from16 v9, p9

    :goto_46
    and-int/lit16 v10, v0, 0x2000

    if-eqz v10, :cond_4b

    goto :goto_4d

    :cond_4b
    move-object/from16 v2, p10

    :goto_4d
    new-instance v10, Lah/a3;

    const/16 v11, 0xd

    invoke-direct {v10, v11}, Lah/a3;-><init>(I)V

    const/high16 v11, 0x10000

    and-int/2addr v0, v11

    if-eqz v0, :cond_61

    new-instance v0, Lah/s;

    const/16 v11, 0xe

    invoke-direct {v0, v11}, Lah/s;-><init>(I)V

    goto :goto_63

    :cond_61
    move-object/from16 v0, p11

    :goto_63
    const-wide v11, 0x5db400000000L

    sget-object v13, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v11, v12, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v11, 0x5dbd00000000L

    invoke-static {v11, v12, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v11, 0x5dc500000000L

    invoke-static {v11, v12, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v11, 0x5dd100000000L

    invoke-static {v11, v12, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v11, 0x5dde00000000L

    invoke-static {v11, v12, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v11, 0x5de800000000L

    invoke-static {v11, v12, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v11, 0x5df300000000L

    invoke-static {v11, v12, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v11, 0x5dfb00000000L

    invoke-static {v11, v12, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v11, 0x5e0800000000L

    invoke-static {v11, v12, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/v;->a:Ljava/lang/String;

    iput-object v1, p0, Log/v;->b:Ljava/lang/String;

    iput v3, p0, Log/v;->c:I

    iput v5, p0, Log/v;->d:I

    move-object/from16 p1, p4

    iput-object p1, p0, Log/v;->e:Lpc/l;

    move/from16 p1, p5

    iput p1, p0, Log/v;->f:I

    iput-object v6, p0, Log/v;->g:[Ljava/lang/String;

    iput-object v7, p0, Log/v;->h:[Ljava/lang/String;

    iput-object v8, p0, Log/v;->i:Ljava/util/Map;

    iput-object v9, p0, Log/v;->j:Ljava/util/List;

    iput-object v2, p0, Log/v;->k:Lpc/a;

    iput-object v10, p0, Log/v;->l:Lah/a3;

    iput-boolean v4, p0, Log/v;->m:Z

    iput-object v0, p0, Log/v;->n:Lpc/a;

    new-array p1, v4, [Ljava/lang/String;

    iput-object p1, p0, Log/v;->o:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 3

    iget v0, p0, Log/v;->d:I

    const v1, 0x8000

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final b()Ljava/lang/String;
    .registers 5

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v0, Lah/e2;->b:Z

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    if-eqz v0, :cond_21

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f1304b6

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v2, 0x5e1c00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v0

    :cond_21
    iget-object v0, p0, Log/v;->b:Ljava/lang/String;

    if-nez v0, :cond_45

    iget v0, p0, Log/v;->c:I

    if-nez v0, :cond_33

    const-wide v2, 0x5e2b00000000L    # 5.11549525328E-310

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_33
    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v2, 0x5e2c00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :cond_45
    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Log/v;->a:Ljava/lang/String;

    return-object v0
.end method

###### Class og.v.a (og.v$a)
.class public final Log/v$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a()Ljava/util/ArrayList;
    .registers 73

    new-instance v0, Log/v;

    const-wide v1, 0x561500000000L

    sget-object v13, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x561e00000000L

    invoke-static {v2, v3, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lkg/e2;

    const/16 v14, 0x1a

    invoke-direct {v4, v14}, Lkg/e2;-><init>(I)V

    const-wide v5, 0x562600000000L

    invoke-static {v5, v6, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    const/4 v11, 0x0

    const v12, 0x1efcc

    const/4 v3, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v0 .. v12}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v15, Log/v;

    const-wide v1, 0x562e00000000L

    invoke-static {v1, v2, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    const-wide v1, 0x563600000000L

    invoke-static {v1, v2, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    new-instance v1, Lkg/o1;

    const/16 v2, 0x1d

    invoke-direct {v1, v2}, Lkg/o1;-><init>(I)V

    const-wide v3, 0x564300000000L

    invoke-static {v3, v4, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x564800000000L

    invoke-static {v4, v5, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v24

    const/16 v26, 0x0

    const v27, 0x1efcc

    const/16 v18, 0x0

    const/16 v20, 0x1

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v25, 0x0

    move-object/from16 v19, v1

    invoke-direct/range {v15 .. v27}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v16, Log/v;

    const-wide v3, 0x564e00000000L

    invoke-static {v3, v4, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    const-wide v3, 0x565a00000000L

    invoke-static {v3, v4, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    new-instance v1, Lkg/y1;

    invoke-direct {v1, v2}, Lkg/y1;-><init>(I)V

    const-wide v3, 0x566300000000L

    invoke-static {v3, v4, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x566900000000L

    invoke-static {v4, v5, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v24

    const-wide v3, 0x567800000000L

    invoke-static {v3, v4, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x568100000000L

    invoke-static {v4, v5, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v25

    new-instance v3, Lah/z;

    const/16 v4, 0xb

    invoke-direct {v3, v4}, Lah/z;-><init>(I)V

    const v28, 0xe7cc

    const/16 v19, 0x0

    const/16 v21, 0x4

    move-object/from16 v20, v1

    move-object/from16 v27, v3

    invoke-direct/range {v16 .. v28}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v17, Log/v;

    const-wide v5, 0x568a00000000L

    invoke-static {v5, v6, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    const-wide v5, 0x569300000000L

    invoke-static {v5, v6, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    new-instance v1, Log/q;

    const/4 v3, 0x0

    invoke-direct {v1, v3}, Log/q;-><init>(I)V

    const-wide v5, 0x569c00000000L

    invoke-static {v5, v6, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v26

    const/16 v28, 0x0

    const v29, 0x1efcc

    const/16 v20, 0x0

    const/16 v22, 0x4

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v27, 0x0

    move-object/from16 v21, v1

    invoke-direct/range {v17 .. v29}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v18, Log/v;

    const-wide v5, 0x56a000000000L

    invoke-static {v5, v6, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    const-wide v5, 0x56a900000000L

    invoke-static {v5, v6, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    new-instance v1, Log/p;

    const/4 v5, 0x1

    invoke-direct {v1, v5}, Log/p;-><init>(I)V

    const/16 v29, 0x0

    const v30, 0x1ffcc

    const/16 v21, 0x0

    const/16 v23, 0x4

    const/16 v26, 0x0

    move-object/from16 v22, v1

    invoke-direct/range {v18 .. v30}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v19, Log/v;

    const-wide v6, 0x56b200000000L

    invoke-static {v6, v7, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    const-wide v6, 0x56bd00000000L

    invoke-static {v6, v7, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    new-instance v1, Lkg/r1;

    invoke-direct {v1, v2}, Lkg/r1;-><init>(I)V

    const/16 v30, 0x0

    const v31, 0x1ffcc

    const/16 v22, 0x0

    const/16 v24, 0x4

    move-object/from16 v23, v1

    invoke-direct/range {v19 .. v31}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v20, Log/v;

    const-wide v6, 0x56c800000000L

    invoke-static {v6, v7, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    const-wide v6, 0x56d100000000L

    invoke-static {v6, v7, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    new-instance v1, Lkg/f2;

    const/16 v6, 0x1b

    invoke-direct {v1, v6}, Lkg/f2;-><init>(I)V

    const-wide v7, 0x56de00000000L

    invoke-static {v7, v8, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v29

    const/16 v31, 0x0

    const v32, 0x1efcc

    const/16 v23, 0x0

    const/16 v25, 0x2

    move-object/from16 v24, v1

    invoke-direct/range {v20 .. v32}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v21, Log/v;

    const-wide v7, 0x56e400000000L

    invoke-static {v7, v8, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    const-wide v7, 0x56ec00000000L

    invoke-static {v7, v8, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    new-instance v1, Lkg/g2;

    invoke-direct {v1, v2}, Lkg/g2;-><init>(I)V

    const-wide v7, 0x56f400000000L

    invoke-static {v7, v8, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v30

    const/16 v32, 0x0

    const v33, 0x1efcc

    const/16 v24, 0x0

    const/16 v26, 0x2

    const/16 v29, 0x0

    move-object/from16 v25, v1

    invoke-direct/range {v21 .. v33}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v22, Log/v;

    const-wide v7, 0x56fb00000000L

    invoke-static {v7, v8, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    const-wide v7, 0x570400000000L

    invoke-static {v7, v8, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    new-instance v1, Llh/m;

    const/4 v7, 0x2

    invoke-direct {v1, v7}, Llh/m;-><init>(I)V

    const/16 v33, 0x0

    const v34, 0x1ffc4

    const/16 v25, 0x80

    const/16 v27, 0x2

    const/16 v30, 0x0

    move-object/from16 v26, v1

    invoke-direct/range {v22 .. v34}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    const-wide v8, 0x571a00000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v32

    new-instance v23, Log/v;

    const-wide v8, 0x572300000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    const-wide v8, 0x573000000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    new-instance v1, Lkg/t1;

    const/16 v8, 0x19

    invoke-direct {v1, v8}, Lkg/t1;-><init>(I)V

    const/16 v34, 0x0

    const v35, 0x1efc4

    const/16 v26, 0x80

    const/16 v28, 0x2

    move-object/from16 v27, v1

    invoke-direct/range {v23 .. v35}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v24, Log/v;

    const-wide v9, 0x573d00000000L    # 4.73905319996274E-310

    invoke-static {v9, v10, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    const-wide v9, 0x574500000000L

    invoke-static {v9, v10, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    new-instance v1, Lkg/a2;

    invoke-direct {v1, v6}, Lkg/a2;-><init>(I)V

    const-wide v9, 0x575700000000L

    invoke-static {v9, v10, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v33

    const/16 v35, 0x0

    const v36, 0x1efcc

    const/16 v27, 0x0

    const/16 v29, 0x2

    const/16 v32, 0x0

    move-object/from16 v28, v1

    invoke-direct/range {v24 .. v36}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v25, Log/v;

    const-wide v9, 0x575e00000000L

    invoke-static {v9, v10, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    const-wide v9, 0x576800000000L

    invoke-static {v9, v10, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v27

    new-instance v1, Lkg/b2;

    invoke-direct {v1, v6}, Lkg/b2;-><init>(I)V

    const-wide v9, 0x577200000000L

    invoke-static {v9, v10, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v34

    const/16 v36, 0x0

    const v37, 0x1efcc

    const/16 v28, 0x0

    const/16 v30, 0x4

    const/16 v33, 0x0

    move-object/from16 v29, v1

    invoke-direct/range {v25 .. v37}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v26, Log/v;

    const-wide v9, 0x577900000000L

    invoke-static {v9, v10, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v27

    const-wide v9, 0x578200000000L

    invoke-static {v9, v10, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v28

    new-instance v1, Log/q;

    invoke-direct {v1, v5}, Log/q;-><init>(I)V

    const/16 v37, 0x0

    const v38, 0x1ffcc

    const/16 v29, 0x0

    const/16 v31, 0x4

    const/16 v34, 0x0

    move-object/from16 v30, v1

    invoke-direct/range {v26 .. v38}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v27, Log/v;

    const-wide v9, 0x578e00000000L

    invoke-static {v9, v10, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v28

    const-wide v9, 0x579700000000L

    invoke-static {v9, v10, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v29

    new-instance v1, Llh/m;

    const/4 v9, 0x3

    invoke-direct {v1, v9}, Llh/m;-><init>(I)V

    const-wide v10, 0x579e00000000L

    invoke-static {v10, v11, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v36

    const/16 v38, 0x0

    const v39, 0x1efcc

    const/16 v30, 0x0

    const/16 v32, 0x2

    move-object/from16 v31, v1

    invoke-direct/range {v27 .. v39}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v28, Log/v;

    const-wide v10, 0x57a400000000L

    invoke-static {v10, v11, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v29

    const-wide v10, 0x57b100000000L

    invoke-static {v10, v11, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v30

    new-instance v1, Lkg/h2;

    invoke-direct {v1, v14}, Lkg/h2;-><init>(I)V

    const-wide v10, 0x57bc00000000L

    invoke-static {v10, v11, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v37

    const/16 v39, 0x0

    const v40, 0x1efcc

    const/16 v31, 0x0

    const/16 v33, 0x2

    const/16 v36, 0x0

    move-object/from16 v32, v1

    invoke-direct/range {v28 .. v40}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v29, Log/v;

    const-wide v10, 0x57c600000000L

    invoke-static {v10, v11, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v30

    const-wide v10, 0x57cf00000000L

    invoke-static {v10, v11, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v31

    new-instance v1, Log/t;

    invoke-direct {v1, v3}, Log/t;-><init>(I)V

    const-wide v10, 0x57de00000000L

    invoke-static {v10, v11, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-wide v11, 0x57e400000000L

    invoke-static {v11, v12, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Lcc/j;

    invoke-direct {v12, v10, v11}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v10, 0x57ea00000000L

    invoke-static {v10, v11, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/16 v42, 0x3

    const-wide v8, 0x57ef00000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcc/j;

    invoke-direct {v9, v10, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v8, v7, [Lcc/j;

    aput-object v12, v8, v3

    aput-object v9, v8, v5

    invoke-static {v8}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v37

    const/16 v40, 0x0

    const v41, 0x1f7cc

    const/16 v32, 0x0

    const/16 v34, 0x2

    move-object/from16 v33, v1

    invoke-direct/range {v29 .. v41}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v43, Log/v;

    const-wide v8, 0x57f300000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v44

    const-wide v8, 0x57f800000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v45

    new-instance v1, Log/u;

    invoke-direct {v1, v3}, Log/u;-><init>(I)V

    const-wide v8, 0x580100000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v52

    const/16 v54, 0x0

    const v55, 0x1efcc

    const/16 v46, 0x0

    const/16 v48, 0x2

    const/16 v49, 0x0

    const/16 v50, 0x0

    const/16 v51, 0x0

    const/16 v53, 0x0

    move-object/from16 v47, v1

    invoke-direct/range {v43 .. v55}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v44, Log/v;

    const-wide v8, 0x580700000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v45

    const-wide v8, 0x580c00000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v46

    new-instance v1, Lkg/t1;

    invoke-direct {v1, v14}, Lkg/t1;-><init>(I)V

    const-wide v8, 0x581100000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-wide v9, 0x581700000000L

    invoke-static {v9, v10, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcc/j;

    invoke-direct {v10, v8, v9}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v8, 0x581d00000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-wide v11, 0x582200000000L

    invoke-static {v11, v12, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Lcc/j;

    invoke-direct {v12, v8, v11}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v8, v7, [Lcc/j;

    aput-object v10, v8, v3

    aput-object v12, v8, v5

    invoke-static {v8}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v52

    const/16 v55, 0x0

    const v56, 0x1f7cc

    const/16 v47, 0x0

    const/16 v49, 0x2

    move-object/from16 v48, v1

    invoke-direct/range {v44 .. v56}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v45, Log/v;

    const-wide v10, 0x582600000000L

    invoke-static {v10, v11, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v46

    const-wide v10, 0x583200000000L

    invoke-static {v10, v11, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v47

    new-instance v1, Lkg/a2;

    invoke-direct {v1, v14}, Lkg/a2;-><init>(I)V

    const/16 v56, 0x0

    const v57, 0x1ffcc

    const/16 v48, 0x0

    const/16 v50, 0x4

    const/16 v52, 0x0

    move-object/from16 v49, v1

    invoke-direct/range {v45 .. v57}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v46, Log/v;

    const-wide v10, 0x583e00000000L

    invoke-static {v10, v11, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v47

    const-wide v10, 0x584700000000L

    invoke-static {v10, v11, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v48

    new-instance v1, Log/p;

    invoke-direct {v1, v3}, Log/p;-><init>(I)V

    new-instance v8, Lah/e;

    const/16 v10, 0xe

    invoke-direct {v8, v10}, Lah/e;-><init>(I)V

    const v58, 0xffcc

    const/16 v49, 0x0

    const/16 v51, 0x4

    move-object/from16 v50, v1

    move-object/from16 v57, v8

    invoke-direct/range {v46 .. v58}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v47, Log/v;

    const-wide v11, 0x585000000000L

    invoke-static {v11, v12, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v48

    const-wide v11, 0x585800000000L

    invoke-static {v11, v12, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v49

    new-instance v1, Lkg/f2;

    invoke-direct {v1, v14}, Lkg/f2;-><init>(I)V

    const-wide v11, 0x586400000000L

    invoke-static {v11, v12, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-wide v11, 0x586a00000000L

    invoke-static {v11, v12, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Lcc/j;

    invoke-direct {v12, v8, v11}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v8, 0xb

    const/16 v30, 0x0

    const-wide v3, 0x587000000000L

    invoke-static {v3, v4, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xb

    const-wide v8, 0x587500000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcc/j;

    invoke-direct {v9, v3, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v3, v7, [Lcc/j;

    aput-object v12, v3, v30

    aput-object v9, v3, v5

    invoke-static {v3}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v55

    const/16 v58, 0x0

    const v59, 0x1f7cc

    const/16 v50, 0x0

    const/16 v52, 0x2

    const/16 v57, 0x0

    move-object/from16 v51, v1

    invoke-direct/range {v47 .. v59}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v48, Log/v;

    const-wide v8, 0x587900000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v49

    const-wide v8, 0x588100000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v50

    new-instance v1, Lkg/g2;

    const/16 v3, 0x1c

    invoke-direct {v1, v3}, Lkg/g2;-><init>(I)V

    const-wide v8, 0x588900000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0xe

    const-wide v10, 0x588f00000000L

    invoke-static {v10, v11, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Lcc/j;

    invoke-direct {v11, v8, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v8, 0xe

    const-wide v9, 0x589500000000L

    invoke-static {v9, v10, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object/from16 v31, v15

    const-wide v14, 0x589a00000000L

    invoke-static {v14, v15, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    new-instance v15, Lcc/j;

    invoke-direct {v15, v9, v14}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v9, v7, [Lcc/j;

    aput-object v11, v9, v30

    aput-object v15, v9, v5

    invoke-static {v9}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v56

    const/16 v59, 0x0

    const v60, 0x1f7cc

    const/16 v51, 0x0

    const/16 v53, 0x2

    const/16 v55, 0x0

    move-object/from16 v52, v1

    invoke-direct/range {v48 .. v60}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v49, Log/v;

    const-wide v14, 0x589e00000000L

    invoke-static {v14, v15, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v50

    const-wide v14, 0x58a900000000L

    invoke-static {v14, v15, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v51

    new-instance v1, Llh/m;

    invoke-direct {v1, v5}, Llh/m;-><init>(I)V

    const/16 v60, 0x0

    const v61, 0x1ffcc

    const/16 v52, 0x0

    const/16 v54, 0x10

    const/16 v56, 0x0

    move-object/from16 v53, v1

    invoke-direct/range {v49 .. v61}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v50, Log/v;

    const-wide v14, 0x58b800000000L

    invoke-static {v14, v15, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v51

    const-wide v14, 0x58c200000000L

    invoke-static {v14, v15, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v52

    new-instance v1, Lkg/h2;

    const/16 v11, 0x19

    invoke-direct {v1, v11}, Lkg/h2;-><init>(I)V

    const/16 v61, 0x0

    const v62, 0x1ffcc

    const/16 v53, 0x0

    const/16 v55, 0x4

    move-object/from16 v54, v1

    invoke-direct/range {v50 .. v62}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    const-wide v14, 0x58cc00000000L

    invoke-static {v14, v15, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Log/v$a;->e(Ljava/lang/String;)Log/v;

    move-result-object v1

    new-instance v51, Log/v;

    const-wide v14, 0x58d400000000L

    invoke-static {v14, v15, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v52

    const-wide v14, 0x58de00000000L

    invoke-static {v14, v15, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v53

    new-instance v9, Lkg/w1;

    invoke-direct {v9, v3}, Lkg/w1;-><init>(I)V

    const/16 v62, 0x0

    const v63, 0x1ffcc

    const/16 v54, 0x0

    const/16 v56, 0x2

    move-object/from16 v55, v9

    invoke-direct/range {v51 .. v63}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v52, Log/v;

    const-wide v14, 0x58ef00000000L

    invoke-static {v14, v15, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v53

    const-wide v14, 0x58f300000000L

    invoke-static {v14, v15, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v54

    new-instance v9, Lkg/x1;

    invoke-direct {v9, v2}, Lkg/x1;-><init>(I)V

    const/16 v63, 0x0

    const v64, 0x1ffcc

    const/16 v55, 0x0

    const/16 v57, 0x4

    move-object/from16 v56, v9

    invoke-direct/range {v52 .. v64}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v53, Log/v;

    const-wide v14, 0x58fc00000000L

    invoke-static {v14, v15, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v54

    const-wide v14, 0x590400000000L

    invoke-static {v14, v15, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v55

    new-instance v9, Lkg/b2;

    const/16 v10, 0x1a

    invoke-direct {v9, v10}, Lkg/b2;-><init>(I)V

    const-wide v14, 0x590c00000000L

    invoke-static {v14, v15, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-wide v14, 0x591700000000L

    invoke-static {v14, v15, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x1

    const/16 v32, 0xb

    const-wide v4, 0x592400000000L

    invoke-static {v4, v5, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    const/16 v33, 0xe

    const-wide v7, 0x592c00000000L

    invoke-static {v7, v8, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    filled-new-array {v12, v14, v4, v7}, [Ljava/lang/String;

    move-result-object v59

    const-wide v7, 0x593300000000L

    invoke-static {v7, v8, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v7, 0x593b00000000L

    invoke-static {v7, v8, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-wide v10, 0x594000000000L

    invoke-static {v10, v11, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    move-object/from16 v57, v9

    const-wide v8, 0x594700000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    filled-new-array {v4, v7, v10, v8}, [Ljava/lang/String;

    move-result-object v60

    const-wide v7, 0x594b00000000L

    invoke-static {v7, v8, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v7, 0x595200000000L

    invoke-static {v7, v8, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v61

    const/16 v64, 0x0

    const v65, 0x1f70c

    const/16 v56, 0x0

    const/16 v58, 0xc

    invoke-direct/range {v53 .. v65}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v54, Log/v;

    const-wide v7, 0x595b00000000L

    invoke-static {v7, v8, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v55

    const-wide v7, 0x596300000000L

    invoke-static {v7, v8, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v56

    new-instance v4, Lkg/u1;

    invoke-direct {v4, v3}, Lkg/u1;-><init>(I)V

    const/16 v65, 0x0

    const v66, 0x1ffcc

    const/16 v57, 0x0

    const/16 v59, 0x4

    const/16 v60, 0x0

    const/16 v61, 0x0

    move-object/from16 v58, v4

    invoke-direct/range {v54 .. v66}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v55, Log/v;

    const-wide v7, 0x596e00000000L

    invoke-static {v7, v8, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v56

    const-wide v7, 0x597500000000L

    invoke-static {v7, v8, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v57

    new-instance v4, Lkg/j2;

    const/16 v7, 0x18

    invoke-direct {v4, v7}, Lkg/j2;-><init>(I)V

    const/16 v66, 0x0

    const v67, 0x1ffcc

    const/16 v58, 0x0

    const/16 v60, 0x4

    move-object/from16 v59, v4

    invoke-direct/range {v55 .. v67}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v56, Log/v;

    const-wide v8, 0x597d00000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v57

    const-wide v8, 0x598a00000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v58

    new-instance v4, Lkg/m2;

    invoke-direct {v4, v7}, Lkg/m2;-><init>(I)V

    const/16 v67, 0x0

    const v68, 0x1ffcc

    const/16 v59, 0x0

    const/16 v61, 0x4

    move-object/from16 v60, v4

    invoke-direct/range {v56 .. v68}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v57, Log/v;

    const-wide v8, 0x599700000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v58

    const-wide v8, 0x599c00000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v59

    new-instance v4, Lkg/v1;

    invoke-direct {v4, v3}, Lkg/v1;-><init>(I)V

    const/16 v68, 0x0

    const v69, 0x1ffcc

    const/16 v60, 0x0

    const/16 v62, 0x2

    move-object/from16 v61, v4

    invoke-direct/range {v57 .. v69}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v58, Log/v;

    const-wide v8, 0x59a100000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v59

    const-wide v8, 0x59ab00000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v60

    new-instance v4, Lkg/c2;

    const/16 v11, 0x19

    invoke-direct {v4, v11}, Lkg/c2;-><init>(I)V

    const/16 v69, 0x0

    const v70, 0x1ffcc

    const/16 v61, 0x0

    const/16 v63, 0x2

    move-object/from16 v62, v4

    invoke-direct/range {v58 .. v70}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v59, Log/v;

    const-wide v8, 0x59b700000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v60

    const-wide v8, 0x59bc00000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v61

    new-instance v4, Lkg/i2;

    invoke-direct {v4, v6}, Lkg/i2;-><init>(I)V

    const/16 v70, 0x0

    const v71, 0x1ffcc

    const/16 v62, 0x0

    const/16 v64, 0x4

    move-object/from16 v63, v4

    invoke-direct/range {v59 .. v71}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    new-instance v60, Log/v;

    const-wide v8, 0x59c200000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v61

    const-wide v8, 0x59cb00000000L

    invoke-static {v8, v9, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v62

    new-instance v4, Lkg/z1;

    const/16 v10, 0x1a

    invoke-direct {v4, v10}, Lkg/z1;-><init>(I)V

    const/16 v71, 0x0

    const v72, 0x1ffcc

    const/16 v63, 0x0

    const/16 v65, 0x20

    move-object/from16 v64, v4

    invoke-direct/range {v60 .. v72}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    const/16 v4, 0x23

    new-array v4, v4, [Log/v;

    aput-object v0, v4, v30

    aput-object v31, v4, v15

    aput-object v16, v4, v5

    aput-object v17, v4, v42

    const/4 v0, 0x4

    aput-object v18, v4, v0

    const/4 v0, 0x5

    aput-object v19, v4, v0

    const/4 v0, 0x6

    aput-object v20, v4, v0

    const/4 v0, 0x7

    aput-object v21, v4, v0

    const/16 v0, 0x8

    aput-object v22, v4, v0

    const/16 v0, 0x9

    aput-object v23, v4, v0

    const/16 v0, 0xa

    aput-object v24, v4, v0

    aput-object v25, v4, v32

    const/16 v0, 0xc

    aput-object v26, v4, v0

    const/16 v0, 0xd

    aput-object v27, v4, v0

    aput-object v28, v4, v33

    const/16 v0, 0xf

    aput-object v29, v4, v0

    const/16 v0, 0x10

    aput-object v43, v4, v0

    const/16 v0, 0x11

    aput-object v44, v4, v0

    const/16 v0, 0x12

    aput-object v45, v4, v0

    const/16 v0, 0x13

    aput-object v46, v4, v0

    const/16 v0, 0x14

    aput-object v47, v4, v0

    const/16 v0, 0x15

    aput-object v48, v4, v0

    const/16 v0, 0x16

    aput-object v49, v4, v0

    const/16 v0, 0x17

    aput-object v50, v4, v0

    aput-object v1, v4, v7

    const/16 v11, 0x19

    aput-object v51, v4, v11

    const/16 v10, 0x1a

    aput-object v52, v4, v10

    aput-object v53, v4, v6

    aput-object v54, v4, v3

    aput-object v55, v4, v2

    const/16 v0, 0x1e

    aput-object v56, v4, v0

    const/16 v0, 0x1f

    aput-object v57, v4, v0

    const/16 v0, 0x20

    aput-object v58, v4, v0

    const/16 v0, 0x21

    aput-object v59, v4, v0

    const/16 v0, 0x22

    aput-object v60, v4, v0

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-static/range {v30 .. v30}, Log/v$a;->d(Z)Ljava/util/ArrayList;

    move-result-object v1

    invoke-static {v1, v0}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method public static b()Ljava/util/ArrayList;
    .registers 16

    const-wide v0, 0x5a1800000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Log/v$a;->e(Ljava/lang/String;)Log/v;

    move-result-object v0

    new-instance v1, Ldh/c;

    const/16 v3, 0xc

    invoke-direct {v1, v3}, Ldh/c;-><init>(I)V

    iput-object v1, v0, Log/v;->k:Lpc/a;

    sget-object v1, Lcc/r;->a:Lcc/r;

    new-instance v3, Log/v;

    const-wide v4, 0x5a2400000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x5a3200000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v7, Lkg/w1;

    const/16 v1, 0x1d

    invoke-direct {v7, v1}, Lkg/w1;-><init>(I)V

    new-instance v13, Lag/d;

    const/16 v1, 0xe

    invoke-direct {v13, v1}, Lag/d;-><init>(I)V

    const/4 v14, 0x0

    const v15, 0x1dfcc

    const/4 v6, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v3 .. v15}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    const/4 v1, 0x2

    new-array v1, v1, [Log/v;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object v3, v1, v0

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-static {v0}, Log/v$a;->d(Z)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    :goto_60
    if-ge v2, v3, :cond_74

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    check-cast v4, Log/v;

    new-instance v5, Lah/l;

    const/16 v6, 0xd

    invoke-direct {v5, v6}, Lah/l;-><init>(I)V

    iput-object v5, v4, Log/v;->k:Lpc/a;

    goto :goto_60

    :cond_74
    invoke-static {v0, v1}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method public static d(Z)Ljava/util/ArrayList;
    .registers 21

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Luc/f;

    const/4 v2, 0x7

    const/4 v3, 0x1

    invoke-direct {v1, v3, v2, v3}, Luc/d;-><init>(III)V

    invoke-virtual {v1}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_10
    move-object v2, v1

    check-cast v2, Luc/e;

    iget-boolean v2, v2, Luc/e;->c:Z

    if-eqz v2, :cond_4d

    move-object v2, v1

    check-cast v2, Luc/e;

    invoke-virtual {v2}, Luc/e;->nextInt()I

    move-result v2

    const-string v4, " (HQ)"

    invoke-static {v2, v4}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "_hi"

    invoke-static {v2, v5}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcc/j;

    invoke-direct {v6, v4, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " (LO)"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "_lo"

    invoke-static {v2, v5}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2, v0}, Landroidx/appcompat/view/menu/r;->i(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    goto :goto_10

    :cond_4d
    const/16 v1, 0x19

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    const/4 v4, 0x0

    if-nez p0, :cond_57

    const/4 v5, 0x0

    goto/16 :goto_f9

    :cond_57
    const-wide v5, 0x59d400000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-wide v5, 0x59df00000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v11, Lkg/j2;

    invoke-direct {v11, v1}, Lkg/j2;-><init>(I)V

    const-wide v5, 0x59e900000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/util/Collection;

    new-instance v6, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v10, 0x0

    :goto_8b
    if-ge v10, v7, :cond_9d

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v10, v10, 0x1

    check-cast v12, Lcc/j;

    iget-object v12, v12, Lcc/j;->a:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v6, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8b

    :cond_9d
    invoke-static {v6, v5}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v5

    new-array v6, v4, [Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    move-object v13, v5

    check-cast v13, [Ljava/lang/String;

    const-wide v5, 0x59f100000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/util/Collection;

    new-instance v6, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v10, 0x0

    :goto_c7
    if-ge v10, v7, :cond_d9

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v10, v10, 0x1

    check-cast v12, Lcc/j;

    iget-object v12, v12, Lcc/j;->b:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v6, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c7

    :cond_d9
    invoke-static {v6, v5}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v5

    new-array v6, v4, [Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    move-object v14, v5

    check-cast v14, [Ljava/lang/String;

    new-instance v7, Log/v;

    const/4 v10, 0x0

    const/16 v12, 0xa

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const v19, 0x1ff0c

    invoke-direct/range {v7 .. v19}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    move-object v5, v7

    :goto_f9
    if-eqz p0, :cond_106

    const-wide v6, 0x59f200000000L

    :goto_100
    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object v8, v6

    goto :goto_10c

    :cond_106
    const-wide v6, 0x59fa00000000L

    goto :goto_100

    :goto_10c
    const-wide v6, 0x59fe00000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v11, Lkg/m2;

    invoke-direct {v11, v1}, Lkg/m2;-><init>(I)V

    const-wide v6, 0x5a0500000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    new-instance v6, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v10, 0x0

    :goto_137
    if-ge v10, v7, :cond_149

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v10, v10, 0x1

    check-cast v12, Lcc/j;

    iget-object v12, v12, Lcc/j;->a:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v6, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_137

    :cond_149
    invoke-static {v6, v1}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v1

    new-array v6, v4, [Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    move-object v13, v1

    check-cast v13, [Ljava/lang/String;

    const-wide v6, 0x5a0d00000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v6

    invoke-direct {v2, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x0

    :goto_173
    if-ge v7, v6, :cond_185

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v7, v7, 0x1

    check-cast v10, Lcc/j;

    iget-object v10, v10, Lcc/j;->b:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_173

    :cond_185
    invoke-static {v2, v1}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    new-array v1, v4, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, [Ljava/lang/String;

    new-instance v7, Log/v;

    const/4 v10, 0x0

    const/16 v12, 0xa

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const v19, 0x1ff0c

    invoke-direct/range {v7 .. v19}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    const/4 v0, 0x2

    new-array v0, v0, [Log/v;

    aput-object v5, v0, v4

    aput-object v7, v0, v3

    invoke-static {v0}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method public static e(Ljava/lang/String;)Log/v;
    .registers 14

    new-instance v0, Log/v;

    const-wide v1, 0x5a0e00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Log/p;

    const/4 v1, 0x2

    invoke-direct {v4, v1}, Log/p;-><init>(I)V

    const/4 v11, 0x0

    const v12, 0x1ffcc

    const/4 v3, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v12}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    return-object v0
.end method


# virtual methods
.method public final declared-synchronized c()Ljava/util/Map;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Log/v;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    sget-object v0, Log/v;->p:Log/v$a;

    sget-boolean v0, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eqz v0, :cond_e

    sget-object v0, Ldc/v;->a:Ldc/v;
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_b

    monitor-exit p0

    return-object v0

    :catchall_b
    move-exception v0

    goto/16 :goto_14e

    :cond_e
    :try_start_e
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sget-object v1, Log/v;->r:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-static {v2}, Ldc/a0;->c(I)I

    move-result v2

    const/16 v3, 0x10

    if-ge v2, v3, :cond_29

    const/16 v2, 0x10

    :cond_29
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_32
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_45

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Log/v;

    iget-object v5, v5, Log/v;->a:Ljava/lang/String;

    invoke-interface {v4, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_32

    :cond_45
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    sget-boolean v1, Lstudio/scillarium/ottnavigator/a;->g:Z

    if-nez v1, :cond_111

    sget-object v1, Log/v;->s:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-static {v2}, Ldc/a0;->c(I)I

    move-result v2

    if-ge v2, v3, :cond_60

    const/16 v2, 0x10

    :cond_60
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_69
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Log/v;

    iget-object v5, v5, Log/v;->a:Ljava/lang/String;

    invoke-interface {v4, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_69

    :cond_7c
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    sget-boolean v1, Lkg/a;->a:Z

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v4, 0x55d100000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Log/v$a;->a()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_9a
    if-ge v6, v4, :cond_a7

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Log/v;

    iput-object v1, v7, Log/v;->o:[Ljava/lang/String;

    goto :goto_9a

    :cond_a7
    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v1

    invoke-static {v1}, Ldc/a0;->c(I)I

    move-result v1

    if-ge v1, v3, :cond_b3

    const/16 v1, 0x10

    :cond_b3
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4, v1}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v6, 0x0

    :goto_bd
    if-ge v6, v1, :cond_ce

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    move-object v8, v7

    check-cast v8, Log/v;

    iget-object v8, v8, Log/v;->a:Ljava/lang/String;

    invoke-interface {v4, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_bd

    :cond_ce
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    invoke-static {}, Log/v$a;->b()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x0

    :goto_da
    if-ge v4, v2, :cond_e8

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v4, v4, 0x1

    check-cast v6, Log/v;

    const/4 v7, 0x1

    iput-boolean v7, v6, Log/v;->m:Z

    goto :goto_da

    :cond_e8
    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-static {v2}, Ldc/a0;->c(I)I

    move-result v2

    if-ge v2, v3, :cond_f4

    const/16 v2, 0x10

    :cond_f4
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_fd
    if-ge v5, v2, :cond_10e

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    move-object v7, v6

    check-cast v7, Log/v;

    iget-object v7, v7, Log/v;->a:Ljava/lang/String;

    invoke-interface {v4, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_fd

    :cond_10e
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    :cond_111
    sget-object v1, Log/v;->q:Lag/d;

    if-eqz v1, :cond_147

    invoke-virtual {v1}, Lag/d;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    if-eqz v1, :cond_147

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-static {v2}, Ldc/a0;->c(I)I

    move-result v2

    if-ge v2, v3, :cond_12a

    goto :goto_12b

    :cond_12a
    move v3, v2

    :goto_12b
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2, v3}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_134
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_149

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Log/v;

    iget-object v4, v4, Log/v;->a:Ljava/lang/String;

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_134

    :cond_147
    sget-object v2, Ldc/v;->a:Ldc/v;

    :cond_149
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V
    :try_end_14c
    .catchall {:try_start_e .. :try_end_14c} :catchall_b

    monitor-exit p0

    return-object v0

    :goto_14e
    :try_start_14e
    monitor-exit p0
    :try_end_14f
    .catchall {:try_start_14e .. :try_end_14f} :catchall_b

    throw v0
.end method
