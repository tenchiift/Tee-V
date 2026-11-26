###### Class kg.z0 (kg.z0)
.class public Lkg/z0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Z

.field public final b:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lkg/k;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lkg/k;",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lkg/k;",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lkg/k;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lkg/k;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final g:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lkg/k;",
            "Lgg/a;",
            ">;"
        }
    .end annotation
.end field

.field public final h:Lkg/g3;

.field public final i:Lcg/z;

.field public final j:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lkg/k;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public final k:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lkg/k;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public final l:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lkg/k;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public final m:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lkg/k;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public final n:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lkg/z0;",
            ">;"
        }
    .end annotation
.end field

.field public final o:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lkg/k;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final p:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lkg/k;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final q:Z

.field public final r:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lkg/k;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final s:Z

.field public final t:Z

.field public final u:Z

.field public final v:Z

.field public final w:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .registers 25

    const/16 v22, 0x0

    const v23, 0x7fffff

    const/4 v1, 0x0

    const/4 v2, 0x0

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

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v23}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    return-void
.end method

.method public constructor <init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V
    .registers 51

    move-object/from16 v0, p0

    move/from16 v1, p23

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    and-int/lit8 v4, v1, 0x1

    if-eqz v4, :cond_f

    const/4 v4, 0x0

    goto :goto_11

    :cond_f
    move/from16 v4, p1

    :goto_11
    and-int/lit8 v6, v1, 0x2

    if-eqz v6, :cond_17

    const/4 v6, 0x0

    goto :goto_19

    :cond_17
    move-object/from16 v6, p2

    :goto_19
    and-int/lit8 v8, v1, 0x4

    if-eqz v8, :cond_1f

    const/4 v8, 0x0

    goto :goto_21

    :cond_1f
    move-object/from16 v8, p3

    :goto_21
    and-int/lit8 v9, v1, 0x8

    if-eqz v9, :cond_27

    const/4 v9, 0x0

    goto :goto_29

    :cond_27
    move-object/from16 v9, p4

    :goto_29
    and-int/lit8 v10, v1, 0x10

    if-eqz v10, :cond_2f

    const/4 v10, 0x0

    goto :goto_31

    :cond_2f
    move-object/from16 v10, p5

    :goto_31
    and-int/lit8 v11, v1, 0x20

    if-eqz v11, :cond_37

    const/4 v11, 0x0

    goto :goto_39

    :cond_37
    move-object/from16 v11, p6

    :goto_39
    and-int/lit8 v12, v1, 0x40

    if-eqz v12, :cond_3f

    const/4 v12, 0x0

    goto :goto_41

    :cond_3f
    move-object/from16 v12, p7

    :goto_41
    and-int/lit16 v13, v1, 0x80

    if-eqz v13, :cond_47

    const/4 v13, 0x0

    goto :goto_49

    :cond_47
    move-object/from16 v13, p8

    :goto_49
    and-int/lit16 v14, v1, 0x100

    if-eqz v14, :cond_4f

    const/4 v14, 0x0

    goto :goto_51

    :cond_4f
    move-object/from16 v14, p9

    :goto_51
    and-int/lit16 v15, v1, 0x200

    if-eqz v15, :cond_57

    const/4 v15, 0x0

    goto :goto_59

    :cond_57
    move-object/from16 v15, p10

    :goto_59
    and-int/lit16 v2, v1, 0x400

    if-eqz v2, :cond_5f

    const/4 v2, 0x0

    goto :goto_61

    :cond_5f
    move-object/from16 v2, p11

    :goto_61
    and-int/lit16 v5, v1, 0x800

    if-eqz v5, :cond_67

    const/4 v5, 0x0

    goto :goto_69

    :cond_67
    move-object/from16 v5, p12

    :goto_69
    and-int/lit16 v7, v1, 0x1000

    if-eqz v7, :cond_77

    new-instance v7, Lah/v4;

    move-object/from16 v18, v3

    const/16 v3, 0xe

    invoke-direct {v7, v3}, Lah/v4;-><init>(I)V

    goto :goto_7b

    :cond_77
    move-object/from16 v18, v3

    move-object/from16 v7, p13

    :goto_7b
    and-int/lit16 v3, v1, 0x2000

    if-eqz v3, :cond_81

    const/4 v3, 0x0

    goto :goto_83

    :cond_81
    move-object/from16 v3, p14

    :goto_83
    move-object/from16 p2, v3

    and-int/lit16 v3, v1, 0x4000

    if-eqz v3, :cond_8b

    const/4 v3, 0x0

    goto :goto_8d

    :cond_8b
    move-object/from16 v3, p15

    :goto_8d
    const v19, 0x8000

    and-int v19, v1, v19

    if-eqz v19, :cond_96

    const/4 v1, 0x0

    goto :goto_98

    :cond_96
    move-object/from16 v1, p16

    :goto_98
    const/high16 v19, 0x10000

    and-int v19, p23, v19

    if-eqz v19, :cond_a1

    const/16 v20, 0x0

    goto :goto_a3

    :cond_a1
    move/from16 v20, p17

    :goto_a3
    const/high16 v19, 0x20000

    and-int v19, p23, v19

    if-eqz v19, :cond_ac

    const/16 v21, 0x0

    goto :goto_ae

    :cond_ac
    move-object/from16 v21, p18

    :goto_ae
    const/high16 v19, 0x40000

    and-int v19, p23, v19

    if-eqz v19, :cond_b7

    const/16 v22, 0x0

    goto :goto_b9

    :cond_b7
    move/from16 v22, p19

    :goto_b9
    const/high16 v19, 0x80000

    and-int v19, p23, v19

    if-eqz v19, :cond_c2

    const/16 v23, 0x0

    goto :goto_c4

    :cond_c2
    move/from16 v23, p20

    :goto_c4
    const/high16 v19, 0x100000

    and-int v19, p23, v19

    if-eqz v19, :cond_cd

    const/16 v24, 0x0

    goto :goto_cf

    :cond_cd
    move/from16 v24, p21

    :goto_cf
    const/high16 v17, 0x200000

    and-int v17, p23, v17

    if-eqz v17, :cond_d8

    const/16 v25, 0x1

    goto :goto_da

    :cond_d8
    move/from16 v25, p22

    :goto_da
    const/high16 v16, 0x400000

    and-int v16, p23, v16

    if-eqz v16, :cond_e3

    const/16 v26, 0x0

    goto :goto_e5

    :cond_e3
    move-object/from16 v26, v18

    :goto_e5
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-boolean v4, v0, Lkg/z0;->a:Z

    iput-object v6, v0, Lkg/z0;->b:Lpc/l;

    iput-object v8, v0, Lkg/z0;->c:Lpc/l;

    iput-object v9, v0, Lkg/z0;->d:Lpc/l;

    iput-object v10, v0, Lkg/z0;->e:Lpc/l;

    iput-object v11, v0, Lkg/z0;->f:Lpc/l;

    iput-object v12, v0, Lkg/z0;->g:Lpc/l;

    iput-object v13, v0, Lkg/z0;->h:Lkg/g3;

    iput-object v14, v0, Lkg/z0;->i:Lcg/z;

    iput-object v15, v0, Lkg/z0;->j:Lpc/l;

    iput-object v2, v0, Lkg/z0;->k:Lpc/l;

    iput-object v5, v0, Lkg/z0;->l:Lpc/l;

    iput-object v7, v0, Lkg/z0;->m:Lpc/l;

    move-object/from16 v2, p2

    iput-object v2, v0, Lkg/z0;->n:Ljava/util/List;

    iput-object v3, v0, Lkg/z0;->o:Lpc/l;

    iput-object v1, v0, Lkg/z0;->p:Lpc/l;

    move/from16 v1, v20

    iput-boolean v1, v0, Lkg/z0;->q:Z

    move-object/from16 v1, v21

    iput-object v1, v0, Lkg/z0;->r:Lpc/l;

    move/from16 v1, v22

    iput-boolean v1, v0, Lkg/z0;->s:Z

    move/from16 v1, v23

    iput-boolean v1, v0, Lkg/z0;->t:Z

    move/from16 v1, v24

    iput-boolean v1, v0, Lkg/z0;->u:Z

    move/from16 v1, v25

    iput-boolean v1, v0, Lkg/z0;->v:Z

    move-object/from16 v1, v26

    iput-object v1, v0, Lkg/z0;->w:Ljava/lang/Integer;

    return-void
.end method


# virtual methods
.method public final a(Landroid/app/Activity;Lkg/z0;)V
    .registers 4

    new-instance v0, Lkg/k;

    invoke-direct {v0, p1}, Lkg/k;-><init>(Landroid/app/Activity;)V

    iput-object p2, v0, Lkg/k;->k:Lkg/z0;

    const/4 p1, 0x0

    const/16 p2, 0xc

    invoke-static {v0, p0, p1, p1, p2}, Lkg/v0;->f(Lkg/k;Lkg/z0;Lkg/z0;Lsh/h;I)V

    return-void
.end method
