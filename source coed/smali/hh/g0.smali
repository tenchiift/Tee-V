###### Class hh.g0 (hh.g0)
.class public final Lhh/g0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lhh/o;

.field public final b:Lhh/o$a;

.field public final c:Lhh/m$a;

.field public final d:Lhh/z;

.field public final e:Lpc/q;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/q<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Lpc/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/r<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final g:Lcc/n;

.field public final h:Lcc/n;

.field public final i:Lcc/n;

.field public final j:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final k:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final l:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final m:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final n:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final o:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lng/e;",
            ">;"
        }
    .end annotation
.end field

.field public final p:Lih/a;

.field public q:J

.field public r:J

.field public s:J

.field public t:J

.field public final u:Lhh/g0$a;

.field public final v:I

.field public final w:Ljava/lang/String;

.field public x:Ljava/lang/Object;

.field public final y:Z

.field public final z:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lhh/o;Lhh/o$a;Lhh/m$a;Lhh/z;Lhh/q;Lhh/r;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhh/g0;->a:Lhh/o;

    iput-object p2, p0, Lhh/g0;->b:Lhh/o$a;

    iput-object p3, p0, Lhh/g0;->c:Lhh/m$a;

    iput-object p4, p0, Lhh/g0;->d:Lhh/z;

    iput-object p5, p0, Lhh/g0;->e:Lpc/q;

    iput-object p6, p0, Lhh/g0;->f:Lpc/r;

    new-instance p1, Lag/d;

    const/4 p2, 0x4

    invoke-direct {p1, p2}, Lag/d;-><init>(I)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Lhh/g0;->g:Lcc/n;

    new-instance p1, Lah/l;

    const/4 p2, 0x2

    invoke-direct {p1, p2}, Lah/l;-><init>(I)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Lhh/g0;->h:Lcc/n;

    new-instance p1, Lah/m0;

    const/4 p2, 0x5

    invoke-direct {p1, p2}, Lah/m0;-><init>(I)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Lhh/g0;->i:Lcc/n;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lhh/g0;->j:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lhh/g0;->k:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lhh/g0;->l:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lhh/g0;->m:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lhh/g0;->n:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lhh/g0;->o:Ljava/util/ArrayList;

    new-instance p1, Lih/a;

    invoke-direct {p1}, Lih/a;-><init>()V

    iput-object p1, p0, Lhh/g0;->p:Lih/a;

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lhh/g0;->q:J

    iput-wide p1, p0, Lhh/g0;->r:J

    iput-wide p1, p0, Lhh/g0;->s:J

    iput-wide p1, p0, Lhh/g0;->t:J

    new-instance p1, Lhh/g0$a;

    invoke-direct {p1, p0}, Lhh/g0$a;-><init>(Lhh/g0;)V

    iput-object p1, p0, Lhh/g0;->u:Lhh/g0$a;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lkg/g3;->J0:Lkg/g3;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lkg/g3;->t(Z)J

    move-result-wide p1

    long-to-int p2, p1

    iput p2, p0, Lhh/g0;->v:I

    iget p1, p4, Lhh/z;->a:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lhh/g0;->w:Ljava/lang/String;

    sget-object p1, Ldc/u;->a:Ldc/u;

    iput-object p1, p0, Lhh/g0;->x:Ljava/lang/Object;

    sget-boolean p1, Lkg/a;->m:Z

    iput-boolean p1, p0, Lhh/g0;->y:Z

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lhh/g0;->z:Ljava/util/HashMap;

    return-void
.end method

.method public static f(Ljava/util/ArrayList;Ljava/util/List;)Ljava/util/List;
    .registers 3

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p1

    :cond_c
    move-object p0, p1

    check-cast p0, Ljava/util/Collection;

    if-eqz p0, :cond_19

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_18

    goto :goto_19

    :cond_18
    return-object p1

    :cond_19
    :goto_19
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public final a()Ljava/util/HashMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/util/HashSet<",
            "Lng/e;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lhh/g0;->g:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    return-object v0
.end method

.method public final b(Lfg/c;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    move-object/from16 v5, p2

    iput-object v5, v1, Lfg/c;->l:Ljava/lang/String;

    const/16 v5, 0xa

    const/16 v6, 0x3a

    const/16 v7, 0x30

    const/16 v8, 0x2f

    const/4 v9, 0x1

    const/4 v10, 0x2

    const/4 v11, 0x0

    if-eqz v2, :cond_8c

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v13

    if-nez v13, :cond_22

    goto :goto_8c

    :cond_22
    const/16 v13, 0x2e

    invoke-static {v2, v13}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v14

    if-eqz v14, :cond_90

    new-array v14, v9, [C

    aput-char v13, v14, v11

    const/4 v13, 0x6

    invoke-static {v2, v14, v13}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v13

    invoke-interface {v13, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-static {v14}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v9, v13}, Ldc/s;->e0(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    if-eqz v15, :cond_4a

    invoke-static {v15}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    goto :goto_4b

    :cond_4a
    const/4 v15, 0x0

    :goto_4b
    if-eqz v14, :cond_90

    if-eqz v15, :cond_90

    invoke-static {v14}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_90

    invoke-static {v15}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_90

    invoke-static {v14}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    add-int/2addr v2, v9

    iput v2, v1, Lfg/c;->j:I

    invoke-static {v15}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    add-int/2addr v2, v9

    iput v2, v1, Lfg/c;->k:I

    invoke-static {v10, v13}, Ldc/s;->e0(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_7c

    invoke-static {v2, v8}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_7c

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_7d

    :cond_7c
    const/4 v2, 0x0

    :goto_7d
    if-eqz v2, :cond_8c

    invoke-static {v2}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_8c

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    add-int/2addr v2, v9

    iput v2, v1, Lfg/c;->m:I

    :cond_8c
    :goto_8c
    move-object/from16 v2, p4

    goto/16 :goto_1a8

    :cond_90
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v13

    if-nez v13, :cond_97

    goto :goto_9f

    :cond_97
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v13

    invoke-virtual {v2, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    :goto_9f
    iget-object v13, v0, Lhh/g0;->n:Ljava/util/ArrayList;

    invoke-static {v2, v13}, Landroidx/lifecycle/s;->s(Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v12, 0x0

    :goto_a9
    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_ab
    if-ge v12, v2, :cond_8c

    invoke-virtual {v13, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    add-int/lit8 v12, v12, 0x1

    move-object/from16 v10, v16

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v11

    const/16 v8, 0x73

    const/16 v9, 0x65

    if-eq v11, v9, :cond_e1

    if-eq v11, v8, :cond_d1

    const/16 v9, 0xcab

    if-eq v11, v9, :cond_c8

    goto :goto_e9

    :cond_c8
    const-string v9, "ep"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1a0

    goto :goto_e9

    :cond_d1
    const-string v9, "s"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_da

    goto :goto_e9

    :cond_da
    const/16 v8, 0x2f

    const/4 v9, 0x1

    const/4 v10, 0x2

    const/4 v11, 0x0

    const/4 v15, 0x1

    goto :goto_ab

    :cond_e1
    const-string v9, "e"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1a0

    :goto_e9
    if-eqz v14, :cond_10c

    const/4 v9, 0x0

    :goto_ec
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-ge v9, v11, :cond_fd

    invoke-virtual {v10, v9}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-gt v7, v11, :cond_10c

    if-ge v11, v6, :cond_10c

    add-int/lit8 v9, v9, 0x1

    goto :goto_ec

    :cond_fd
    invoke-static {v5, v10}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    if-eqz v9, :cond_108

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    goto :goto_109

    :cond_108
    const/4 v9, 0x0

    :goto_109
    iput v9, v1, Lfg/c;->k:I

    goto :goto_12e

    :cond_10c
    if-eqz v15, :cond_12e

    const/4 v9, 0x0

    :goto_10f
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-ge v9, v11, :cond_120

    invoke-virtual {v10, v9}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-gt v7, v11, :cond_12e

    if-ge v11, v6, :cond_12e

    add-int/lit8 v9, v9, 0x1

    goto :goto_10f

    :cond_120
    invoke-static {v5, v10}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    if-eqz v9, :cond_12b

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    goto :goto_12c

    :cond_12b
    const/4 v9, 0x0

    :goto_12c
    iput v9, v1, Lfg/c;->j:I

    :cond_12e
    :goto_12e
    if-nez v14, :cond_199

    if-nez v15, :cond_199

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v9

    const/4 v11, 0x1

    if-le v9, v11, :cond_199

    invoke-static {v10, v8}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v9

    if-eqz v9, :cond_16a

    const/16 v9, 0x65

    invoke-static {v10, v9}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v11

    if-eqz v11, :cond_16a

    invoke-static {v8, v10, v10}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v9}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v8

    iget v11, v1, Lfg/c;->j:I

    invoke-static {v11, v8}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v8

    iput v8, v1, Lfg/c;->j:I

    invoke-static {v9, v10, v10}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0x2f

    invoke-static {v8, v9}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v8

    iget v9, v1, Lfg/c;->k:I

    invoke-static {v9, v8}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v8

    iput v8, v1, Lfg/c;->k:I

    goto :goto_199

    :cond_16a
    invoke-static {v10, v8}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v8

    if-eqz v8, :cond_17e

    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    iget v9, v1, Lfg/c;->j:I

    invoke-static {v9, v8}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v8

    iput v8, v1, Lfg/c;->j:I

    goto :goto_199

    :cond_17e
    const/16 v9, 0x65

    const/4 v11, 0x1

    invoke-static {v10, v9}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v8

    if-eqz v8, :cond_199

    invoke-virtual {v10, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0x2f

    invoke-static {v8, v9}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v8

    iget v9, v1, Lfg/c;->k:I

    invoke-static {v9, v8}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v8

    iput v8, v1, Lfg/c;->k:I

    :cond_199
    :goto_199
    const/16 v8, 0x2f

    const/4 v9, 0x1

    const/4 v10, 0x2

    const/4 v11, 0x0

    goto/16 :goto_a9

    :cond_1a0
    const/16 v8, 0x2f

    const/4 v9, 0x1

    const/4 v10, 0x2

    const/4 v11, 0x0

    const/4 v14, 0x1

    goto/16 :goto_ab

    :goto_1a8
    iput-object v2, v1, Lfg/c;->p:Ljava/lang/String;

    move-object/from16 v2, p7

    iput-object v2, v1, Lfg/c;->s:Ljava/lang/String;

    move-object/from16 v2, p8

    iput-object v2, v1, Lfg/c;->t:Ljava/lang/String;

    sget-object v2, Lhh/b;->a:Lcc/n;

    iget-object v2, v0, Lhh/g0;->j:Ljava/util/ArrayList;

    invoke-static {v2}, Lhh/b;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v1, Lfg/c;->c:Ljava/util/List;

    iget-object v2, v0, Lhh/g0;->k:Ljava/util/ArrayList;

    invoke-virtual {v1}, Lfg/c;->f()Ljava/util/List;

    move-result-object v8

    invoke-static {v2, v8}, Lhh/g0;->f(Ljava/util/ArrayList;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v1, Lfg/c;->d:Ljava/util/List;

    iget-object v2, v0, Lhh/g0;->l:Ljava/util/ArrayList;

    invoke-virtual {v1}, Lfg/c;->j()Ljava/util/List;

    move-result-object v8

    invoke-static {v2, v8}, Lhh/g0;->f(Ljava/util/ArrayList;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v1, Lfg/c;->e:Ljava/util/List;

    iget-object v2, v0, Lhh/g0;->m:Ljava/util/ArrayList;

    invoke-virtual {v1}, Lfg/c;->h()Ljava/util/List;

    move-result-object v8

    invoke-static {v2, v8}, Lhh/g0;->f(Ljava/util/ArrayList;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v1, Lfg/c;->n:Ljava/util/List;

    if-eqz v3, :cond_306

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1ea

    goto/16 :goto_306

    :cond_1ea
    const/4 v2, 0x0

    :goto_1eb
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v2, v8, :cond_2f8

    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-gt v7, v8, :cond_1fc

    if-ge v8, v6, :cond_1fc

    add-int/lit8 v2, v2, 0x1

    goto :goto_1eb

    :cond_1fc
    const-string v2, "+"

    const/4 v8, 0x0

    invoke-static {v3, v2, v8}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_223

    invoke-virtual {v3, v8}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-gt v7, v2, :cond_223

    if-ge v2, v6, :cond_223

    const/16 v2, 0x2b

    invoke-static {v3, v2}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_21e

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_21f

    :cond_21e
    const/4 v2, 0x0

    :goto_21f
    iput v2, v1, Lfg/c;->o:I

    goto/16 :goto_306

    :cond_223
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_22b

    move-object v2, v3

    goto :goto_233

    :cond_22b
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    :goto_233
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v8

    const/16 v9, 0x6d

    const/4 v10, 0x3

    const/16 v11, 0x11

    if-eq v8, v9, :cond_2ad

    const/16 v9, 0x74

    if-eq v8, v9, :cond_29f

    const/16 v9, 0xc2e

    if-eq v8, v9, :cond_290

    const/16 v9, 0xc9e

    if-eq v8, v9, :cond_283

    const v9, 0x2ea767

    if-eq v8, v9, :cond_276

    const v9, 0x367c25

    if-eq v8, v9, :cond_267

    const v9, 0x368396

    if-eq v8, v9, :cond_25a

    goto :goto_2b5

    :cond_25a
    const-string v8, "tvma"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_263

    goto :goto_2b5

    :cond_263
    iput v11, v1, Lfg/c;->o:I

    goto/16 :goto_306

    :cond_267
    const-string v8, "tv14"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_270

    goto :goto_2b5

    :cond_270
    const/16 v2, 0xe

    iput v2, v1, Lfg/c;->o:I

    goto/16 :goto_306

    :cond_276
    const-string v8, "e10+"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_27f

    goto :goto_2b5

    :cond_27f
    iput v5, v1, Lfg/c;->o:I

    goto/16 :goto_306

    :cond_283
    const-string v8, "ec"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_28c

    goto :goto_2b5

    :cond_28c
    iput v10, v1, Lfg/c;->o:I

    goto/16 :goto_306

    :cond_290
    const-string v8, "ao"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_299

    goto :goto_2b5

    :cond_299
    const/16 v2, 0x12

    iput v2, v1, Lfg/c;->o:I

    goto/16 :goto_306

    :cond_29f
    const-string v8, "t"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2a8

    goto :goto_2b5

    :cond_2a8
    const/16 v2, 0xd

    iput v2, v1, Lfg/c;->o:I

    goto :goto_306

    :cond_2ad
    const-string v8, "m"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2f5

    :goto_2b5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v8, 0x0

    :goto_2bb
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v9

    if-ge v8, v9, :cond_2cf

    invoke-virtual {v3, v8}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-gt v7, v9, :cond_2cc

    if-ge v9, v6, :cond_2cc

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2cc
    add-int/lit8 v8, v8, 0x1

    goto :goto_2bb

    :cond_2cf
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_306

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_306

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-gt v10, v3, :cond_2eb

    const/16 v5, 0x1e

    if-ge v3, v5, :cond_2eb

    move-object v12, v2

    goto :goto_2ec

    :cond_2eb
    const/4 v12, 0x0

    :goto_2ec
    if-eqz v12, :cond_306

    invoke-virtual {v12}, Ljava/lang/Number;->intValue()I

    move-result v2

    iput v2, v1, Lfg/c;->o:I

    goto :goto_306

    :cond_2f5
    iput v11, v1, Lfg/c;->o:I

    goto :goto_306

    :cond_2f8
    invoke-static {v5, v3}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_303

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_304

    :cond_303
    const/4 v2, 0x0

    :goto_304
    iput v2, v1, Lfg/c;->o:I

    :cond_306
    :goto_306
    if-eqz v4, :cond_381

    const/16 v9, 0x2f

    invoke-static {v4, v9}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v2

    const-wide/16 v5, 0x0

    if-eqz v2, :cond_37b

    const/4 v11, 0x1

    new-array v2, v11, [C

    const/16 v16, 0x0

    aput-char v9, v2, v16

    const/4 v3, 0x2

    invoke-static {v4, v2, v3}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_32d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_345

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_32d

    :cond_345
    const/4 v8, 0x0

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/4 v11, 0x1

    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isDigitsOnly(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_381

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_381

    invoke-static {v3}, Landroid/text/TextUtils;->isDigitsOnly(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_381

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_381

    :try_start_36b
    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v5
    :try_end_36f
    .catch Ljava/lang/NumberFormatException; {:try_start_36b .. :try_end_36f} :catch_36f

    :catch_36f
    const-wide/high16 v7, 0x4024000000000000L    # 10.0

    mul-double v5, v5, v7

    :try_start_373
    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v7
    :try_end_377
    .catch Ljava/lang/NumberFormatException; {:try_start_373 .. :try_end_377} :catch_377

    :catch_377
    div-double/2addr v5, v7

    iput-wide v5, v1, Lfg/c;->q:D

    return-void

    :cond_37b
    :try_start_37b
    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v5
    :try_end_37f
    .catch Ljava/lang/NumberFormatException; {:try_start_37b .. :try_end_37f} :catch_37f

    :catch_37f
    iput-wide v5, v1, Lfg/c;->q:D

    :cond_381
    return-void
.end method

.method public final c(Ljava/io/BufferedReader;)I
    .registers 21

    move-object/from16 v1, p0

    iget-object v0, v1, Lhh/g0;->a:Lhh/o;

    iget-object v2, v0, Lhh/o;->j:Lag/z;

    iget-object v3, v0, Lhh/o;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    sget-object v4, Lvh/h1;->a:Lvh/h1;

    move-object/from16 v5, p1

    invoke-static {v4, v5}, Lvh/h1;->d(Lvh/h1;Ljava/io/BufferedReader;)Lkh/b;

    move-result-object v4

    iget-object v5, v4, Lkh/b;->a:Lorg/xmlpull/v1/XmlPullParser;

    iget-object v6, v1, Lhh/g0;->e:Lpc/q;

    const/4 v7, 0x1

    iget-object v8, v1, Lhh/g0;->w:Ljava/lang/String;

    if-nez v6, :cond_73

    :try_start_19
    iget-object v10, v0, Lhh/o;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v10}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_24
    :goto_24
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_47

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, Lcc/o;

    iget-object v13, v13, Lcc/o;->b:Ljava/lang/Object;

    iget-object v14, v1, Lhh/g0;->d:Lhh/z;

    iget-object v14, v14, Lhh/z;->h:Ljava/lang/String;

    invoke-static {v13, v14}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_24

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_24

    :catchall_41
    move-exception v0

    goto/16 :goto_2d9

    :catch_44
    move-exception v0

    goto/16 :goto_28a

    :cond_47
    new-instance v10, Ljava/util/ArrayList;

    invoke-static {v11}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v12

    invoke-direct {v10, v12}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v12

    const/4 v13, 0x0

    :goto_55
    if-ge v13, v12, :cond_6e

    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    add-int/lit8 v13, v13, 0x1

    check-cast v14, Lcc/o;

    iget-object v15, v14, Lcc/o;->c:Ljava/lang/Object;

    iget-object v14, v14, Lcc/o;->a:Ljava/lang/Object;

    const/16 p1, 0x0

    new-instance v9, Lcc/j;

    invoke-direct {v9, v15, v14}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_55

    :cond_6e
    const/16 p1, 0x0

    iput-object v10, v1, Lhh/g0;->x:Ljava/lang/Object;

    goto :goto_75

    :cond_73
    const/16 p1, 0x0

    :goto_75
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v9

    const/4 v10, 0x2

    if-eq v9, v7, :cond_a1

    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v9

    if-ne v9, v10, :cond_9d

    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "channel"

    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_92

    invoke-virtual {v1, v4}, Lhh/g0;->d(Lkh/b;)V

    goto :goto_9d

    :cond_92
    const-string v10, "programme"

    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9d

    invoke-virtual {v1, v4}, Lhh/g0;->e(Lkh/b;)V

    :cond_9d
    :goto_9d
    invoke-virtual {v4}, Lkh/b;->next()I

    goto :goto_75

    :cond_a1
    if-nez v6, :cond_286

    iget-object v5, v1, Lhh/g0;->f:Lpc/r;

    if-eqz v5, :cond_a9

    goto/16 :goto_286

    :cond_a9
    iget-object v5, v1, Lhh/g0;->u:Lhh/g0$a;

    const-string v6, ""

    sget-object v9, Ldc/v;->a:Ldc/v;

    invoke-virtual {v5, v6, v9}, Lhh/g0$a;->a(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v5, Ldh/i;

    invoke-direct {v5, v1, v7}, Ldh/i;-><init>(Ljava/lang/Object;I)V

    new-instance v6, Lcc/n;

    invoke-direct {v6, v5}, Lcc/n;-><init>(Lpc/a;)V

    iget-object v5, v1, Lhh/g0;->i:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/HashMap;

    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_cc
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1b8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    new-instance v12, Lcg/h;

    invoke-direct {v12, v9, v7}, Lcg/h;-><init>(Ljava/lang/String;I)V

    new-instance v9, Lcc/n;

    invoke-direct {v9, v12}, Lcc/n;-><init>(Lpc/a;)V
    :try_end_ee
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_ee} :catch_44
    .catchall {:try_start_19 .. :try_end_ee} :catchall_41

    iget v12, v1, Lhh/g0;->v:I

    if-ltz v12, :cond_135

    :try_start_f2
    invoke-virtual {v1}, Lhh/g0;->a()Ljava/util/HashMap;

    move-result-object v13

    invoke-virtual {v13, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/HashSet;

    if-eqz v13, :cond_135

    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_102
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_135

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lng/e;

    invoke-virtual {v9}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    if-eqz v15, :cond_133

    iget-object v14, v14, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v16

    if-nez v16, :cond_11f

    goto :goto_127

    :cond_11f
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-virtual {v14, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    :goto_127
    new-instance v7, Lhh/h0;

    invoke-direct {v7, v15}, Lhh/h0;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v14, v7}, Lag/z;->f(Ljava/lang/Object;Lpc/a;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7, v15}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    :cond_133
    const/4 v7, 0x1

    goto :goto_102

    :cond_135
    if-eq v12, v10, :cond_1b2

    iget-object v7, v1, Lhh/g0;->h:Lcc/n;

    invoke-virtual {v7}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/HashMap;

    invoke-virtual {v7, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/HashSet;

    if-eqz v7, :cond_1b2

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_150
    :goto_150
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_176

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    move-object v14, v13

    check-cast v14, Lng/e;

    invoke-virtual {v1}, Lhh/g0;->a()Ljava/util/HashMap;

    move-result-object v15

    invoke-virtual {v15, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/util/HashSet;

    if-eqz v15, :cond_16a

    goto :goto_16c

    :cond_16a
    sget-object v15, Ldc/u;->a:Ldc/u;

    :goto_16c
    invoke-interface {v15, v14}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_150

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_150

    :cond_176
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v11, 0x0

    :goto_17b
    if-ge v11, v7, :cond_1b2

    invoke-virtual {v12, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v11, v11, 0x1

    check-cast v13, Lng/e;

    invoke-virtual {v9}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    if-eqz v14, :cond_1ae

    iget-object v13, v13, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v15

    if-nez v15, :cond_196

    goto :goto_19e

    :cond_196
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v15

    invoke-virtual {v13, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    :goto_19e
    new-instance v15, Lah/j3;

    const/4 v10, 0x1

    const/16 v17, 0x2

    invoke-direct {v15, v14, v10}, Lah/j3;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v2, v13, v15}, Lag/z;->f(Ljava/lang/Object;Lpc/a;)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v10, v14}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    goto :goto_1b0

    :cond_1ae
    const/16 v17, 0x2

    :goto_1b0
    const/4 v10, 0x2

    goto :goto_17b

    :cond_1b2
    const/16 v17, 0x2

    const/4 v7, 0x1

    const/4 v10, 0x2

    goto/16 :goto_cc

    :cond_1b8
    const/16 v17, 0x2

    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-wide v9, v1, Lhh/g0;->q:J

    const-wide/16 v11, 0x0

    cmp-long v2, v9, v11

    if-gez v2, :cond_1e3

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ": no data in source. "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1df
    .catch Ljava/lang/Exception; {:try_start_f2 .. :try_end_1df} :catch_44
    .catchall {:try_start_f2 .. :try_end_1df} :catchall_41

    invoke-virtual {v4}, Lkh/b;->close()V

    return v17

    :cond_1e3
    :try_start_1e3
    iget-wide v13, v1, Lhh/g0;->r:J

    move-wide/from16 v17, v11

    iget-wide v11, v0, Lhh/o;->b:J
    :try_end_1e9
    .catch Ljava/lang/Exception; {:try_start_1e3 .. :try_end_1e9} :catch_44
    .catchall {:try_start_1e3 .. :try_end_1e9} :catchall_41

    const-string v0, "  "

    const-string v2, "-"

    cmp-long v5, v9, v11

    if-gtz v5, :cond_257

    cmp-long v5, v11, v13

    if-gtz v5, :cond_257

    :try_start_1f5
    iget-wide v9, v1, Lhh/g0;->s:J

    cmp-long v5, v9, v17

    if-gez v5, :cond_21b

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ": no matched data in source. "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z
    :try_end_216
    .catch Ljava/lang/Exception; {:try_start_1f5 .. :try_end_216} :catch_44
    .catchall {:try_start_1f5 .. :try_end_216} :catchall_41

    invoke-virtual {v4}, Lkh/b;->close()V

    const/4 v0, 0x4

    return v0

    :cond_21b
    :try_start_21b
    iget-wide v5, v1, Lhh/g0;->t:J
    :try_end_21d
    .catch Ljava/lang/Exception; {:try_start_21b .. :try_end_21d} :catch_44
    .catchall {:try_start_21b .. :try_end_21d} :catchall_41

    cmp-long v7, v9, v11

    if-gtz v7, :cond_229

    cmp-long v7, v11, v5

    if-gtz v7, :cond_229

    invoke-virtual {v4}, Lkh/b;->close()V

    return p1

    :cond_229
    :try_start_229
    invoke-static {v9, v10}, Lvh/j1;->c(J)Ljava/lang/String;

    move-result-object v5

    iget-wide v6, v1, Lhh/g0;->t:J

    invoke-static {v6, v7}, Lvh/j1;->c(J)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ": matched data range: "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z
    :try_end_253
    .catch Ljava/lang/Exception; {:try_start_229 .. :try_end_253} :catch_44
    .catchall {:try_start_229 .. :try_end_253} :catchall_41

    invoke-virtual {v4}, Lkh/b;->close()V

    return p1

    :cond_257
    :try_start_257
    invoke-static {v9, v10}, Lvh/j1;->c(J)Ljava/lang/String;

    move-result-object v5

    iget-wide v6, v1, Lhh/g0;->r:J

    invoke-static {v6, v7}, Lvh/j1;->c(J)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ": data range: "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z
    :try_end_281
    .catch Ljava/lang/Exception; {:try_start_257 .. :try_end_281} :catch_44
    .catchall {:try_start_257 .. :try_end_281} :catchall_41

    invoke-virtual {v4}, Lkh/b;->close()V

    const/4 v0, 0x3

    return v0

    :cond_286
    :goto_286
    invoke-virtual {v4}, Lkh/b;->close()V

    return p1

    :goto_28a
    :try_start_28a
    instance-of v2, v0, Ljava/net/SocketTimeoutException;

    if-eqz v2, :cond_29c

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f130190

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_2bc

    :cond_29c
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_2bc
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ": ERR:"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2d3
    .catchall {:try_start_28a .. :try_end_2d3} :catchall_41

    invoke-virtual {v4}, Lkh/b;->close()V

    const/16 v16, 0x1

    return v16

    :goto_2d9
    invoke-virtual {v4}, Lkh/b;->close()V

    throw v0
.end method

.method public final d(Lkh/b;)V
    .registers 13

    iget-object v0, p0, Lhh/g0;->a:Lhh/o;

    iget-object v0, v0, Lhh/o;->k:Ljava/util/concurrent/ConcurrentSkipListSet;

    iget-object v1, p1, Lkh/b;->a:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v2, 0x0

    const-string v3, "id"

    invoke-interface {v1, v2, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1a6

    invoke-static {v3}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_16

    goto :goto_17

    :cond_16
    move-object v3, v2

    :goto_17
    if-nez v3, :cond_1b

    goto/16 :goto_1a6

    :cond_1b
    iget-object v4, p0, Lhh/g0;->b:Lhh/o$a;

    iget-object v5, p0, Lhh/g0;->e:Lpc/q;

    if-nez v5, :cond_d5

    iget-boolean v6, p0, Lhh/g0;->y:Z

    if-eqz v6, :cond_26

    goto :goto_2c

    :cond_26
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_2e

    :goto_2c
    move-object v6, v3

    goto :goto_36

    :cond_2e
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    :goto_36
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_3e

    move-object v7, v3

    goto :goto_46

    :cond_3e
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    :goto_46
    iget-object v8, p0, Lhh/g0;->z:Ljava/util/HashMap;

    invoke-virtual {v8, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-nez v9, :cond_56

    new-instance v9, Ljava/util/LinkedHashSet;

    invoke-direct {v9}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-virtual {v8, v7, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_56
    check-cast v9, Ljava/util/Set;

    invoke-interface {v9, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget v7, p0, Lhh/g0;->v:I

    if-ltz v7, :cond_98

    iget-object v7, v4, Lhh/o$a;->c:Ljava/util/HashMap;

    invoke-virtual {v7, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    if-eqz v7, :cond_98

    check-cast v7, Ljava/lang/Iterable;

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_6f
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_98

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lng/e;

    invoke-virtual {p0}, Lhh/g0;->a()Ljava/util/HashMap;

    move-result-object v9

    invoke-interface {v9, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-nez v10, :cond_8d

    new-instance v10, Ljava/util/HashSet;

    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v9, v3, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8d
    check-cast v10, Ljava/util/HashSet;

    invoke-virtual {v10, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object v8, v8, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v0, v8}, Ljava/util/concurrent/ConcurrentSkipListSet;->add(Ljava/lang/Object;)Z

    goto :goto_6f

    :cond_98
    iget-object v7, p0, Lhh/g0;->x:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Iterable;

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_a0
    :goto_a0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_d5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcc/j;

    iget-object v9, v8, Lcc/j;->a:Ljava/lang/Object;

    iget-object v8, v8, Lcc/j;->b:Ljava/lang/Object;

    invoke-static {v9, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_a0

    invoke-virtual {p0}, Lhh/g0;->a()Ljava/util/HashMap;

    move-result-object v9

    invoke-interface {v9, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-nez v10, :cond_c8

    new-instance v10, Ljava/util/HashSet;

    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v9, v3, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c8
    check-cast v10, Ljava/util/HashSet;

    invoke-virtual {v10, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    check-cast v8, Lng/e;

    iget-object v8, v8, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v0, v8}, Ljava/util/concurrent/ConcurrentSkipListSet;->add(Ljava/lang/Object;)Z

    goto :goto_a0

    :cond_d5
    move-object v0, v2

    move-object v6, v0

    :goto_d7
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v7

    const/4 v8, 0x1

    if-eq v7, v8, :cond_1a6

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v7

    const/4 v8, 0x2

    if-eq v7, v8, :cond_100

    const/4 v8, 0x3

    if-eq v7, v8, :cond_ea

    goto/16 :goto_1a1

    :cond_ea
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "channel"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1a1

    if-eqz v5, :cond_1a6

    if-nez v0, :cond_fc

    sget-object v0, Ldc/u;->a:Ldc/u;

    :cond_fc
    invoke-interface {v5, v3, v0, v6}, Lpc/q;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_100
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "display-name"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_174

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v7

    const/4 v8, 0x4

    if-ne v7, v8, :cond_1a1

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    if-eqz v5, :cond_12d

    if-nez v0, :cond_128

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :cond_128
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1a1

    :cond_12d
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_134

    goto :goto_13c

    :cond_134
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    :goto_13c
    iget-object v8, v4, Lhh/o$a;->b:Ljava/util/HashMap;

    invoke-virtual {v8, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    if-eqz v7, :cond_1a1

    check-cast v7, Ljava/lang/Iterable;

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_14c
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1a1

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lng/e;

    iget-object v9, p0, Lhh/g0;->h:Lcc/n;

    invoke-virtual {v9}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/HashMap;

    invoke-interface {v9, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-nez v10, :cond_16e

    new-instance v10, Ljava/util/HashSet;

    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v9, v3, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_16e
    check-cast v10, Ljava/util/HashSet;

    invoke-virtual {v10, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_14c

    :cond_174
    const-string v8, "icon"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1a1

    const-string v7, "src"

    invoke-interface {v1, v2, v7}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_18b

    const/16 v8, 0x7c

    invoke-static {v7, v8}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v7

    goto :goto_18c

    :cond_18b
    move-object v7, v2

    :goto_18c
    invoke-static {v7}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_1a1

    if-eqz v5, :cond_196

    move-object v6, v7

    goto :goto_1a1

    :cond_196
    iget-object v8, p0, Lhh/g0;->i:Lcc/n;

    invoke-virtual {v8}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/HashMap;

    invoke-interface {v8, v3, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1a1
    :goto_1a1
    invoke-virtual {p1}, Lkh/b;->next()I

    goto/16 :goto_d7

    :cond_1a6
    :goto_1a6
    return-void
.end method

.method public final e(Lkh/b;)V
    .registers 35

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Lkh/b;->a:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v9, 0x0

    const-string v3, "channel"

    invoke-interface {v2, v9, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_11

    goto/16 :goto_657

    :cond_11
    const-string v3, "start"

    invoke-interface {v2, v9, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1f

    goto/16 :goto_657

    :cond_1f
    invoke-static {v3}, Lvh/r;->c(Ljava/lang/String;)J

    move-result-wide v13

    iget-wide v3, v0, Lhh/g0;->q:J

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-ltz v7, :cond_2f

    cmp-long v7, v3, v13

    if-lez v7, :cond_31

    :cond_2f
    iput-wide v13, v0, Lhh/g0;->q:J

    :cond_31
    iget-wide v3, v0, Lhh/g0;->r:J

    cmp-long v7, v3, v5

    if-ltz v7, :cond_3b

    cmp-long v7, v3, v13

    if-gez v7, :cond_3d

    :cond_3b
    iput-wide v13, v0, Lhh/g0;->r:J

    :cond_3d
    iget-object v3, v0, Lhh/g0;->o:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    iget-object v4, v0, Lhh/g0;->a:Lhh/o;

    const/4 v7, 0x2

    iget-object v8, v0, Lhh/g0;->f:Lpc/r;

    if-nez v8, :cond_dd

    iget v11, v0, Lhh/g0;->v:I

    if-ltz v11, :cond_5c

    invoke-virtual {v0}, Lhh/g0;->a()Ljava/util/HashMap;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/HashSet;

    if-eqz v12, :cond_5f

    invoke-static {v12, v3}, Ldc/p;->P(Ljava/lang/Iterable;Ljava/util/Collection;)V

    :cond_5c
    move-wide/from16 v16, v5

    goto :goto_9d

    :cond_5f
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v12

    if-nez v12, :cond_67

    move-object v12, v10

    goto :goto_6f

    :cond_67
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    :goto_6f
    iget-object v15, v0, Lhh/g0;->z:Ljava/util/HashMap;

    invoke-virtual {v15, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Set;

    if-eqz v12, :cond_5c

    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_7d
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_5c

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    move-wide/from16 v16, v5

    invoke-virtual {v0}, Lhh/g0;->a()Ljava/util/HashMap;

    move-result-object v5

    invoke-virtual {v5, v15}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/HashSet;

    if-eqz v5, :cond_9a

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_9a
    move-wide/from16 v5, v16

    goto :goto_7d

    :goto_9d
    if-eq v11, v7, :cond_d5

    iget-object v5, v0, Lhh/g0;->h:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/HashMap;

    invoke-virtual {v5, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/HashSet;

    if-eqz v5, :cond_d5

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_b3
    :goto_b3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_d5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lng/e;

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_b3

    if-nez v11, :cond_d1

    iget-object v12, v4, Lhh/o;->k:Ljava/util/concurrent/ConcurrentSkipListSet;

    iget-object v15, v6, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v12, v15}, Ljava/util/concurrent/ConcurrentSkipListSet;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_b3

    :cond_d1
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b3

    :cond_d5
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_df

    goto/16 :goto_657

    :cond_dd
    move-wide/from16 v16, v5

    :cond_df
    iget-wide v5, v0, Lhh/g0;->s:J

    cmp-long v11, v5, v16

    if-ltz v11, :cond_e9

    cmp-long v11, v5, v13

    if-lez v11, :cond_eb

    :cond_e9
    iput-wide v13, v0, Lhh/g0;->s:J

    :cond_eb
    iget-wide v5, v0, Lhh/g0;->t:J

    cmp-long v11, v5, v16

    if-ltz v11, :cond_f5

    cmp-long v11, v5, v13

    if-gez v11, :cond_f7

    :cond_f5
    iput-wide v13, v0, Lhh/g0;->t:J

    :cond_f7
    const-string v5, "stop"

    invoke-interface {v2, v9, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_105

    goto/16 :goto_657

    :cond_105
    invoke-static {v5}, Lvh/r;->c(Ljava/lang/String;)J

    move-result-wide v15

    if-nez v8, :cond_136

    iget-wide v4, v4, Lhh/o;->b:J

    const-wide v11, 0x1cf7c5800L

    sub-long v17, v4, v11

    add-long/2addr v4, v11

    cmp-long v6, v13, v4

    if-gtz v6, :cond_657

    cmp-long v6, v17, v13

    if-gtz v6, :cond_657

    cmp-long v6, v15, v4

    if-gtz v6, :cond_657

    cmp-long v4, v17, v15

    if-gtz v4, :cond_657

    cmp-long v4, v15, v13

    if-gez v4, :cond_12b

    goto/16 :goto_657

    :cond_12b
    const v4, 0xe678

    int-to-long v4, v4

    add-long/2addr v4, v13

    cmp-long v6, v15, v4

    if-gtz v6, :cond_136

    goto/16 :goto_657

    :cond_136
    iget-object v4, v0, Lhh/g0;->j:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    iget-object v5, v0, Lhh/g0;->l:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    iget-object v6, v0, Lhh/g0;->k:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    iget-object v11, v0, Lhh/g0;->m:Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->clear()V

    iget-object v12, v0, Lhh/g0;->p:Lih/a;

    iget-object v9, v12, Lih/a;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v9}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v17

    check-cast v17, Ljava/lang/Iterable;

    invoke-interface/range {v17 .. v17}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_158
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_16f

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v7, v18

    check-cast v7, Lih/a$a;

    iget-object v1, v12, Lih/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, p1

    const/4 v7, 0x2

    goto :goto_158

    :cond_16f
    invoke-virtual {v9}, Ljava/util/LinkedHashMap;->clear()V

    iget-object v1, v12, Lih/a;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    const/4 v9, 0x1

    if-eqz v8, :cond_17c

    const/4 v7, 0x1

    goto :goto_17d

    :cond_17c
    const/4 v7, 0x0

    :goto_17d
    move-object/from16 v25, v3

    move-object/from16 v23, v4

    move-object/from16 v22, v5

    move-object/from16 v21, v6

    move/from16 v17, v7

    move-object/from16 v24, v12

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v12, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    :goto_195
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    if-eq v1, v9, :cond_657

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    const-string v9, "rating"

    move-object/from16 v28, v3

    const-string v3, "star-rating"

    move-object/from16 v29, v4

    const/4 v4, 0x2

    if-eq v1, v4, :cond_36c

    const/4 v4, 0x3

    if-eq v1, v4, :cond_1c6

    move-object/from16 v1, v21

    move/from16 v21, v12

    move-object v12, v1

    move-wide/from16 v26, v13

    move-object/from16 v13, v25

    move-object/from16 v25, v29

    move-wide/from16 v29, v15

    move-wide/from16 v14, v26

    move-object/from16 v1, v24

    const/16 v26, 0x0

    const/16 v27, 0x1

    :goto_1c2
    move-object/from16 v24, v2

    goto/16 :goto_5e0

    :cond_1c6
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v4

    move-object/from16 v30, v5

    const v5, -0x39be64e4

    if-eq v4, v5, :cond_234

    const v5, -0x37ea4e63

    if-eq v4, v5, :cond_21d

    const v5, 0x18c5b578

    if-eq v4, v5, :cond_1fa

    :goto_1df
    move-object/from16 v1, v21

    move/from16 v21, v12

    move-object v12, v1

    move-object/from16 v1, v24

    move-object/from16 v5, v30

    const/16 v26, 0x0

    const/16 v27, 0x1

    move-object/from16 v24, v2

    move-wide/from16 v31, v13

    move-object/from16 v13, v25

    move-object/from16 v25, v29

    move-wide/from16 v29, v15

    move-wide/from16 v14, v31

    goto/16 :goto_5e0

    :cond_1fa
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_201

    goto :goto_1df

    :cond_201
    move-object/from16 v1, v21

    move/from16 v21, v12

    move-object v12, v1

    move-object/from16 v1, v24

    move-object/from16 v3, v28

    move-object/from16 v4, v29

    move-object/from16 v5, v30

    const/16 v18, 0x0

    :goto_210
    const/16 v26, 0x0

    const/16 v27, 0x1

    move-object/from16 v24, v2

    move-wide/from16 v29, v15

    move-wide v14, v13

    move-object/from16 v13, v25

    goto/16 :goto_641

    :cond_21d
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_224

    goto :goto_1df

    :cond_224
    move-object/from16 v1, v21

    move/from16 v21, v12

    move-object v12, v1

    move-object/from16 v1, v24

    move-object/from16 v3, v28

    move-object/from16 v4, v29

    move-object/from16 v5, v30

    const/16 v19, 0x0

    goto :goto_210

    :cond_234
    const-string v3, "programme"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_23d

    goto :goto_1df

    :cond_23d
    invoke-virtual/range {v24 .. v24}, Lih/a;->c()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_247
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_25e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lih/a$a;

    iget-object v3, v2, Lih/a$a;->a:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_247

    iget-object v1, v2, Lih/a$a;->a:Ljava/lang/String;

    goto :goto_260

    :cond_25e
    const-string v1, ""

    :goto_260
    if-eqz v8, :cond_26e

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v8, v10, v2, v3, v1}, Lpc/r;->a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_26e
    const-string v2, "://"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_279

    goto/16 :goto_657

    :cond_279
    invoke-virtual/range {v24 .. v24}, Lih/a;->c()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_283
    :goto_283
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_29f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lih/a$a;

    iget-object v5, v4, Lih/a$a;->c:Ljava/lang/String;

    if-eqz v5, :cond_283

    invoke-static {v5}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_29a

    goto :goto_283

    :cond_29a
    iget-object v2, v4, Lih/a$a;->c:Ljava/lang/String;

    move-object/from16 v19, v2

    goto :goto_2a1

    :cond_29f
    const/16 v19, 0x0

    :goto_2a1
    invoke-virtual/range {v24 .. v24}, Lih/a;->c()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2ab
    :goto_2ab
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2c5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lih/a$a;

    iget-object v5, v4, Lih/a$a;->b:Ljava/lang/String;

    if-eqz v5, :cond_2ab

    invoke-static {v5}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2c2

    goto :goto_2ab

    :cond_2c2
    iget-object v2, v4, Lih/a$a;->b:Ljava/lang/String;

    goto :goto_2c6

    :cond_2c5
    const/4 v2, 0x0

    :goto_2c6
    invoke-virtual/range {v25 .. v25}, Ljava/util/ArrayList;->size()I

    move-result v4

    iget-object v9, v0, Lhh/g0;->u:Lhh/g0$a;

    const/4 v5, 0x1

    if-ne v4, v5, :cond_31e

    invoke-static/range {v25 .. v25}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lng/e;

    new-instance v11, Lfg/c;

    iget-object v4, v3, Lng/e;->a:Ljava/lang/String;

    move-object/from16 v18, v1

    move-object/from16 v17, v4

    invoke-direct/range {v11 .. v19}, Lfg/c;-><init>(IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object v1, v11

    move-object/from16 v8, v20

    move-object/from16 v4, v29

    move-object/from16 v5, v30

    move-object v11, v3

    move-object/from16 v3, v28

    invoke-virtual/range {v0 .. v8}, Lhh/g0;->b(Lfg/c;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v9, Lhh/g0$a;->a:Ljava/lang/String;

    invoke-virtual {v0, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2fb

    iget v0, v9, Lhh/g0$a;->c:I

    const/16 v2, 0x3e8

    if-lt v0, v2, :cond_2fe

    :cond_2fb
    invoke-virtual {v9}, Lhh/g0$a;->b()V

    :cond_2fe
    iput-object v10, v9, Lhh/g0$a;->a:Ljava/lang/String;

    iget-object v0, v9, Lhh/g0$a;->b:Ljava/util/HashMap;

    invoke-virtual {v0, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_310

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, v11, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_310
    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v0, v9, Lhh/g0$a;->c:I

    const/16 v27, 0x1

    add-int/lit8 v0, v0, 0x1

    iput v0, v9, Lhh/g0$a;->c:I

    return-void

    :cond_31e
    move-object/from16 v18, v1

    move-object/from16 v8, v20

    move-object/from16 v4, v29

    move-object/from16 v5, v30

    new-instance v1, Lfg/c;

    const-string v17, ""

    move-object v11, v1

    invoke-direct/range {v11 .. v19}, Lfg/c;-><init>(IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v12, 0x2

    const/16 v26, 0x0

    move-object/from16 v0, p0

    move-object/from16 v13, v25

    move-object/from16 v3, v28

    invoke-virtual/range {v0 .. v8}, Lhh/g0;->b(Lfg/c;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-static {v13}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-static {v2}, Ldc/a0;->c(I)I

    move-result v2

    const/16 v3, 0x10

    if-ge v2, v3, :cond_34a

    const/16 v2, 0x10

    :cond_34a
    invoke-direct {v0, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_352
    if-ge v3, v2, :cond_368

    invoke-virtual {v13, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    move-object v5, v4

    check-cast v5, Lng/e;

    iget-object v5, v5, Lng/e;->a:Ljava/lang/String;

    const/4 v6, 0x0

    invoke-static {v1, v5, v6, v12}, Lfg/c;->b(Lfg/c;Ljava/lang/String;Lag/a0;I)Lfg/c;

    move-result-object v5

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_352

    :cond_368
    invoke-virtual {v9, v10, v0}, Lhh/g0$a;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void

    :cond_36c
    move v1, v12

    move-object/from16 v4, v29

    const/4 v12, 0x2

    const/16 v26, 0x0

    const/16 v27, 0x1

    move-wide/from16 v29, v15

    move-wide v14, v13

    move-object/from16 v13, v25

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v16

    const/4 v12, 0x4

    sparse-switch v16, :sswitch_data_658

    move-object/from16 v3, v22

    goto/16 :goto_3f8

    :sswitch_389
    const-string v3, "country"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_39b

    :cond_391
    :goto_391
    move-object/from16 v25, v4

    move-object/from16 v12, v21

    move/from16 v21, v1

    move-object/from16 v1, v24

    goto/16 :goto_1c2

    :cond_39b
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    if-ne v0, v12, :cond_391

    if-nez v8, :cond_391

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_391

    :sswitch_3ab
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b2

    goto :goto_391

    :cond_3b2
    if-nez v8, :cond_391

    move-object/from16 v12, v21

    move-object/from16 v3, v28

    const/16 v18, 0x1

    :goto_3ba
    move/from16 v21, v1

    move-object/from16 v1, v24

    move-object/from16 v24, v2

    goto/16 :goto_641

    :sswitch_3c2
    const-string v3, "director"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3cb

    goto :goto_391

    :cond_3cb
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    if-ne v0, v12, :cond_391

    if-nez v8, :cond_391

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v3, v22

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_391

    :sswitch_3dd
    move-object/from16 v3, v22

    const-string v9, "value"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3ea

    :cond_3e7
    :goto_3e7
    move-object/from16 v22, v3

    goto :goto_391

    :cond_3ea
    if-nez v8, :cond_3e7

    if-eqz v18, :cond_3ff

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    if-ne v0, v12, :cond_3ff

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v6

    :goto_3f8
    move-object/from16 v22, v3

    move-object/from16 v12, v21

    move-object/from16 v3, v28

    goto :goto_3ba

    :cond_3ff
    if-eqz v19, :cond_3e7

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    if-ne v0, v12, :cond_3e7

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v5

    goto :goto_3f8

    :sswitch_40c
    move-object/from16 v3, v22

    const-string v9, "title"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_417

    goto :goto_3e7

    :cond_417
    invoke-static/range {p1 .. p1}, Lih/a;->a(Lkh/b;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v9

    if-ne v9, v12, :cond_434

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_434

    move-object/from16 v12, v24

    invoke-virtual {v12, v0}, Lih/a;->b(Ljava/lang/String;)Lih/a$a;

    move-result-object v0

    iput-object v9, v0, Lih/a$a;->a:Ljava/lang/String;

    goto :goto_436

    :cond_434
    move-object/from16 v12, v24

    :goto_436
    move-object/from16 v22, v21

    move/from16 v21, v1

    move-object v1, v12

    move-object/from16 v12, v22

    move-object/from16 v24, v2

    move-object/from16 v22, v3

    :goto_441
    move-object/from16 v25, v4

    goto/16 :goto_5e0

    :sswitch_445
    move-object/from16 v3, v22

    move-object/from16 v9, v24

    const-string v12, "actor"

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_45e

    move-object/from16 v24, v2

    move-object/from16 v22, v3

    move-object/from16 v25, v4

    move-object/from16 v12, v21

    move/from16 v21, v1

    :goto_45b
    move-object v1, v9

    goto/16 :goto_5e0

    :cond_45e
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    const/4 v12, 0x4

    if-ne v0, v12, :cond_479

    if-nez v8, :cond_479

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v12, v21

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_470
    move/from16 v21, v1

    :cond_472
    :goto_472
    move-object/from16 v24, v2

    move-object/from16 v22, v3

    :goto_476
    move-object/from16 v25, v4

    goto :goto_45b

    :cond_479
    move-object/from16 v12, v21

    goto :goto_470

    :sswitch_47c
    move-object/from16 v12, v21

    move-object/from16 v3, v22

    move-object/from16 v9, v24

    move/from16 v21, v1

    const-string v1, "category"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_48d

    :goto_48c
    goto :goto_472

    :cond_48d
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_472

    if-nez v8, :cond_472

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, v23

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_472

    :sswitch_4a0
    move-object/from16 v12, v21

    move-object/from16 v3, v22

    move-object/from16 v9, v24

    move/from16 v21, v1

    const-string v1, "tmdb"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4b1

    goto :goto_48c

    :cond_4b1
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_472

    if-nez v8, :cond_472

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :goto_4c2
    move-object/from16 v24, v2

    move-object/from16 v22, v3

    :goto_4c6
    move-object v1, v9

    :goto_4c7
    move-object/from16 v3, v28

    goto/16 :goto_641

    :sswitch_4cb
    move-object/from16 v12, v21

    move-object/from16 v3, v22

    move-object/from16 v9, v24

    move/from16 v21, v1

    const-string v1, "icon"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4dc

    goto :goto_472

    :cond_4dc
    if-nez v8, :cond_472

    if-nez v4, :cond_472

    const-string v0, "src"

    const/4 v1, 0x0

    invoke-interface {v2, v1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_4c2

    :sswitch_4ec
    move-object/from16 v12, v21

    move-object/from16 v3, v22

    move-object/from16 v9, v24

    move/from16 v21, v1

    const-string v1, "desc"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4fd

    goto :goto_48c

    :cond_4fd
    if-eqz v17, :cond_504

    invoke-virtual/range {p1 .. p1}, Lkh/b;->next()I

    goto/16 :goto_472

    :cond_504
    invoke-static/range {p1 .. p1}, Lih/a;->a(Lkh/b;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    move-object/from16 v22, v3

    const/4 v3, 0x4

    if-ne v1, v3, :cond_521

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_521

    invoke-virtual {v9, v0}, Lih/a;->b(Ljava/lang/String;)Lih/a$a;

    move-result-object v0

    iput-object v1, v0, Lih/a$a;->c:Ljava/lang/String;

    :cond_521
    :goto_521
    move-object/from16 v24, v2

    goto/16 :goto_476

    :sswitch_525
    move-object/from16 v12, v21

    move-object/from16 v9, v24

    move/from16 v21, v1

    const-string v1, "date"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_534

    goto :goto_521

    :cond_534
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_521

    if-nez v8, :cond_521

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_560

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lt v3, v1, :cond_560

    invoke-static {v1, v0}, Lxc/o;->r0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa

    invoke-static {v1, v0}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_55e

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_562

    :cond_55e
    const/4 v1, 0x0

    goto :goto_562

    :cond_560
    move/from16 v1, v21

    :goto_562
    move/from16 v21, v1

    move-object/from16 v24, v2

    goto/16 :goto_4c6

    :sswitch_568
    move-object/from16 v12, v21

    move/from16 v21, v1

    move-object/from16 v1, v24

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_578

    :cond_574
    :goto_574
    move-object/from16 v24, v2

    goto/16 :goto_441

    :cond_578
    if-nez v8, :cond_574

    move-object/from16 v24, v2

    move-object/from16 v3, v28

    const/16 v19, 0x1

    goto/16 :goto_641

    :sswitch_582
    move-object/from16 v12, v21

    move/from16 v21, v1

    move-object/from16 v1, v24

    const-string v3, "episode-num"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_591

    goto :goto_574

    :cond_591
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v0

    if-lez v0, :cond_59f

    const-string v0, "system"

    const/4 v3, 0x0

    invoke-interface {v2, v3, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5a1

    :cond_59f
    const/4 v3, 0x0

    move-object v0, v3

    :goto_5a1
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v9

    const/4 v3, 0x4

    if-ne v9, v3, :cond_574

    if-nez v17, :cond_574

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v0, :cond_603

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v9

    move-object/from16 v24, v2

    const v2, -0x708a54f5

    if-eq v9, v2, :cond_5f8

    const v2, -0x2e7d55cb

    move-object/from16 v25, v4

    const/16 v4, 0x2f

    if-eq v9, v2, :cond_5e4

    const v2, 0x19e48f93

    if-eq v9, v2, :cond_5ce

    goto :goto_607

    :cond_5ce
    const-string v2, "themoviedb.org"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5d7

    goto :goto_607

    :cond_5d7
    if-eqz v3, :cond_5e0

    invoke-static {v4, v3, v3}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5e0

    move-object v7, v0

    :cond_5e0
    :goto_5e0
    move-object/from16 v4, v25

    goto/16 :goto_4c7

    :cond_5e4
    const-string v2, "imdb.com"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5ed

    goto :goto_607

    :cond_5ed
    if-eqz v3, :cond_5e0

    invoke-static {v4, v3, v3}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5e0

    move-object/from16 v20, v0

    goto :goto_5e0

    :cond_5f8
    move-object/from16 v25, v4

    const-string v2, "onscreen"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_609

    goto :goto_607

    :cond_603
    move-object/from16 v24, v2

    move-object/from16 v25, v4

    :goto_607
    if-nez v28, :cond_5e0

    :cond_609
    move-object/from16 v4, v25

    goto :goto_641

    :sswitch_60c
    move-object/from16 v25, v4

    move-object/from16 v12, v21

    move/from16 v21, v1

    move-object/from16 v1, v24

    move-object/from16 v24, v2

    const-string v2, "sub-title"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_61f

    goto :goto_5e0

    :cond_61f
    if-eqz v17, :cond_625

    invoke-virtual/range {p1 .. p1}, Lkh/b;->next()I

    goto :goto_5e0

    :cond_625
    invoke-static/range {p1 .. p1}, Lih/a;->a(Lkh/b;)Ljava/lang/String;

    move-result-object v0

    invoke-interface/range {v24 .. v24}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    const/4 v3, 0x4

    if-ne v2, v3, :cond_5e0

    invoke-interface/range {v24 .. v24}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5e0

    invoke-virtual {v1, v0}, Lih/a;->b(Ljava/lang/String;)Lih/a$a;

    move-result-object v0

    iput-object v2, v0, Lih/a$a;->b:Ljava/lang/String;

    goto :goto_5e0

    :goto_641
    invoke-virtual/range {p1 .. p1}, Lkh/b;->next()I

    move/from16 v0, v21

    move-object/from16 v21, v12

    move v12, v0

    move-object/from16 v0, p0

    move-object/from16 v25, v13

    move-wide v13, v14

    move-object/from16 v2, v24

    move-wide/from16 v15, v29

    const/4 v9, 0x1

    move-object/from16 v24, v1

    goto/16 :goto_195

    :cond_657
    :goto_657
    return-void

    :sswitch_data_658
    .sparse-switch
        -0x57d7bb75 -> :sswitch_60c
        -0x474d974c -> :sswitch_582
        -0x37ea4e63 -> :sswitch_568
        0x2eefae -> :sswitch_525
        0x2efe91 -> :sswitch_4ec
        0x313c79 -> :sswitch_4cb
        0x3660b7 -> :sswitch_4a0
        0x302bcfe -> :sswitch_47c
        0x585a9f5 -> :sswitch_445
        0x6942258 -> :sswitch_40c
        0x6ac9171 -> :sswitch_3dd
        0xeaa538c -> :sswitch_3c2
        0x18c5b578 -> :sswitch_3ab
        0x39175796 -> :sswitch_389
    .end sparse-switch
.end method

###### Class hh.g0.a (hh.g0$a)
.class public final Lhh/g0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public final b:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lng/e;",
            "Ljava/util/ArrayList<",
            "Lfg/c;",
            ">;>;"
        }
    .end annotation
.end field

.field public c:I

.field public final synthetic d:Lhh/g0;


# direct methods
.method public constructor <init>(Lhh/g0;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhh/g0$a;->d:Lhh/g0;

    const-string p1, ""

    iput-object p1, p0, Lhh/g0$a;->a:Ljava/lang/String;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lhh/g0$a;->b:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/util/Map;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Lng/e;",
            "+",
            "Lfg/c;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lhh/g0$a;->a:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    iget v0, p0, Lhh/g0$a;->c:I

    const/16 v1, 0x3e8

    if-lt v0, v1, :cond_11

    :cond_e
    invoke-virtual {p0}, Lhh/g0$a;->b()V

    :cond_11
    iput-object p1, p0, Lhh/g0$a;->a:Ljava/lang/String;

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/e;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lfg/c;

    iget-object v1, p0, Lhh/g0$a;->b:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_43

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_43
    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget p2, p0, Lhh/g0$a;->c:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lhh/g0$a;->c:I

    goto :goto_1b

    :cond_4f
    return-void
.end method

.method public final b()V
    .registers 6

    iget-object v0, p0, Lhh/g0$a;->b:Ljava/util/HashMap;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lng/e;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    iget-object v4, p0, Lhh/g0$a;->d:Lhh/g0;

    iget-object v4, v4, Lhh/g0;->c:Lhh/m$a;

    invoke-interface {v4, v2, v3}, Lhh/m$a;->a(Ljava/util/List;Lng/e;)V

    goto :goto_a

    :cond_2a
    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    const/4 v0, 0x0

    iput v0, p0, Lhh/g0$a;->c:I

    return-void
.end method
