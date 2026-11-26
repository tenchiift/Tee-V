###### Class vg.e1 (vg.e1)
.class public final Lvg/e1;
.super Log/m;


# instance fields
.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/Integer;

.field public final d:Z

.field public final e:Z

.field public f:Landroid/net/Uri;

.field public g:Ljava/lang/String;

.field public h:Ljava/lang/String;

.field public i:Lvg/e1$b;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/16 v1, 0x3f

    invoke-direct {p0, v0, v1}, Lvg/e1;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .registers 5

    and-int/lit8 v0, p2, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p1, v1

    :cond_6
    and-int/lit8 p2, p2, 0x10

    const/4 v0, 0x1

    if-eqz p2, :cond_d

    const/4 p2, 0x1

    goto :goto_e

    :cond_d
    const/4 p2, 0x0

    :goto_e
    invoke-direct {p0}, Log/m;-><init>()V

    iput-object p1, p0, Lvg/e1;->b:Ljava/lang/String;

    iput-object v1, p0, Lvg/e1;->c:Ljava/lang/Integer;

    iput-boolean v0, p0, Lvg/e1;->d:Z

    iput-boolean p2, p0, Lvg/e1;->e:Z

    new-instance p1, Lvg/e1$b;

    invoke-direct {p1}, Lvg/e1$b;-><init>()V

    iput-object p1, p0, Lvg/e1;->i:Lvg/e1$b;

    return-void
.end method

.method public static N(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    if-nez p0, :cond_3

    goto :goto_c

    :cond_3
    invoke-static {p0}, Ld7/j0;->B(Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_11

    const/4 v0, 0x2

    if-eq p0, v0, :cond_e

    :goto_c
    const/4 p0, 0x0

    return-object p0

    :cond_e
    const-string p0, "hls"

    return-object p0

    :cond_11
    const-string p0, "mpd"

    return-object p0
.end method

.method public static R(Lvg/e1;Ljava/util/ArrayList;)Ljh/j;
    .registers 4

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    return-object v0

    :cond_8
    new-instance p0, Ljh/j;

    sget-object v1, Lng/j;->f:Lng/j;

    invoke-direct {p0, v0, v1}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    const/4 v0, 0x1

    iput v0, p0, Ljh/j;->q:I

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f1300bf

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljh/j;->k(Ljava/lang/String;)V

    new-instance v0, Lah/h5;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lah/h5;-><init>(I)V

    invoke-static {p1, v0}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    const/16 v0, 0x32

    invoke-static {p1, v0}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljh/j;

    invoke-static {p0, v0}, Ljh/b0;->a(Ljh/j;Ljh/j;)V

    goto :goto_3a

    :cond_4a
    return-object p0
.end method

.method public static Y(Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 4

    if-nez p0, :cond_3

    goto :goto_29

    :cond_3
    invoke-static {p0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_29

    const-string v0, "n/A"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_29

    :cond_12
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/16 v1, 0x2f

    const/16 v2, 0x2c

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x2e

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0}, Landroidx/lifecycle/s;->r(Ljava/lang/String;Ljava/util/ArrayList;)V

    return-object v0

    :cond_29
    :goto_29
    const/4 p0, 0x0

    return-object p0
.end method

.method public static Z(Ljava/lang/String;)I
    .registers 7

    const/4 v0, 0x0

    if-eqz p0, :cond_83

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x4

    if-lt v1, v2, :cond_83

    const-string v1, "null"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    goto/16 :goto_83

    :cond_14
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v1, v2, :cond_1f

    invoke-static {v0, p0}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result p0

    return p0

    :cond_1f
    const/16 v1, 0x28

    invoke-static {p0, v1}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v3

    if-eqz v3, :cond_33

    invoke-static {p0, v1}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_33
    const/16 v1, 0x2d

    invoke-static {v1, p0, p0}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x0

    if-ne v4, v2, :cond_41

    goto :goto_42

    :cond_41
    move-object v3, v5

    :goto_42
    if-eqz v3, :cond_49

    invoke-static {v0, v3}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result p0

    return p0

    :cond_49
    invoke-static {p0, v1}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-ne v3, v2, :cond_54

    move-object v5, v1

    :cond_54
    if-eqz v5, :cond_5b

    invoke-static {v0, v5}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result p0

    return p0

    :cond_5b
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p0, v1}, Landroidx/lifecycle/s;->s(Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 v3, 0x0

    :cond_68
    if-ge v3, p0, :cond_83

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-ne v5, v2, :cond_68

    invoke-static {v4}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_68

    invoke-static {v0, v4}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result p0

    return p0

    :cond_83
    :goto_83
    return v0
.end method

.method public static a0(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    if-eqz p0, :cond_1b

    invoke-static {p0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_1b

    :cond_9
    const-string v0, "n/A"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_1b

    :cond_12
    invoke-static {p0}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1b
    :goto_1b
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public final B(Ljh/j;Lrh/p;)V
    .registers 11

    iget-object v0, p0, Lvg/e1;->i:Lvg/e1$b;

    iget-boolean v0, v0, Lvg/e1$b;->e:Z

    if-nez v0, :cond_8

    goto/16 :goto_e0

    :cond_8
    iget-object v0, p1, Ljh/j;->k:Ljava/lang/Integer;

    if-eqz v0, :cond_e0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-object v1, p0, Lvg/e1;->i:Lvg/e1$b;

    iget-wide v1, v1, Lvg/e1$b;->f:J

    const/16 v3, 0xc8

    int-to-long v3, v3

    add-long/2addr v1, v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    cmp-long v5, v1, v3

    if-gez v5, :cond_e0

    invoke-virtual {p0}, Lvg/e1;->P()Landroid/net/Uri;

    move-result-object v1

    if-nez v1, :cond_2d

    goto/16 :goto_e0

    :cond_2d
    iget-object v1, p0, Lvg/e1;->i:Lvg/e1$b;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    iput-wide v2, v1, Lvg/e1$b;->f:J

    const/4 v1, 0x0

    iput-object v1, p1, Ljh/j;->k:Ljava/lang/Integer;

    :try_start_3b
    new-instance v2, Lvg/a1;

    invoke-direct {v2, p0}, Lvg/a1;-><init>(Lvg/e1;)V

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lvg/a1;->a(Ljava/lang/String;)Lvg/a1$e;

    move-result-object v0

    if-eqz v0, :cond_e0

    iget-object v2, p1, Ljh/j;->c:Lfg/c;

    iget-object v3, v0, Lvg/a1$e;->a:Ljava/lang/String;

    invoke-static {v3}, Lvg/e1;->Y(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    iput-object v3, v2, Lfg/c;->c:Ljava/util/List;

    iget-object v2, p1, Ljh/j;->c:Lfg/c;

    iget-object v3, v0, Lvg/a1$e;->b:Ljava/lang/String;

    invoke-static {v3}, Lvg/e1;->a0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lfg/c;->b:Ljava/lang/String;

    iget-object v2, p1, Ljh/j;->c:Lfg/c;

    iget-object v3, v0, Lvg/a1$e;->c:Ljava/lang/String;

    invoke-static {v3}, Lvg/e1;->Y(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    iput-object v3, v2, Lfg/c;->d:Ljava/util/List;

    iget-object v2, p1, Ljh/j;->c:Lfg/c;

    iget-object v3, v0, Lvg/a1$e;->d:Ljava/lang/String;

    invoke-static {v3}, Lvg/e1;->Y(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    iput-object v3, v2, Lfg/c;->e:Ljava/util/List;

    iget-object v2, p1, Ljh/j;->c:Lfg/c;

    iget-object v3, v0, Lvg/a1$e;->e:Ljava/lang/String;

    invoke-static {v3}, Lvg/e1;->Z(Ljava/lang/String;)I

    move-result v3

    iput v3, v2, Lfg/c;->f:I

    iget-object v2, p1, Ljh/j;->c:Lfg/c;

    iget-object v3, v2, Lfg/c;->p:Ljava/lang/String;

    if-nez v3, :cond_89

    iget-object v3, v0, Lvg/a1$e;->f:Ljava/lang/String;

    iput-object v3, v2, Lfg/c;->p:Ljava/lang/String;

    goto :goto_89

    :catch_87
    move-exception p1

    goto :goto_dd

    :cond_89
    :goto_89
    iget-object v3, v2, Lfg/c;->s:Ljava/lang/String;

    if-nez v3, :cond_91

    iget-object v3, v0, Lvg/a1$e;->k:Ljava/lang/String;

    iput-object v3, v2, Lfg/c;->s:Ljava/lang/String;

    :cond_91
    iget-object v3, v2, Lfg/c;->t:Ljava/lang/String;

    if-nez v3, :cond_99

    iget-object v3, v0, Lvg/a1$e;->l:Ljava/lang/String;

    iput-object v3, v2, Lfg/c;->t:Ljava/lang/String;

    :cond_99
    iget-object v2, v0, Lvg/a1$e;->g:Ljava/util/ArrayList;

    if-eqz v2, :cond_b2

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_a4

    goto :goto_a5

    :cond_a4
    move-object v2, v1

    :goto_a5
    if-eqz v2, :cond_b2

    const-string v3, "bdi"

    invoke-static {v2}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v3, v2}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b2
    iget-object v2, v0, Lvg/a1$e;->h:Ljava/lang/String;

    if-eqz v2, :cond_bb

    const-string v3, "trl"

    invoke-virtual {p1, v3, v2}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_bb
    iget-object v2, v0, Lvg/a1$e;->i:Ljava/lang/Integer;

    if-eqz v2, :cond_cc

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    iget-object v3, p1, Ljh/j;->c:Lfg/c;

    int-to-long v4, v2

    const-wide/16 v6, 0x3e8

    mul-long v4, v4, v6

    iput-wide v4, v3, Lfg/c;->h:J

    :cond_cc
    iget-object v0, v0, Lvg/a1$e;->j:Ljava/lang/String;

    invoke-static {v0}, Lvg/e1;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_d9

    const-string v2, "sfl"

    invoke-virtual {p1, v2, v0}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d9
    invoke-virtual {p2}, Lrh/p;->invoke()Ljava/lang/Object;
    :try_end_dc
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_dc} :catch_87

    return-void

    :goto_dd
    invoke-static {p1, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_e0
    :goto_e0
    return-void
.end method

.method public final C(Lng/e;)Ljava/lang/String;
    .registers 6

    iget-object p1, p0, Log/m;->a:Log/a0$a;

    const/4 v0, 0x0

    if-eqz p1, :cond_6

    goto :goto_7

    :cond_6
    move-object p1, v0

    :goto_7
    iget-object p1, p1, Log/a0$a;->m:Lag/z;

    const-string v1, "stt"

    invoke-virtual {p1, v1}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_1f

    const-string v1, "auto"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1c

    goto :goto_1d

    :cond_1c
    move-object p1, v0

    :goto_1d
    if-nez p1, :cond_26

    :cond_1f
    sget-object p1, Lkg/g3;->z3:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object p1

    :cond_26
    const-string v1, "hls"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "ts"

    if-eqz v2, :cond_3d

    iget-object p1, p0, Lvg/e1;->i:Lvg/e1$b;

    iget-object p1, p1, Lvg/e1$b;->d:Ljava/lang/Object;

    const-string v2, "m3u8"

    invoke-interface {p1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4f

    goto :goto_50

    :cond_3d
    invoke-static {p1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4f

    iget-object p1, p0, Lvg/e1;->i:Lvg/e1$b;

    iget-object p1, p1, Lvg/e1$b;->d:Ljava/lang/Object;

    invoke-interface {p1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4f

    move-object v1, v3

    goto :goto_50

    :cond_4f
    move-object v1, v0

    :goto_50
    if-nez v1, :cond_5e

    iget-object p1, p0, Lvg/e1;->i:Lvg/e1$b;

    iget-object p1, p1, Lvg/e1$b;->d:Ljava/lang/Object;

    invoke-interface {p1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5d

    return-object v3

    :cond_5d
    return-object v0

    :cond_5e
    return-object v1
.end method

.method public final F()Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lng/e;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Lvg/e1;->O()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_52

    iget-object v1, p0, Lvg/e1;->i:Lvg/e1$b;

    iget-object v3, v1, Lvg/e1$b;->a:Ljava/lang/Object;

    const/4 v4, 0x0

    if-eqz v3, :cond_11

    const/4 v1, 0x1

    goto :goto_31

    :cond_11
    new-instance v3, Lvg/a1;

    invoke-direct {v3, p0}, Lvg/a1;-><init>(Lvg/e1;)V

    const/16 v5, 0xe

    invoke-static {v3, v0, v5}, Lvg/a1;->c(Lvg/a1;Lah/d5$a;I)Ljava/util/List;

    move-result-object v3

    iput-object v3, v1, Lvg/e1$b;->a:Ljava/lang/Object;

    iget-object v1, p0, Lvg/e1;->i:Lvg/e1$b;

    iget-object v1, v1, Lvg/e1$b;->a:Ljava/lang/Object;

    check-cast v1, Ljava/util/Collection;

    if-eqz v1, :cond_2f

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2d

    goto :goto_2f

    :cond_2d
    const/4 v1, 0x0

    goto :goto_30

    :cond_2f
    :goto_2f
    const/4 v1, 0x1

    :goto_30
    xor-int/2addr v1, v2

    :goto_31
    if-nez v1, :cond_34

    goto :goto_52

    :cond_34
    iget-object v1, p0, Lvg/e1;->i:Lvg/e1$b;

    iput-boolean v4, v1, Lvg/e1$b;->b:Z

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    new-instance v4, Loh/a4;

    invoke-direct {v4, p0, v3, v1, v2}, Loh/a4;-><init>(Lvg/e1;Ljava/util/HashMap;Ljava/util/HashMap;Ljava/util/ArrayList;)V

    invoke-virtual {p0, v4}, Lvg/e1;->W(Loh/a4;)V

    return-object v2

    :catch_50
    move-exception v1

    goto :goto_96

    :cond_52
    :goto_52
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, p0, Lvg/e1;->i:Lvg/e1$b;

    iget-object v4, v3, Lvg/e1$b;->k:Lvg/a1$b;

    if-eqz v4, :cond_95

    iget-boolean v4, v4, Lvg/a1$b;->b:Z

    if-ne v4, v2, :cond_95

    iget-object v2, v3, Lvg/e1$b;->i:Lvg/g1;

    if-eqz v2, :cond_70

    invoke-virtual {v2}, Lvg/x;->F()Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    return-object v1

    :cond_70
    iget-boolean v2, p0, Lvg/e1;->e:Z

    if-nez v2, :cond_75

    goto :goto_95

    :cond_75
    sget-object v2, Lag/g0;->c:Lcc/n;

    new-instance v2, Lvg/g1;

    invoke-direct {v2, v0}, Lvg/g1;-><init>(Ljava/lang/Object;)V

    iget-object v3, p0, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_81

    goto :goto_82

    :cond_81
    move-object v3, v0

    :goto_82
    iput-object v3, v2, Log/m;->a:Log/a0$a;

    invoke-virtual {v2}, Lvg/x;->F()Ljava/util/List;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_95

    iget-object v3, p0, Lvg/e1;->i:Lvg/e1$b;

    iput-object v2, v3, Lvg/e1$b;->i:Lvg/g1;
    :try_end_95
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_95} :catch_50

    :cond_95
    :goto_95
    return-object v1

    :goto_96
    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public final G(Ljh/j;Lah/d5$a;)Ljava/util/List;
    .registers 42
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljh/j;",
            "Lah/d5$a;",
            ")",
            "Ljava/util/List<",
            "Ljh/j;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    const/16 v3, 0x331

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v3, 0xe

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, v1, Lvg/e1;->i:Lvg/e1$b;

    iget-object v4, v4, Lvg/e1$b;->i:Lvg/g1;

    if-eqz v4, :cond_1d

    invoke-virtual {v4, v0, v2}, Lvg/x;->G(Ljh/j;Lah/d5$a;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_1d
    invoke-virtual {v1}, Lvg/e1;->O()Z

    move-result v4

    if-nez v4, :cond_29

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    :cond_29
    const-string v4, "action"

    const-string v5, "password"

    const-string v6, "username"

    sget-object v7, Ldc/u;->a:Ldc/u;

    if-nez v0, :cond_5e1

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Lvg/e1;->P()Landroid/net/Uri;

    move-result-object v12

    const-string v13, ": no categories"

    const-string v14, "trl"

    const-string v15, ")"

    const-string v11, ": vod streams: error ("

    const-string v10, "_bt"

    move-object/from16 v16, v3

    const-wide/16 v17, 0x3e8

    if-nez v12, :cond_5d

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v19, v7

    move-object v7, v8

    move-object/from16 v22, v9

    move-object/from16 v26, v10

    move-object v3, v13

    move-object/from16 v30, v15

    goto/16 :goto_36f

    :cond_5d
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v0, Lvg/a1;

    invoke-direct {v0, v1}, Lvg/a1;-><init>(Lvg/e1;)V

    move-object/from16 v19, v7

    const/4 v7, 0x5

    invoke-static {v0, v2, v7}, Lvg/a1;->c(Lvg/a1;Lah/d5$a;I)Ljava/util/List;

    move-result-object v7

    move-object/from16 v20, v7

    check-cast v20, Ljava/util/Collection;

    invoke-interface/range {v20 .. v20}, Ljava/util/Collection;->isEmpty()Z

    move-result v20

    if-nez v20, :cond_341

    move-object/from16 v20, v7

    new-instance v7, Ljh/j;

    move-object/from16 v21, v12

    sget-object v12, Lng/j;->f:Lng/j;

    move-object/from16 v22, v9

    const/4 v9, 0x0

    invoke-direct {v7, v9, v12}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    sget-object v9, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v12, "vod-video"

    invoke-virtual {v9, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_cb

    const v9, 0x7f130527

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v12

    invoke-virtual {v12, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_cb

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v23, v8

    move-object/from16 v24, v13

    const/4 v8, 0x0

    invoke-virtual {v9, v8}, Ljava/lang/String;->charAt(I)C

    move-result v13

    invoke-static {v13}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v8

    if-eqz v8, :cond_c1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v8

    invoke-static {v13, v8}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    :goto_bf
    const/4 v13, 0x1

    goto :goto_c6

    :cond_c1
    invoke-static {v13}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v8

    goto :goto_bf

    :goto_c6
    invoke-static {v12, v8, v9, v13}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v9

    goto :goto_cf

    :cond_cb
    move-object/from16 v23, v8

    move-object/from16 v24, v13

    :goto_cf
    invoke-virtual {v7, v9}, Ljh/j;->k(Ljava/lang/String;)V

    const/16 v8, 0x22f

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iput-object v8, v7, Ljh/j;->g:Ljava/lang/Integer;

    const-string v8, "root_vod"

    invoke-virtual {v7, v10, v8}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    invoke-interface/range {v20 .. v20}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_eb
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    iget-object v13, v7, Ljh/j;->d:Lag/y;

    if-eqz v12, :cond_11c

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lvg/a1$c;

    move-object/from16 v20, v3

    new-instance v3, Ljh/j;

    move-object/from16 v25, v9

    sget-object v9, Lng/j;->f:Lng/j;

    invoke-direct {v3, v7, v9}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object v9, v12, Lvg/a1$c;->b:Ljava/lang/String;

    if-nez v9, :cond_10d

    :goto_108
    move-object/from16 v3, v20

    move-object/from16 v9, v25

    goto :goto_eb

    :cond_10d
    invoke-virtual {v3, v9}, Ljh/j;->k(Ljava/lang/String;)V

    iget-object v9, v12, Lvg/a1$c;->a:Ljava/lang/String;

    if-nez v9, :cond_115

    goto :goto_108

    :cond_115
    invoke-virtual {v8, v9, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v13, v3}, Lag/y;->add(Ljava/lang/Object;)Z

    goto :goto_108

    :cond_11c
    move-object/from16 v20, v3

    new-instance v3, Luc/f;

    sget-object v9, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v25

    sget-wide v27, Lag/g0;->a:J

    add-long v25, v25, v27

    move-object/from16 v27, v13

    const/16 v9, 0x3e8

    int-to-long v12, v9

    move-wide/from16 v28, v12

    div-long v12, v25, v28

    long-to-int v9, v12

    invoke-static/range {v16 .. v16}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v12

    div-long v12, v12, v17

    long-to-int v13, v12

    sub-int/2addr v9, v13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    sget-wide v25, Lag/g0;->a:J

    add-long v12, v12, v25

    div-long v12, v12, v28

    long-to-int v13, v12

    const/4 v12, 0x1

    invoke-direct {v3, v9, v13, v12}, Luc/d;-><init>(III)V

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-static/range {v17 .. v18}, Ljava/lang/Thread;->sleep(J)V

    iget-object v12, v0, Lvg/a1;->a:Lvg/e1;

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    :try_start_15a
    invoke-virtual {v12}, Lvg/e1;->P()Landroid/net/Uri;

    move-result-object v25
    :try_end_15e
    .catch Ljava/lang/Exception; {:try_start_15a .. :try_end_15e} :catch_1bc

    if-nez v25, :cond_168

    move-object/from16 v28, v7

    move-object/from16 v26, v10

    move-object/from16 v13, v19

    goto/16 :goto_1ef

    :cond_168
    move-object/from16 v26, v10

    :try_start_16a
    invoke-virtual/range {v25 .. v25}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v10

    sget-object v25, Lvh/f1;->j:Lcc/n;

    invoke-virtual/range {v25 .. v25}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v25
    :try_end_174
    .catch Ljava/lang/Exception; {:try_start_16a .. :try_end_174} :catch_1b8

    move-object/from16 v28, v7

    :try_start_176
    move-object/from16 v7, v25

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v10, v7}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v7

    invoke-virtual {v12}, Lvg/e1;->U()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v6, v10}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v7

    invoke-virtual {v12}, Lvg/e1;->Q()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v5, v10}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v7

    sget-object v10, Lvh/f1;->q:Lcc/n;

    invoke-virtual {v10}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v7, v4, v10}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v7

    invoke-virtual {v7}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v29

    new-instance v7, Lvg/h0;

    const/4 v10, 0x1

    invoke-direct {v7, v0, v2, v13, v10}, Lvg/h0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/ArrayList;I)V

    const/16 v36, 0x3e

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    move-object/from16 v35, v7

    invoke-static/range {v29 .. v36}, Lbg/f;->p(Ljava/lang/String;Ljava/util/Map;ZLpc/p;Lah/e4;Lvg/f0;Lpc/l;I)V
    :try_end_1b5
    .catch Ljava/lang/Exception; {:try_start_176 .. :try_end_1b5} :catch_1b6

    goto :goto_1ef

    :catch_1b6
    move-exception v0

    goto :goto_1c1

    :catch_1b8
    move-exception v0

    move-object/from16 v28, v7

    goto :goto_1c1

    :catch_1bc
    move-exception v0

    move-object/from16 v28, v7

    move-object/from16 v26, v10

    :goto_1c1
    iget-object v7, v2, Lah/d5$a;->a:Ljava/util/concurrent/ConcurrentLinkedQueue;

    iget-object v10, v12, Log/m;->a:Log/a0$a;

    if-eqz v10, :cond_1c8

    goto :goto_1c9

    :cond_1c8
    const/4 v10, 0x0

    :goto_1c9
    iget-object v10, v10, Log/a0$a;->d:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v12

    move-object/from16 v25, v13

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    const/4 v7, 0x0

    invoke-static {v0, v7}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    move-object/from16 v13, v25

    :goto_1ef
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1f3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_329

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvg/a1$f;

    :try_start_1ff
    iget-object v10, v0, Lvg/a1$f;->e:Ljava/lang/String;

    if-nez v10, :cond_204

    goto :goto_1f3

    :cond_204
    invoke-virtual {v8, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljh/j;

    if-nez v10, :cond_20d

    goto :goto_1f3

    :cond_20d
    iget-object v12, v0, Lvg/a1$f;->a:Ljava/lang/String;

    invoke-static {v12}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_216

    goto :goto_1f3

    :cond_216
    iget v13, v0, Lvg/a1$f;->b:I

    invoke-static {v13}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13
    :try_end_21c
    .catch Ljava/lang/Exception; {:try_start_1ff .. :try_end_21c} :catch_31f

    move-object/from16 v25, v7

    :try_start_21e
    new-instance v7, Ljh/j;
    :try_end_220
    .catch Ljava/lang/Exception; {:try_start_21e .. :try_end_220} :catch_31a

    move-object/from16 v29, v8

    :try_start_222
    sget-object v8, Lng/j;->g:Lng/j;

    invoke-direct {v7, v10, v8}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object v8, v7, Ljh/j;->c:Lfg/c;

    iput-object v12, v8, Lfg/c;->a:Ljava/lang/String;

    iget-boolean v8, v0, Lvg/a1$f;->g:Z

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    iput-object v8, v7, Ljh/j;->o:Ljava/lang/Boolean;

    iget-object v8, v7, Ljh/j;->c:Lfg/c;

    iget-object v12, v0, Lvg/a1$f;->c:Ljava/lang/String;

    iput-object v12, v8, Lfg/c;->p:Ljava/lang/String;

    iget v8, v0, Lvg/a1$f;->b:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iput-object v8, v7, Ljh/j;->k:Ljava/lang/Integer;

    iget-object v8, v0, Lvg/a1$f;->f:Ljava/lang/String;

    if-nez v8, :cond_24e

    const-string v8, "mp4"

    goto :goto_24e

    :catch_248
    move-exception v0

    :goto_249
    move-object/from16 v30, v15

    :goto_24b
    const/4 v7, 0x0

    goto/16 :goto_323

    :cond_24e
    :goto_24e
    invoke-virtual/range {v21 .. v21}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v12
    :try_end_252
    .catch Ljava/lang/Exception; {:try_start_222 .. :try_end_252} :catch_248

    move-object/from16 v30, v15

    :try_start_254
    const-string v15, "movie"

    invoke-virtual {v12, v15}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v12

    invoke-virtual {v1}, Lvg/e1;->U()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v12, v15}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v12

    invoke-virtual {v1}, Lvg/e1;->Q()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v12, v15}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v12

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "."

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v12, v8}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v8

    invoke-virtual {v8}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Ljh/j;->j:Ljava/lang/String;

    iget-object v8, v10, Ljh/j;->d:Lag/y;

    invoke-virtual {v8, v7}, Lag/y;->add(Ljava/lang/Object;)Z

    iget-object v8, v7, Ljh/j;->c:Lfg/c;

    iget-object v10, v0, Lvg/a1$f;->i:Ljava/lang/String;

    invoke-static {v10}, Lvg/e1;->a0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v8, Lfg/c;->b:Ljava/lang/String;

    iget-object v8, v7, Ljh/j;->c:Lfg/c;

    iget-object v10, v0, Lvg/a1$f;->j:Ljava/lang/String;

    invoke-static {v10}, Lvg/e1;->Y(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v10

    iput-object v10, v8, Lfg/c;->d:Ljava/util/List;

    iget-object v8, v7, Ljh/j;->c:Lfg/c;

    iget-object v10, v0, Lvg/a1$f;->k:Ljava/lang/String;

    invoke-static {v10}, Lvg/e1;->Y(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v10

    iput-object v10, v8, Lfg/c;->e:Ljava/util/List;

    iget-object v8, v7, Ljh/j;->c:Lfg/c;

    iget-object v10, v0, Lvg/a1$f;->l:Ljava/lang/String;

    invoke-static {v10}, Lvg/e1;->Y(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v10

    iput-object v10, v8, Lfg/c;->c:Ljava/util/List;

    iget-object v8, v7, Ljh/j;->c:Lfg/c;

    iget v10, v0, Lvg/a1$f;->d:I

    iput v10, v8, Lfg/c;->r:I

    iget-object v10, v0, Lvg/a1$f;->n:Ljava/lang/Integer;

    if-eqz v10, :cond_2d1

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v12

    if-lez v12, :cond_2c6

    goto :goto_2c7

    :cond_2c6
    const/4 v10, 0x0

    :goto_2c7
    if-eqz v10, :cond_2d1

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    goto :goto_2d7

    :catch_2ce
    move-exception v0

    goto/16 :goto_24b

    :cond_2d1
    iget-object v10, v0, Lvg/a1$f;->m:Ljava/lang/String;

    invoke-static {v10}, Lvg/e1;->Z(Ljava/lang/String;)I

    move-result v10

    :goto_2d7
    iput v10, v8, Lfg/c;->f:I

    iget-object v8, v0, Lvg/a1$f;->o:Ljava/lang/String;

    if-eqz v8, :cond_2e0

    invoke-virtual {v7, v14, v8}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2e0
    iget-object v8, v0, Lvg/a1$f;->h:Ljava/lang/Double;

    if-eqz v8, :cond_2ec

    invoke-virtual {v8}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v12

    iget-object v8, v7, Ljh/j;->c:Lfg/c;

    iput-wide v12, v8, Lfg/c;->q:D

    :cond_2ec
    iget-object v8, v0, Lvg/a1$f;->q:Ljava/lang/String;

    if-eqz v8, :cond_2f4

    iget-object v10, v7, Ljh/j;->c:Lfg/c;

    iput-object v8, v10, Lfg/c;->s:Ljava/lang/String;

    :cond_2f4
    iget v8, v3, Luc/d;->a:I

    iget v10, v3, Luc/d;->b:I

    iget-object v12, v7, Ljh/j;->c:Lfg/c;

    iget v12, v12, Lfg/c;->r:I

    if-gt v8, v12, :cond_303

    if-gt v12, v10, :cond_303

    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_303
    iget-object v0, v0, Lvg/a1$f;->p:Ljava/lang/String;

    invoke-static {v0}, Lvg/e1;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_312

    const-string v8, "sfl"

    invoke-virtual {v7, v8, v0}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_312
    .catch Ljava/lang/Exception; {:try_start_254 .. :try_end_312} :catch_2ce

    :cond_312
    :goto_312
    move-object/from16 v7, v25

    move-object/from16 v8, v29

    move-object/from16 v15, v30

    goto/16 :goto_1f3

    :catch_31a
    move-exception v0

    :goto_31b
    move-object/from16 v29, v8

    goto/16 :goto_249

    :catch_31f
    move-exception v0

    move-object/from16 v25, v7

    goto :goto_31b

    :goto_323
    invoke-static {v0, v7}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_312

    :cond_329
    move-object/from16 v30, v15

    invoke-static {v1, v9}, Lvg/e1;->R(Lvg/e1;Ljava/util/ArrayList;)Ljh/j;

    move-result-object v0

    if-eqz v0, :cond_33a

    move-object/from16 v3, v27

    invoke-virtual {v3, v0}, Lag/y;->add(Ljava/lang/Object;)Z

    move-object/from16 v3, v28

    iput-object v3, v0, Ljh/j;->a:Ljh/j;

    :cond_33a
    move-object/from16 v0, v20

    move-object/from16 v7, v23

    move-object/from16 v3, v24

    goto :goto_36f

    :cond_341
    move-object/from16 v20, v3

    move-object/from16 v23, v8

    move-object/from16 v22, v9

    move-object/from16 v26, v10

    move-object/from16 v24, v13

    move-object/from16 v30, v15

    iget-object v0, v2, Lah/d5$a;->a:Ljava/util/concurrent/ConcurrentLinkedQueue;

    iget-object v3, v1, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_354

    goto :goto_355

    :cond_354
    const/4 v3, 0x0

    :goto_355
    iget-object v3, v3, Log/a0$a;->d:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v3, v24

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, v20

    move-object/from16 v7, v23

    :goto_36f
    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-static/range {v17 .. v18}, Ljava/lang/Thread;->sleep(J)V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    new-instance v0, Lvg/a1;

    invoke-direct {v0, v1}, Lvg/a1;-><init>(Lvg/e1;)V

    const/4 v9, 0x3

    invoke-static {v0, v2, v9}, Lvg/a1;->c(Lvg/a1;Lah/d5$a;I)Ljava/util/List;

    move-result-object v9

    invoke-static/range {v17 .. v18}, Ljava/lang/Thread;->sleep(J)V

    new-instance v0, Lvg/a1;

    invoke-direct {v0, v1}, Lvg/a1;-><init>(Lvg/e1;)V

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    :try_start_391
    invoke-virtual {v1}, Lvg/e1;->P()Landroid/net/Uri;

    move-result-object v12

    if-nez v12, :cond_39b

    move-object/from16 v10, v19

    :goto_399
    const/4 v4, 0x0

    goto :goto_410

    :cond_39b
    invoke-virtual {v12}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v12

    sget-object v13, Lvh/f1;->j:Lcc/n;

    invoke-virtual {v13}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-virtual {v12, v13}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v12

    invoke-virtual {v1}, Lvg/e1;->U()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v6, v13}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v6

    invoke-virtual {v1}, Lvg/e1;->Q()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6, v5, v12}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v5

    sget-object v6, Lvh/f1;->o:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v4, v6}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v31

    new-instance v4, Lah/q;

    const/4 v5, 0x6

    invoke-direct {v4, v5, v10, v0}, Lah/q;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/16 v38, 0x3e

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    move-object/from16 v37, v4

    invoke-static/range {v31 .. v38}, Lbg/f;->p(Ljava/lang/String;Ljava/util/Map;ZLpc/p;Lah/e4;Lvg/f0;Lpc/l;I)V
    :try_end_3e2
    .catch Ljava/lang/Exception; {:try_start_391 .. :try_end_3e2} :catch_3e3

    goto :goto_399

    :catch_3e3
    move-exception v0

    iget-object v4, v2, Lah/d5$a;->a:Ljava/util/concurrent/ConcurrentLinkedQueue;

    iget-object v5, v1, Log/m;->a:Log/a0$a;

    if-eqz v5, :cond_3eb

    goto :goto_3ec

    :cond_3eb
    const/4 v5, 0x0

    :goto_3ec
    iget-object v5, v5, Log/a0$a;->d:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v6

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, v30

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x0

    invoke-static {v0, v4}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_410
    move-object v0, v10

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5c0

    new-instance v0, Ljh/j;

    sget-object v2, Lng/j;->f:Lng/j;

    invoke-direct {v0, v4, v2}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v3, "vod-series"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_460

    const v2, 0x7f130528

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_460

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v4

    if-eqz v4, :cond_457

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-static {v5, v4}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    :goto_455
    const/4 v13, 0x1

    goto :goto_45c

    :cond_457
    invoke-static {v5}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    goto :goto_455

    :goto_45c
    invoke-static {v3, v4, v2, v13}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    :cond_460
    invoke-virtual {v0, v2}, Ljh/j;->k(Ljava/lang/String;)V

    move-object/from16 v11, v22

    iput-object v11, v0, Ljh/j;->g:Ljava/lang/Integer;

    const-string v2, "root_series"

    move-object/from16 v3, v26

    invoke-virtual {v0, v3, v2}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_47a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    iget-object v5, v0, Ljh/j;->d:Lag/y;

    if-eqz v4, :cond_4a7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvg/a1$c;

    new-instance v6, Ljh/j;

    sget-object v9, Lng/j;->f:Lng/j;

    invoke-direct {v6, v0, v9}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object v9, v4, Lvg/a1$c;->b:Ljava/lang/String;

    invoke-static {v9}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_498

    goto :goto_47a

    :cond_498
    invoke-virtual {v6, v9}, Ljh/j;->k(Ljava/lang/String;)V

    iget-object v4, v4, Lvg/a1$c;->a:Ljava/lang/String;

    if-nez v4, :cond_4a0

    goto :goto_47a

    :cond_4a0
    invoke-virtual {v2, v4, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v5, v6}, Lag/y;->add(Ljava/lang/Object;)Z

    goto :goto_47a

    :cond_4a7
    new-instance v3, Luc/f;

    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sget-wide v19, Lag/g0;->a:J

    add-long v11, v11, v19

    move-object/from16 p1, v10

    const/16 v9, 0x3e8

    int-to-long v9, v9

    div-long/2addr v11, v9

    long-to-int v4, v11

    invoke-static/range {v16 .. v16}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v11

    div-long v11, v11, v17

    long-to-int v6, v11

    sub-int/2addr v4, v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sget-wide v16, Lag/g0;->a:J

    add-long v11, v11, v16

    div-long/2addr v11, v9

    long-to-int v6, v11

    const/4 v13, 0x1

    invoke-direct {v3, v4, v6, v13}, Luc/d;-><init>(III)V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_4d9
    :goto_4d9
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_5b4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lvg/a1$d;

    iget-object v10, v9, Lvg/a1$d;->k:Ljava/lang/String;

    if-nez v10, :cond_4ea

    goto :goto_4d9

    :cond_4ea
    invoke-virtual {v2, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljh/j;

    new-instance v11, Ljh/j;

    if-nez v10, :cond_4f6

    move-object v12, v0

    goto :goto_4f7

    :cond_4f6
    move-object v12, v10

    :goto_4f7
    sget-object v13, Lng/j;->d:Lng/j;

    invoke-direct {v11, v12, v13}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget v12, v9, Lvg/a1$d;->b:I

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v11, Ljh/j;->l:Ljava/lang/String;

    iget-object v12, v11, Ljh/j;->c:Lfg/c;

    iget-object v13, v9, Lvg/a1$d;->a:Ljava/lang/String;

    invoke-static {v13}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_50f

    goto :goto_4d9

    :cond_50f
    iput-object v13, v12, Lfg/c;->a:Ljava/lang/String;

    iget-object v12, v11, Ljh/j;->c:Lfg/c;

    iget-object v13, v9, Lvg/a1$d;->c:Ljava/lang/String;

    iput-object v13, v12, Lfg/c;->p:Ljava/lang/String;

    iget-object v13, v9, Lvg/a1$d;->d:Ljava/lang/String;

    invoke-static {v13}, Lvg/e1;->a0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v12, Lfg/c;->b:Ljava/lang/String;

    iget-object v12, v11, Ljh/j;->c:Lfg/c;

    iget-object v13, v9, Lvg/a1$d;->e:Ljava/lang/String;

    invoke-static {v13}, Lvg/e1;->Y(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v13

    iput-object v13, v12, Lfg/c;->d:Ljava/util/List;

    iget-object v12, v11, Ljh/j;->c:Lfg/c;

    iget-object v13, v9, Lvg/a1$d;->f:Ljava/lang/String;

    invoke-static {v13}, Lvg/e1;->Y(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v13

    iput-object v13, v12, Lfg/c;->e:Ljava/util/List;

    iget-object v12, v11, Ljh/j;->c:Lfg/c;

    iget-object v13, v9, Lvg/a1$d;->g:Ljava/lang/String;

    invoke-static {v13}, Lvg/e1;->Y(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v13

    iput-object v13, v12, Lfg/c;->c:Ljava/util/List;

    iget-object v12, v11, Ljh/j;->c:Lfg/c;

    iget-object v13, v9, Lvg/a1$d;->i:Ljava/lang/Integer;

    if-eqz v13, :cond_552

    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    move-result v15

    if-lez v15, :cond_54a

    goto :goto_54b

    :cond_54a
    const/4 v13, 0x0

    :goto_54b
    if-eqz v13, :cond_552

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    goto :goto_558

    :cond_552
    iget-object v13, v9, Lvg/a1$d;->h:Ljava/lang/String;

    invoke-static {v13}, Lvg/e1;->Z(Ljava/lang/String;)I

    move-result v13

    :goto_558
    iput v13, v12, Lfg/c;->f:I

    iget-object v12, v9, Lvg/a1$d;->m:Ljava/util/ArrayList;

    if-eqz v12, :cond_573

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_565

    goto :goto_566

    :cond_565
    const/4 v12, 0x0

    :goto_566
    if-eqz v12, :cond_573

    invoke-static {v12}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    const-string v13, "bdi"

    invoke-virtual {v11, v13, v12}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_573
    iget-object v12, v9, Lvg/a1$d;->n:Ljava/lang/String;

    if-eqz v12, :cond_57a

    invoke-virtual {v11, v14, v12}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_57a
    iget-object v12, v9, Lvg/a1$d;->l:Ljava/lang/Double;

    if-eqz v12, :cond_586

    invoke-virtual {v12}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v12

    iget-object v15, v11, Ljh/j;->c:Lfg/c;

    iput-wide v12, v15, Lfg/c;->q:D

    :cond_586
    iget-object v12, v9, Lvg/a1$d;->o:Ljava/lang/String;

    if-eqz v12, :cond_58e

    iget-object v13, v11, Ljh/j;->c:Lfg/c;

    iput-object v12, v13, Lfg/c;->s:Ljava/lang/String;

    :cond_58e
    iget-object v9, v9, Lvg/a1$d;->j:Ljava/lang/String;

    if-eqz v9, :cond_59b

    iget-object v12, v11, Ljh/j;->c:Lfg/c;

    const/4 v13, 0x0

    invoke-static {v13, v9}, Lag/h0;->A(ILjava/lang/String;)I

    move-result v9

    iput v9, v12, Lfg/c;->r:I

    :cond_59b
    if-nez v10, :cond_59e

    move-object v10, v0

    :cond_59e
    iget-object v9, v10, Ljh/j;->d:Lag/y;

    invoke-virtual {v9, v11}, Lag/y;->add(Ljava/lang/Object;)Z

    iget-object v9, v11, Ljh/j;->c:Lfg/c;

    iget v9, v9, Lfg/c;->r:I

    iget v10, v3, Luc/d;->a:I

    if-gt v10, v9, :cond_4d9

    iget v10, v3, Luc/d;->b:I

    if-gt v9, v10, :cond_4d9

    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_4d9

    :cond_5b4
    invoke-static {v1, v4}, Lvg/e1;->R(Lvg/e1;Ljava/util/ArrayList;)Ljh/j;

    move-result-object v2

    if-eqz v2, :cond_5dd

    invoke-virtual {v5, v2}, Lag/y;->add(Ljava/lang/Object;)Z

    iput-object v0, v2, Ljh/j;->a:Ljh/j;

    goto :goto_5dd

    :cond_5c0
    iget-object v0, v2, Lah/d5$a;->a:Ljava/util/concurrent/ConcurrentLinkedQueue;

    iget-object v2, v1, Log/m;->a:Log/a0$a;

    if-eqz v2, :cond_5c8

    move-object v10, v2

    goto :goto_5c9

    :cond_5c8
    const/4 v10, 0x0

    :goto_5c9
    iget-object v2, v10, Log/a0$a;->d:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    :cond_5dd
    :goto_5dd
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-object v7

    :cond_5e1
    move-object/from16 v19, v7

    move-object v11, v9

    iget-object v0, v0, Ljh/j;->l:Ljava/lang/String;

    if-eqz v0, :cond_751

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1}, Lvg/e1;->P()Landroid/net/Uri;

    move-result-object v3

    if-nez v3, :cond_5f8

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    :cond_5f8
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    sget-object v2, Lbg/f;->a:Lbg/f;

    invoke-virtual {v3}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v2

    sget-object v8, Lvh/f1;->j:Lcc/n;

    invoke-virtual {v8}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v2, v8}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v2

    invoke-virtual {v1}, Lvg/e1;->U()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v6, v8}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v2

    invoke-virtual {v1}, Lvg/e1;->Q()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v2

    sget-object v5, Lvh/f1;->p:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v2, v4, v5}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v2

    const-string v4, "series_id"

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v4, v0}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lbg/f;->a:Lbg/f;

    new-instance v4, Lbg/f$b;

    const/16 v5, 0xf

    const/4 v13, 0x0

    invoke-direct {v4, v13, v5}, Lbg/f$b;-><init>(II)V

    invoke-virtual {v2, v0, v4}, Lbg/f;->n(Ljava/lang/String;Lbg/f$b;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "seasons"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    const-string v0, "info"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_65c

    goto/16 :goto_751

    :cond_65c
    const-string v0, "episodes"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v10, "cover"

    if-eqz v9, :cond_684

    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v12, 0x0

    :goto_66f
    if-ge v12, v0, :cond_682

    invoke-virtual {v9, v12}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v2

    const/4 v5, 0x0

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual/range {v1 .. v8}, Lvg/e1;->V(Lorg/json/JSONArray;Landroid/net/Uri;Lorg/json/JSONObject;ILjava/lang/String;Ljava/util/ArrayList;Lorg/json/JSONArray;)V

    add-int/lit8 v12, v12, 0x1

    move-object/from16 v1, p0

    goto :goto_66f

    :cond_682
    const/4 v13, 0x0

    goto :goto_6a9

    :cond_684
    if-eqz v0, :cond_682

    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v9

    :goto_68a
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_682

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    const/4 v13, 0x0

    invoke-static {v13, v1}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v8}, Lvg/e1;->V(Lorg/json/JSONArray;Landroid/net/Uri;Lorg/json/JSONObject;ILjava/lang/String;Ljava/util/ArrayList;Lorg/json/JSONArray;)V

    goto :goto_68a

    :goto_6a9
    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6b0

    goto :goto_6e7

    :cond_6b0
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v8, 0x0

    :goto_6ba
    if-ge v8, v1, :cond_6e0

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v8, v8, 0x1

    check-cast v2, Ljh/j;

    iget-object v3, v2, Ljh/j;->c:Lfg/c;

    iget v3, v3, Lfg/c;->j:I

    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayList;

    if-nez v3, :cond_6dc

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, v2, Ljh/j;->c:Lfg/c;

    iget v4, v4, Lfg/c;->j:I

    invoke-virtual {v0, v4, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_6dc
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6ba

    :cond_6e0
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_6e8

    :goto_6e7
    return-object v7

    :cond_6e8
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v2

    const/4 v8, 0x0

    :goto_6f2
    if-ge v8, v2, :cond_750

    invoke-virtual {v0, v8}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/ArrayList;

    if-nez v3, :cond_705

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    const/4 v7, 0x0

    goto :goto_74d

    :cond_705
    new-instance v5, Ljh/j;

    sget-object v6, Lng/j;->f:Lng/j;

    const/4 v7, 0x0

    invoke-direct {v5, v7, v6}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v9, 0x7f1303fc

    invoke-virtual {v6, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljh/j;->k(Ljava/lang/String;)V

    iput-object v11, v5, Ljh/j;->g:Ljava/lang/Integer;

    iget-object v3, v5, Ljh/j;->d:Lag/y;

    invoke-virtual {v3, v4}, Lag/y;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v6, 0x0

    :goto_73d
    if-ge v6, v3, :cond_74a

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v6, v6, 0x1

    check-cast v9, Ljh/j;

    iput-object v5, v9, Ljh/j;->a:Ljh/j;

    goto :goto_73d

    :cond_74a
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_74d
    add-int/lit8 v8, v8, 0x1

    goto :goto_6f2

    :cond_750
    return-object v1

    :cond_751
    :goto_751
    return-object v19
.end method

.method public final H(Ljava/util/List;Lhh/o;Lhh/n;)V
    .registers 9

    iget-object v0, p0, Lvg/e1;->i:Lvg/e1$b;

    iget-object v0, v0, Lvg/e1$b;->i:Lvg/g1;

    if-eqz v0, :cond_8

    goto/16 :goto_8a

    :cond_8
    new-instance v0, Lvg/c1;

    invoke-direct {v0, p0, p2, p3}, Lvg/c1;-><init>(Lvg/e1;Lhh/o;Lhh/n;)V

    const-wide p2, 0x3e1c00000000L

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {p2, p3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast p1, Ljava/lang/Iterable;

    const/16 p2, 0x64

    invoke-static {p1, p2}, Ldc/s;->T(Ljava/lang/Iterable;I)Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 p3, 0x0

    const/4 v1, 0x0

    :goto_25
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_68

    add-int/lit8 v2, v1, 0x1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    :try_start_33
    invoke-virtual {v0, v3}, Lvg/c1;->b(Ljava/util/List;)V
    :try_end_36
    .catch Lvg/c1$a; {:try_start_33 .. :try_end_36} :catch_37

    goto :goto_66

    :catch_37
    if-nez v1, :cond_66

    iget-object p3, v0, Lvg/c1;->b:Lhh/o;

    iget-object p3, p3, Lhh/o;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v1, v0, Lvg/c1;->a:Lvg/e1;

    iget-object v1, v1, Log/m;->a:Log/a0$a;

    if-eqz v1, :cond_44

    goto :goto_45

    :cond_44
    const/4 v1, 0x0

    :goto_45
    iget-object v1, v1, Log/a0$a;->d:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": batch not supported, load one-by-one (slow)\u2026"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    sget-object p3, Lag/g0;->c:Lcc/n;

    const-wide v3, 0x3e2500000000L

    invoke-static {v3, v4}, Lxa/k;->a(J)Ljava/lang/String;

    const/4 p3, 0x1

    :cond_66
    :goto_66
    move v1, v2

    goto :goto_25

    :cond_68
    if-eqz p3, :cond_8a

    sget-object p2, Lah/e2;->a:Lah/e2;

    new-instance p3, Ldc/r;

    invoke-direct {p3, p1}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance p1, Lkg/z1;

    const/16 v1, 0x1d

    invoke-direct {p1, v1}, Lkg/z1;-><init>(I)V

    invoke-static {p3, p1}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object p1

    new-instance p3, Lah/e4;

    const/4 v1, 0x4

    invoke-direct {p3, v0, v1}, Lah/e4;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 p2, 0x8

    invoke-static {p1, p3, p2}, Lah/e2;->b(Lwc/h;Lpc/l;I)Lag/y;

    :cond_8a
    :goto_8a
    return-void
.end method

.method public final I()V
    .registers 2

    new-instance v0, Lvg/e1$b;

    invoke-direct {v0}, Lvg/e1$b;-><init>()V

    iput-object v0, p0, Lvg/e1;->i:Lvg/e1$b;

    const/4 v0, 0x0

    iput-object v0, p0, Lvg/e1;->f:Landroid/net/Uri;

    return-void
.end method

.method public final J()I
    .registers 2

    iget-object v0, p0, Lvg/e1;->i:Lvg/e1$b;

    iget v0, v0, Lvg/e1$b;->g:I

    return v0
.end method

.method public final L()Z
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lvg/e1;->C(Lng/e;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ts"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public final M()Z
    .registers 4

    iget-object v0, p0, Lvg/e1;->i:Lvg/e1$b;

    iget-object v0, v0, Lvg/e1$b;->k:Lvg/a1$b;

    const/4 v1, 0x1

    if-eqz v0, :cond_19

    iget-boolean v2, v0, Lvg/a1$b;->a:Z

    if-eqz v2, :cond_c

    return v1

    :cond_c
    sget-object v2, Lvg/f1;->a:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    iget-object v0, v0, Lvg/a1$b;->c:Ljava/lang/Integer;

    invoke-static {v2, v0}, Ldc/s;->U(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    return v1

    :cond_19
    iget-object v0, p0, Lvg/e1;->i:Lvg/e1$b;

    iget-object v0, v0, Lvg/e1$b;->h:Ljava/lang/String;

    if-eqz v0, :cond_20

    return v1

    :cond_20
    const/4 v0, 0x0

    return v0
.end method

.method public final O()Z
    .registers 18

    move-object/from16 v1, p0

    iget-object v0, v1, Lvg/e1;->i:Lvg/e1$b;

    iget-boolean v0, v0, Lvg/e1$b;->e:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_a

    return v2

    :cond_a
    invoke-virtual {v1}, Lvg/e1;->M()Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_13

    goto/16 :goto_1d3

    :cond_13
    new-instance v0, Lvg/a1;

    invoke-direct {v0, v1}, Lvg/a1;-><init>(Lvg/e1;)V

    new-instance v4, Lkotlin/jvm/internal/a0;

    invoke-direct {v4}, Lkotlin/jvm/internal/a0;-><init>()V

    new-instance v5, Lkotlin/jvm/internal/a0;

    invoke-direct {v5}, Lkotlin/jvm/internal/a0;-><init>()V

    const/4 v6, 0x0

    :try_start_23
    invoke-virtual {v1}, Lvg/e1;->P()Landroid/net/Uri;

    move-result-object v7

    if-eqz v7, :cond_94

    invoke-virtual {v7}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_30

    goto :goto_94

    :cond_30
    const/4 v8, 0x6

    invoke-static {v8, v7, v6}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v8

    sget-object v9, Lvh/f1;->j:Lcc/n;

    invoke-virtual {v9}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v8, v9}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-string v9, "username"

    invoke-virtual {v1}, Lvg/e1;->U()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10, v9}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "password"

    invoke-virtual {v1}, Lvg/e1;->Q()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10, v9}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v8, v8, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v8}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v12, Lvg/y0;

    invoke-direct {v12, v7, v0, v5}, Lvg/y0;-><init>(Ljava/lang/String;Lvg/a1;Lkotlin/jvm/internal/a0;)V

    new-instance v15, Lnh/k;

    const/4 v0, 0x5

    invoke-direct {v15, v4, v0}, Lnh/k;-><init>(Ljava/lang/Object;I)V

    const/16 v16, 0x36

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v9 .. v16}, Lbg/f;->p(Ljava/lang/String;Ljava/util/Map;ZLpc/p;Lah/e4;Lvg/f0;Lpc/l;I)V

    iget-object v0, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-eqz v0, :cond_a4

    move-object v4, v0

    check-cast v4, Lvg/a1$a;

    iget-boolean v4, v4, Lvg/a1$a;->b:Z

    if-eqz v4, :cond_7f

    new-instance v4, Lcc/j;

    invoke-direct {v4, v0, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_b5

    :catch_7d
    nop

    goto :goto_a4

    :cond_7f
    new-instance v0, Lvg/a1$b;

    const/16 v4, 0x193

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v7, 0xb

    invoke-direct {v0, v4, v7}, Lvg/a1$b;-><init>(Ljava/lang/Integer;I)V

    new-instance v4, Lcc/j;

    invoke-direct {v4, v6, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_b5

    :catch_92
    move-exception v0

    goto :goto_a1

    :cond_94
    :goto_94
    new-instance v0, Lvg/a1$b;

    const/16 v4, 0xe

    invoke-direct {v0, v6, v4}, Lvg/a1$b;-><init>(Ljava/lang/Integer;I)V

    new-instance v4, Lcc/j;

    invoke-direct {v4, v6, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_a0
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_a0} :catch_7d
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_a0} :catch_92

    goto :goto_b5

    :goto_a1
    invoke-static {v0, v6}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_a4
    :goto_a4
    iget-object v0, v5, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v0, Lvg/a1$b;

    if-nez v0, :cond_b0

    new-instance v0, Lvg/a1$b;

    const/4 v4, 0x7

    invoke-direct {v0, v6, v4}, Lvg/a1$b;-><init>(Ljava/lang/Integer;I)V

    :cond_b0
    new-instance v4, Lcc/j;

    invoke-direct {v4, v6, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_b5
    iget-object v0, v4, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Lvg/a1$a;

    iget-object v4, v4, Lcc/j;->b:Ljava/lang/Object;

    check-cast v4, Lvg/a1$b;

    iget-object v5, v1, Lvg/e1;->i:Lvg/e1$b;

    iput-object v4, v5, Lvg/e1$b;->k:Lvg/a1$b;

    if-nez v4, :cond_1d3

    if-nez v0, :cond_c7

    goto/16 :goto_1d3

    :cond_c7
    iget-object v4, v0, Lvg/a1$a;->c:Ljava/lang/String;

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lvg/a1$a;->d:Ljava/lang/String;

    invoke-static {v5}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v7, v1, Lvg/e1;->i:Lvg/e1$b;

    new-instance v8, Log/m$a;

    iget-boolean v9, v0, Lvg/a1$a;->e:Z

    if-eqz v5, :cond_ea

    const-string v10, "0"

    invoke-virtual {v5, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_ea

    const/16 v10, 0xa

    invoke-static {v10, v5}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    goto :goto_eb

    :cond_ea
    move-object v5, v6

    :goto_eb
    const-string v10, "Active"

    invoke-static {v4, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_f5

    move-object v11, v4

    goto :goto_f6

    :cond_f5
    move-object v11, v6

    :goto_f6
    invoke-static {v4, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_103

    iget-object v4, v0, Lvg/a1$a;->a:Ljava/lang/String;

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_104

    :cond_103
    move-object v4, v6

    :goto_104
    invoke-direct {v8, v9, v5, v11, v4}, Log/m$a;-><init>(ZLjava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v8, v7, Lvg/e1$b;->j:Log/m$a;

    iget-object v4, v1, Lvg/e1;->i:Lvg/e1$b;

    iget v5, v0, Lvg/a1$a;->f:I

    iput v5, v4, Lvg/e1$b;->g:I

    sget-object v4, Lvh/f1;->i:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/Object;

    iget-object v5, v0, Lvg/a1$a;->c:Ljava/lang/String;

    invoke-static {v4, v5}, Ldc/k;->u([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_126

    iget-object v2, v1, Lvg/e1;->i:Lvg/e1$b;

    iget-object v0, v0, Lvg/a1$a;->c:Ljava/lang/String;

    iput-object v0, v2, Lvg/e1$b;->h:Ljava/lang/String;

    return v3

    :cond_126
    iget-object v4, v1, Lvg/e1;->i:Lvg/e1$b;

    iput-object v6, v4, Lvg/e1$b;->h:Ljava/lang/String;

    iget-object v4, v0, Lvg/a1$a;->g:Ljava/lang/Object;

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_13a

    iget-object v4, v1, Lvg/e1;->i:Lvg/e1$b;

    iget-object v5, v0, Lvg/a1$a;->g:Ljava/lang/Object;

    iput-object v5, v4, Lvg/e1$b;->d:Ljava/lang/Object;

    :cond_13a
    iget-object v4, v0, Lvg/a1$a;->h:Ljava/lang/String;

    iget-boolean v5, v1, Lvg/e1;->d:Z

    if-eqz v5, :cond_1c6

    if-eqz v4, :cond_1c6

    invoke-static {v4}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_14a

    goto/16 :goto_1c6

    :cond_14a
    iget-object v5, v0, Lvg/a1$a;->k:Ljava/lang/String;

    const-string v6, ""

    if-eqz v5, :cond_160

    const-string v5, "://"

    invoke-static {v4, v5, v3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-eqz v7, :cond_159

    goto :goto_160

    :cond_159
    iget-object v7, v0, Lvg/a1$a;->k:Ljava/lang/String;

    invoke-static {v7, v5}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_161

    :cond_160
    :goto_160
    move-object v5, v6

    :goto_161
    iget-object v7, v0, Lvg/a1$a;->i:Ljava/lang/String;

    invoke-static {v7}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iget-object v8, v0, Lvg/a1$a;->j:Ljava/lang/String;

    invoke-static {v8}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, ":"

    invoke-static {v4, v9, v3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v10

    if-eqz v10, :cond_176

    goto :goto_189

    :cond_176
    const-string v6, "https://"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_185

    if-eqz v8, :cond_185

    invoke-virtual {v9, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_189

    :cond_185
    invoke-static {v9, v7}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_189
    iget-object v7, v1, Lvg/e1;->i:Lvg/e1$b;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0xad300000000L

    sget-object v7, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v5, v6, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v5, 0xad700000000L

    invoke-static {v5, v6, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_1ba

    goto :goto_1c0

    :cond_1ba
    const-string v3, "http://"

    invoke-static {v3, v4}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_1c0
    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    iput-object v3, v1, Lvg/e1;->f:Landroid/net/Uri;

    :cond_1c6
    :goto_1c6
    iget-object v0, v0, Lvg/a1$a;->l:Ljava/lang/String;

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lvg/e1;->g:Ljava/lang/String;

    iget-object v0, v1, Lvg/e1;->i:Lvg/e1$b;

    iput-boolean v2, v0, Lvg/e1$b;->e:Z

    return v2

    :cond_1d3
    :goto_1d3
    return v3
.end method

.method public final P()Landroid/net/Uri;
    .registers 5

    iget-object v0, p0, Lvg/e1;->f:Landroid/net/Uri;

    if-nez v0, :cond_56

    sget-object v0, Lvh/y0;->a:Lvh/y0;

    iget-object v1, p0, Lvg/e1;->b:Ljava/lang/String;

    if-eqz v1, :cond_2b

    iget-object v2, p0, Lvg/e1;->c:Ljava/lang/Integer;

    if-eqz v2, :cond_2b

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lvh/y0;->c(Lvh/y0;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0

    :cond_2b
    if-eqz v1, :cond_36

    invoke-static {v0, v1}, Lvh/y0;->c(Lvh/y0;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0

    :cond_36
    iget-object v1, p0, Log/m;->a:Log/a0$a;

    const/4 v2, 0x0

    if-eqz v1, :cond_3d

    move-object v3, v1

    goto :goto_3e

    :cond_3d
    move-object v3, v2

    :goto_3e
    iget-object v3, v3, Log/a0$a;->e:Ljava/lang/String;

    if-eqz v3, :cond_55

    if-eqz v1, :cond_45

    goto :goto_46

    :cond_45
    move-object v1, v2

    :goto_46
    iget-object v1, v1, Log/a0$a;->e:Ljava/lang/String;

    if-nez v1, :cond_4c

    const-string v1, ""

    :cond_4c
    invoke-static {v0, v1}, Lvh/y0;->c(Lvh/y0;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0

    :cond_55
    return-object v2

    :cond_56
    return-object v0
.end method

.method public final Q()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_5

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    :goto_6
    iget-object v0, v0, Log/a0$a;->g:Ljava/lang/String;

    return-object v0
.end method

.method public final S(ILandroid/net/Uri;Lng/e;Lng/h;)Ljava/lang/String;
    .registers 13

    new-instance v0, Lah/c5;

    const/16 v1, 0xe

    invoke-direct {v0, p0, v1}, Lah/c5;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    invoke-virtual {p2}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object p2

    const-string v0, "streaming"

    invoke-virtual {p2, v0}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p2

    sget-object v0, Lvh/f1;->m:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p2

    const-string v0, "username"

    invoke-virtual {p0}, Lvg/e1;->U()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v0, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p2

    const-string v0, "password"

    invoke-virtual {p0}, Lvg/e1;->Q()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v0, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p2

    const-string v0, "stream"

    iget-object v2, p3, Lng/e;->g:Ljava/lang/String;

    invoke-virtual {p2, v0, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p2

    invoke-virtual {p4}, Lng/h;->u()J

    move-result-wide v2

    mul-int/lit16 p1, p1, 0x3e8

    int-to-long v4, p1

    add-long/2addr v2, v4

    iget-object p1, p0, Lvg/e1;->g:Ljava/lang/String;

    invoke-static {v2, v3, p1}, Lvh/j1;->a(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "start"

    invoke-virtual {p2, v0, p1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    invoke-virtual {p4}, Lng/h;->v()J

    move-result-wide v2

    sget-object p2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    const-wide/32 v6, 0xea60

    cmp-long p2, v2, v4

    if-gez p2, :cond_a5

    invoke-virtual {p0, p3}, Lvg/e1;->C(Lng/e;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "ts"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a5

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    if-lez p2, :cond_a5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr p2, v2

    invoke-virtual {p4}, Lng/h;->u()J

    move-result-wide v2

    sub-long/2addr p2, v2

    div-long/2addr p2, v6

    long-to-int p3, p2

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p2}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v0

    div-long/2addr v0, v6

    long-to-int p2, v0

    invoke-static {p3, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    goto :goto_b9

    :cond_a5
    invoke-virtual {p4}, Lng/h;->q()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p2

    const-wide/16 v0, 0x3e8

    long-to-double v0, v0

    mul-double p2, p2, v0

    double-to-long p2, p2

    div-long/2addr p2, v6

    long-to-int p2, p2

    :goto_b9
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    const-string p3, "duration"

    invoke-virtual {p1, p3, p2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final T(ILandroid/net/Uri;Lng/e;Lng/h;)Ljava/lang/String;
    .registers 9

    invoke-virtual {p2}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object p2

    const-string v0, "timeshift"

    invoke-virtual {p2, v0}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p2

    invoke-virtual {p0}, Lvg/e1;->U()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p2

    invoke-virtual {p0}, Lvg/e1;->Q()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p2

    invoke-virtual {p4}, Lng/h;->q()I

    move-result v0

    div-int/lit8 v0, v0, 0x3c

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p2

    invoke-virtual {p4}, Lng/h;->u()J

    move-result-wide v0

    mul-int/lit16 p1, p1, 0x3e8

    int-to-long v2, p1

    add-long/2addr v0, v2

    iget-object p1, p0, Lvg/e1;->g:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lvh/j1;->a(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    iget-object p2, p3, Lng/e;->g:Ljava/lang/String;

    invoke-virtual {p0, p3}, Lvg/e1;->X(Lng/e;)Ljava/lang/String;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "."

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final U()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_5

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    :goto_6
    iget-object v0, v0, Log/a0$a;->f:Ljava/lang/String;

    return-object v0
.end method

.method public final V(Lorg/json/JSONArray;Landroid/net/Uri;Lorg/json/JSONObject;ILjava/lang/String;Ljava/util/ArrayList;Lorg/json/JSONArray;)V
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            "Landroid/net/Uri;",
            "Lorg/json/JSONObject;",
            "I",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljh/j;",
            ">;",
            "Lorg/json/JSONArray;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p3

    move-object/from16 v1, p7

    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_a
    if-ge v4, v2, :cond_1e3

    move-object/from16 v5, p1

    invoke-virtual {v5, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "info"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    new-instance v8, Ljh/j;

    sget-object v9, Lng/j;->g:Lng/j;

    const/4 v10, 0x0

    invoke-direct {v8, v10, v9}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual/range {p2 .. p2}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v9

    const-string v11, "series"

    invoke-virtual {v9, v11}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v9

    invoke-virtual {p0}, Lvg/e1;->U()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v9

    invoke-virtual {p0}, Lvg/e1;->Q()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v9

    const-string v11, "id"

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "container_extension"

    const-string v13, "mkv"

    invoke-virtual {v6, v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "."

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v9

    invoke-virtual {v9}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Ljh/j;->j:Ljava/lang/String;

    iget-object v9, v8, Ljh/j;->c:Lfg/c;

    const-string v11, "name"

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_88

    if-eqz v7, :cond_7b

    invoke-virtual {v7, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    goto :goto_7c

    :cond_7b
    move-object v11, v10

    :goto_7c
    invoke-static {v11}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_88

    move/from16 v11, p4

    move-object/from16 v6, p6

    goto/16 :goto_1df

    :cond_88
    iput-object v12, v9, Lfg/c;->a:Ljava/lang/String;

    iget-object v9, v8, Ljh/j;->c:Lfg/c;

    const-string v11, "season"

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    iput v11, v9, Lfg/c;->j:I

    iget-object v9, v8, Ljh/j;->c:Lfg/c;

    iget v11, v9, Lfg/c;->j:I

    if-nez v11, :cond_9f

    move/from16 v11, p4

    iput v11, v9, Lfg/c;->j:I

    goto :goto_a1

    :cond_9f
    move/from16 v11, p4

    :goto_a1
    const-string v12, "episode_num"

    invoke-virtual {v6, v12, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    iput v12, v9, Lfg/c;->k:I

    const-string v9, "title"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_df

    const-string v9, " - S"

    invoke-static {v6, v9, v3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v12

    if-eqz v12, :cond_df

    invoke-static {v6, v9}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/4 v12, 0x6

    const-string v13, " - "

    invoke-static {v12, v9, v13}, Lxc/n;->K(ILjava/lang/String;Ljava/lang/String;)I

    move-result v12

    const/4 v13, -0x1

    if-ne v12, v13, :cond_ce

    const-string v9, ""

    goto :goto_d8

    :cond_ce
    const/4 v13, 0x3

    add-int/2addr v13, v12

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v12

    invoke-virtual {v9, v13, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    :goto_d8
    invoke-static {v9}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_df

    move-object v6, v9

    :cond_df
    iget-object v9, v8, Ljh/j;->c:Lfg/c;

    iput-object v6, v9, Lfg/c;->l:Ljava/lang/String;

    if-eqz v1, :cond_100

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v6

    const/4 v9, 0x0

    :goto_ea
    if-ge v9, v6, :cond_100

    invoke-virtual {v1, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    const-string v13, "season_number"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v13

    iget-object v14, v8, Ljh/j;->c:Lfg/c;

    iget v14, v14, Lfg/c;->j:I

    if-ne v13, v14, :cond_fd

    goto :goto_101

    :cond_fd
    add-int/lit8 v9, v9, 0x1

    goto :goto_ea

    :cond_100
    move-object v12, v10

    :goto_101
    const-string v6, "movie_image"

    if-eqz v7, :cond_10a

    invoke-virtual {v7, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_10b

    :cond_10a
    move-object v9, v10

    :goto_10b
    invoke-static {v9}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v13, "bdi"

    invoke-virtual {v8, v13, v9}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v9, v8, Ljh/j;->c:Lfg/c;

    if-eqz v7, :cond_11d

    invoke-virtual {v7, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_11e

    :cond_11d
    move-object v6, v10

    :goto_11e
    invoke-static {v6}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_146

    if-eqz v12, :cond_12d

    const-string v6, "cover_big"

    invoke-virtual {v12, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_12e

    :cond_12d
    move-object v6, v10

    :goto_12e
    invoke-static {v6}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_146

    if-eqz v12, :cond_13d

    const-string v6, "season.cover"

    invoke-virtual {v12, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_13e

    :cond_13d
    move-object v6, v10

    :goto_13e
    invoke-static {v6}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_146

    move-object/from16 v6, p5

    :cond_146
    iput-object v6, v9, Lfg/c;->p:Ljava/lang/String;

    iget-object v6, v8, Ljh/j;->c:Lfg/c;

    const-string v9, "plot"

    if-eqz v7, :cond_153

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    goto :goto_154

    :cond_153
    move-object v13, v10

    :goto_154
    invoke-static {v13}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_16e

    if-eqz v12, :cond_163

    const-string v13, "overview"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    goto :goto_164

    :cond_163
    move-object v13, v10

    :goto_164
    invoke-static {v13}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_16e

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    :cond_16e
    iput-object v13, v6, Lfg/c;->b:Ljava/lang/String;

    iget-object v6, v8, Ljh/j;->c:Lfg/c;

    const-string v9, "cast"

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lvg/e1;->Y(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v9

    iput-object v9, v6, Lfg/c;->d:Ljava/util/List;

    iget-object v6, v8, Ljh/j;->c:Lfg/c;

    const-string v9, "director"

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lvg/e1;->Y(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v9

    iput-object v9, v6, Lfg/c;->e:Ljava/util/List;

    iget-object v6, v8, Ljh/j;->c:Lfg/c;

    const-string v9, "genre"

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lvg/e1;->Y(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v9

    iput-object v9, v6, Lfg/c;->c:Ljava/util/List;

    iget-object v6, v8, Ljh/j;->c:Lfg/c;

    if-eqz v7, :cond_1a5

    const-string v9, "releasedate"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_1a6

    :cond_1a5
    move-object v9, v10

    :goto_1a6
    invoke-static {v9}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_1c0

    if-eqz v12, :cond_1b4

    const-string v9, "air_date"

    invoke-virtual {v12, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    :cond_1b4
    invoke-static {v10}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_1c0

    const-string v9, "releaseDate"

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :cond_1c0
    invoke-static {v9}, Lvg/e1;->Z(Ljava/lang/String;)I

    move-result v9

    iput v9, v6, Lfg/c;->f:I

    iget-object v6, v8, Ljh/j;->c:Lfg/c;

    const/16 v9, 0x3e8

    int-to-long v9, v9

    if-eqz v7, :cond_1d4

    const-string v12, "duration_secs"

    invoke-virtual {v7, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v12

    goto :goto_1d6

    :cond_1d4
    const-wide/16 v12, 0x0

    :goto_1d6
    mul-long v9, v9, v12

    iput-wide v9, v6, Lfg/c;->h:J

    move-object/from16 v6, p6

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1df
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_a

    :cond_1e3
    return-void
.end method

.method public final W(Loh/a4;)V
    .registers 11

    invoke-virtual {p0}, Lvg/e1;->P()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_8

    goto/16 :goto_fe

    :cond_8
    sget-object v1, Lbg/f;->a:Lbg/f;

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    sget-object v1, Lvh/f1;->j:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "username"

    invoke-virtual {p0}, Lvg/e1;->U()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "password"

    invoke-virtual {p0}, Lvg/e1;->Q()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    sget-object v1, Lvh/f1;->k:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "action"

    invoke-virtual {v0, v2, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Log/m;->a:Log/a0$a;

    const/4 v2, 0x0

    if-eqz v1, :cond_46

    goto :goto_47

    :cond_46
    move-object v1, v2

    :goto_47
    iget-object v1, v1, Log/a0$a;->m:Lag/z;

    const-string v3, "ua"

    invoke-virtual {v1, v3}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcc/j;

    const-string v4, "User-Agent"

    invoke-direct {v3, v4, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6b
    :goto_6b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_80

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcc/j;

    iget-object v5, v5, Lcc/j;->b:Ljava/lang/Object;

    if-eqz v5, :cond_6b

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6b

    :cond_80
    invoke-static {v3}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v1

    invoke-static {v1}, Ldc/a0;->c(I)I

    move-result v1

    const/16 v4, 0x10

    if-ge v1, v4, :cond_8e

    const/16 v1, 0x10

    :cond_8e
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4, v1}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_99
    if-ge v6, v1, :cond_ab

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Lcc/j;

    iget-object v8, v7, Lcc/j;->a:Ljava/lang/Object;

    iget-object v7, v7, Lcc/j;->b:Ljava/lang/Object;

    invoke-interface {v4, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_99

    :cond_ab
    const/16 v1, 0xc

    invoke-static {v0, v4, v2, v1}, Lbg/f;->o(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/io/BufferedReader;

    move-result-object v0

    if-eqz v0, :cond_fe

    :try_start_b3
    sget-object v1, Lag/k;->a:Lcc/n;

    invoke-static {v0}, Lag/k;->e(Ljava/io/Reader;)Landroid/util/JsonReader;

    move-result-object v1
    :try_end_b9
    .catchall {:try_start_b3 .. :try_end_b9} :catchall_f0

    :try_start_b9
    invoke-virtual {v1}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;
    :try_end_bc
    .catch Ljava/io/EOFException; {:try_start_b9 .. :try_end_bc} :catch_e7
    .catchall {:try_start_b9 .. :try_end_bc} :catchall_e5

    :try_start_bc
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Landroid/util/JsonReader;->beginArray()V

    :goto_c4
    invoke-virtual {v1}, Landroid/util/JsonReader;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_e1

    new-instance v3, Lvg/e1$a;

    invoke-direct {v3, v5}, Lvg/e1$a;-><init>(I)V

    sget-object v4, Lag/k;->a:Lcc/n;

    new-instance v4, Lag/e;

    const/4 v6, 0x6

    invoke-direct {v4, v6, v3, v1}, Lag/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1, v4}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    invoke-virtual {p1, v3}, Loh/a4;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c4

    :cond_e1
    invoke-virtual {v1}, Landroid/util/JsonReader;->endArray()V

    goto :goto_e9

    :catchall_e5
    move-exception p1

    goto :goto_f2

    :catch_e7
    sget-object p1, Lag/g0;->c:Lcc/n;
    :try_end_e9
    .catchall {:try_start_bc .. :try_end_e9} :catchall_e5

    :goto_e9
    :try_start_e9
    invoke-virtual {v1}, Landroid/util/JsonReader;->close()V
    :try_end_ec
    .catchall {:try_start_e9 .. :try_end_ec} :catchall_f0

    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    return-void

    :catchall_f0
    move-exception p1

    goto :goto_f8

    :goto_f2
    :try_start_f2
    throw p1
    :try_end_f3
    .catchall {:try_start_f2 .. :try_end_f3} :catchall_f3

    :catchall_f3
    move-exception v2

    :try_start_f4
    invoke-static {v1, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_f8
    .catchall {:try_start_f4 .. :try_end_f8} :catchall_f0

    :goto_f8
    :try_start_f8
    throw p1
    :try_end_f9
    .catchall {:try_start_f8 .. :try_end_f9} :catchall_f9

    :catchall_f9
    move-exception v1

    invoke-static {v0, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1

    :cond_fe
    :goto_fe
    return-void
.end method

.method public final X(Lng/e;)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0, p1}, Lvg/e1;->C(Lng/e;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_14

    iget-object p1, p0, Lvg/e1;->i:Lvg/e1$b;

    iget-object p1, p1, Lvg/e1$b;->d:Ljava/lang/Object;

    invoke-static {p1}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_14

    const-string p1, "ts"

    :cond_14
    const-string v0, "hls"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const-string p1, "m3u8"

    :cond_1e
    return-object p1
.end method

.method public final a()Log/m$a;
    .registers 2

    iget-object v0, p0, Lvg/e1;->i:Lvg/e1$b;

    iget-object v0, v0, Lvg/e1$b;->j:Log/m$a;

    if-nez v0, :cond_a

    invoke-super {p0}, Log/m;->a()Log/m$a;

    move-result-object v0

    :cond_a
    return-object v0
.end method

.method public final d()D
    .registers 3

    iget-object v0, p0, Lvg/e1;->i:Lvg/e1$b;

    iget-object v1, v0, Lvg/e1$b;->i:Lvg/g1;

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Lvg/x;->d()D

    move-result-wide v0

    return-wide v0

    :cond_b
    iget v0, v0, Lvg/e1$b;->c:I

    int-to-double v0, v0

    return-wide v0
.end method

.method public final f(Lng/e;)Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lvg/e1;->i:Lvg/e1$b;

    iget-object v0, v0, Lvg/e1$b;->i:Lvg/g1;

    if-eqz v0, :cond_16

    invoke-virtual {v0, p1}, Lvg/x;->f(Lng/e;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_16

    const-string v1, "://"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_16

    return-object v0

    :cond_16
    invoke-virtual {p0}, Lvg/e1;->P()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_1e

    const/4 p1, 0x0

    return-object p1

    :cond_1e
    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "live"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {p0}, Lvg/e1;->U()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {p0}, Lvg/e1;->Q()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    iget-object v1, p1, Lng/e;->g:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lvg/e1;->X(Lng/e;)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final i(Lhh/o;)Ljava/util/List;
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lhh/o;",
            ")",
            "Ljava/util/List<",
            "Lhh/z;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    iget-object v1, v0, Lvg/e1;->i:Lvg/e1$b;

    iget-object v1, v1, Lvg/e1$b;->i:Lvg/g1;

    if-eqz v1, :cond_f

    move-object/from16 v2, p1

    invoke-virtual {v1, v2}, Log/m;->i(Lhh/o;)Ljava/util/List;

    move-result-object v1

    return-object v1

    :cond_f
    invoke-virtual {v0}, Lvg/e1;->P()Landroid/net/Uri;

    move-result-object v1

    if-nez v1, :cond_18

    sget-object v1, Ldc/u;->a:Ldc/u;

    return-object v1

    :cond_18
    sget-object v2, Lkg/g3;->B1:Lkg/g3;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lkg/g3;->l(Z)Z

    move-result v2

    if-nez v2, :cond_23

    const/4 v2, 0x0

    goto :goto_39

    :cond_23
    invoke-virtual {v0}, Lvg/e1;->d()D

    move-result-wide v4

    double-to-int v2, v4

    div-int/lit8 v2, v2, 0x18

    sget-object v4, Lkg/g3;->K0:Lkg/g3;

    invoke-virtual {v4, v3}, Lkg/g3;->t(Z)J

    move-result-wide v3

    long-to-int v4, v3

    if-lez v4, :cond_37

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    :cond_37
    mul-int/lit8 v2, v2, -0x1

    :goto_39
    invoke-virtual {v1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v3

    sget-object v4, Lvh/f1;->n:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v3, v5}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v3

    invoke-virtual {v0}, Lvg/e1;->U()Ljava/lang/String;

    move-result-object v5

    const-string v6, "username"

    invoke-virtual {v3, v6, v5}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v3

    invoke-virtual {v0}, Lvg/e1;->Q()Ljava/lang/String;

    move-result-object v5

    const-string v7, "password"

    invoke-virtual {v3, v7, v5}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v3

    iget-object v5, v0, Log/m;->a:Log/a0$a;

    const/4 v8, 0x0

    if-eqz v5, :cond_63

    goto :goto_64

    :cond_63
    move-object v5, v8

    :goto_64
    invoke-static {v5}, Lhh/o;->a(Log/a0$a;)Z

    move-result v5

    const/4 v9, 0x2

    if-eqz v5, :cond_74

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    invoke-static {v9, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    goto :goto_7d

    :cond_74
    const/4 v5, 0x7

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    :goto_7d
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v5, "prev_days"

    invoke-virtual {v3, v5, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v2

    const-string v3, "next_days"

    const-string v5, "2"

    invoke-virtual {v2, v3, v5}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v1

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    invoke-virtual {v0}, Lvg/e1;->U()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v6, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    invoke-virtual {v0}, Lvg/e1;->Q()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v7, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Log/m;->a:Log/a0$a;

    if-eqz v2, :cond_ba

    move-object v8, v2

    :cond_ba
    iget v2, v8, Log/a0$a;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    new-instance v15, Landroid/util/SparseArray;

    invoke-direct {v15}, Landroid/util/SparseArray;-><init>()V

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v15, v9, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    new-instance v10, Lhh/z;

    const/4 v11, 0x2

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x98

    invoke-direct/range {v10 .. v17}, Lhh/z;-><init>(ILjava/lang/String;Ljava/util/List;ZLandroid/util/SparseArray;Ljava/lang/String;I)V

    invoke-static {v10}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method public final m(Lng/e;Lng/h;I)Ljava/lang/String;
    .registers 16

    iget-object v0, p0, Lvg/e1;->i:Lvg/e1$b;

    iget-object v0, v0, Lvg/e1$b;->i:Lvg/g1;

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    invoke-virtual {v0, p1, p2, p3}, Lvg/x;->m(Lng/e;Lng/h;I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_16

    const-string v2, "://"

    invoke-static {v0, v2, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_16

    return-object v0

    :cond_16
    invoke-virtual {p0}, Lvg/e1;->P()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_1f

    const-string p1, ""

    return-object p1

    :cond_1f
    iget-object v2, p0, Log/m;->a:Log/a0$a;

    const/4 v3, 0x0

    if-eqz v2, :cond_25

    goto :goto_26

    :cond_25
    move-object v2, v3

    :goto_26
    iget-object v2, v2, Log/a0$a;->m:Lag/z;

    const-string v4, "pp:arproto"

    invoke-virtual {v2, v4}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_3b

    const-string v4, "auto"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3b

    goto :goto_3c

    :cond_3b
    move-object v2, v3

    :goto_3c
    const-string v4, "xc"

    const-string v5, "xui"

    if-nez v2, :cond_e5

    iget-object v6, p0, Lvg/e1;->h:Ljava/lang/String;

    if-nez v6, :cond_e5

    sget-object v6, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0, p3, v0, p1, p2}, Lvg/e1;->T(ILandroid/net/Uri;Lng/e;Lng/h;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lbg/f;->b(Ljava/util/LinkedHashMap;Ljava/lang/String;)Lcc/j;

    move-result-object v6

    iget-object v7, v6, Lcc/j;->a:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    iget-object v6, v6, Lcc/j;->b:Ljava/lang/Object;

    check-cast v6, Ljava/util/Map;

    const/16 v8, 0xc8

    if-ne v7, v8, :cond_c7

    const-string v7, "content-type"

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    if-eqz v9, :cond_93

    check-cast v9, Ljava/lang/Iterable;

    instance-of v10, v9, Ljava/util/Collection;

    if-eqz v10, :cond_7a

    move-object v10, v9

    check-cast v10, Ljava/util/Collection;

    invoke-interface {v10}, Ljava/util/Collection;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_7a

    goto :goto_93

    :cond_7a
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_7e
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_93

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    const-string v11, "video/"

    invoke-static {v10, v11, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v10

    if-eqz v10, :cond_7e

    goto :goto_c3

    :cond_93
    :goto_93
    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    if-eqz v6, :cond_c7

    check-cast v6, Ljava/lang/Iterable;

    instance-of v7, v6, Ljava/util/Collection;

    if-eqz v7, :cond_ab

    move-object v7, v6

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_ab

    goto :goto_c7

    :cond_ab
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_af
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_c7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    const-string v9, "application/"

    invoke-static {v7, v9, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-eqz v7, :cond_af

    :goto_c3
    sget-object v1, Lag/g0;->c:Lcc/n;

    iput-object v5, p0, Lvg/e1;->h:Ljava/lang/String;

    :cond_c7
    :goto_c7
    iget-object v1, p0, Lvg/e1;->h:Ljava/lang/String;

    if-nez v1, :cond_e5

    invoke-virtual {p0, p3, v0, p1, p2}, Lvg/e1;->S(ILandroid/net/Uri;Lng/e;Lng/h;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lbg/f;->b(Ljava/util/LinkedHashMap;Ljava/lang/String;)Lcc/j;

    move-result-object v1

    iget-object v3, v1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast v1, Ljava/util/Map;

    sget-object v1, Lag/g0;->c:Lcc/n;

    if-ne v3, v8, :cond_e5

    iput-object v4, p0, Lvg/e1;->h:Ljava/lang/String;

    :cond_e5
    if-nez v2, :cond_e9

    iget-object v2, p0, Lvg/e1;->h:Ljava/lang/String;

    :cond_e9
    invoke-static {v2, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f4

    invoke-virtual {p0, p3, v0, p1, p2}, Lvg/e1;->T(ILandroid/net/Uri;Lng/e;Lng/h;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_f4
    invoke-static {v2, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ff

    invoke-virtual {p0, p3, v0, p1, p2}, Lvg/e1;->S(ILandroid/net/Uri;Lng/e;Lng/h;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_ff
    invoke-virtual {p0, p3, v0, p1, p2}, Lvg/e1;->S(ILandroid/net/Uri;Lng/e;Lng/h;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final n()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final o()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final s()Z
    .registers 3

    iget-object v0, p0, Lvg/e1;->i:Lvg/e1$b;

    iget-object v1, v0, Lvg/e1$b;->i:Lvg/g1;

    if-eqz v1, :cond_9

    iget-boolean v0, v1, Lvg/x;->f:Z

    return v0

    :cond_9
    iget-boolean v0, v0, Lvg/e1$b;->b:Z

    return v0
.end method

.method public final t()Z
    .registers 6

    iget-object v0, p0, Lvg/e1;->b:Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_d

    move-object v4, v0

    goto :goto_e

    :cond_d
    move-object v4, v3

    :goto_e
    iget-object v4, v4, Log/a0$a;->f:Ljava/lang/String;

    if-eqz v4, :cond_1a

    if-eqz v0, :cond_15

    move-object v3, v0

    :cond_15
    iget-object v0, v3, Log/a0$a;->g:Ljava/lang/String;

    if-eqz v0, :cond_1a

    return v2

    :cond_1a
    return v1

    :cond_1b
    iget-object v0, p0, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_21

    move-object v4, v0

    goto :goto_22

    :cond_21
    move-object v4, v3

    :goto_22
    iget-object v4, v4, Log/a0$a;->f:Ljava/lang/String;

    if-eqz v4, :cond_37

    if-eqz v0, :cond_2a

    move-object v4, v0

    goto :goto_2b

    :cond_2a
    move-object v4, v3

    :goto_2b
    iget-object v4, v4, Log/a0$a;->g:Ljava/lang/String;

    if-eqz v4, :cond_37

    if-eqz v0, :cond_32

    move-object v3, v0

    :cond_32
    iget-object v0, v3, Log/a0$a;->e:Ljava/lang/String;

    if-eqz v0, :cond_37

    return v2

    :cond_37
    return v1
.end method

.method public final y()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lvg/e1;->i:Lvg/e1$b;

    iget-object v1, v0, Lvg/e1$b;->h:Ljava/lang/String;

    if-eqz v1, :cond_7

    return-object v1

    :cond_7
    iget-object v0, v0, Lvg/e1$b;->k:Lvg/a1$b;

    if-eqz v0, :cond_43

    iget-object v1, v0, Lvg/a1$b;->c:Ljava/lang/Integer;

    if-eqz v1, :cond_31

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f130195

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ": "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_31
    iget-boolean v0, v0, Lvg/a1$b;->a:Z

    if-eqz v0, :cond_43

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f1302dc

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_43
    const/4 v0, 0x0

    return-object v0
.end method

.method public final z(Lsh/h;Lvh/r0;Ljava/lang/String;)V
    .registers 34

    move-object/from16 v4, p0

    move-object/from16 v0, p3

    const-string v1, "generic"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v5, 0x3

    const/4 v6, 0x1

    const-string v7, "ts"

    const/4 v8, 0x0

    const-string v9, "auto"

    if-eqz v1, :cond_96

    iget-object v0, v4, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_1a

    move-object v8, v0

    :cond_1a
    iget-object v0, v8, Log/a0$a;->m:Lag/z;

    const-string v1, "stt"

    invoke-virtual {v0, v1}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_27

    move-object v0, v9

    :cond_27
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v8, 0x7f13014f

    invoke-virtual {v1, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v8, Lcc/j;

    invoke-direct {v8, v9, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lcc/j;

    const-string v9, "hls"

    const-string v10, "HLS"

    invoke-direct {v1, v9, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v9, Lcc/j;

    const-string v10, "MPEG-TS"

    invoke-direct {v9, v7, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v5, v5, [Lcc/j;

    aput-object v8, v5, v3

    aput-object v1, v5, v6

    aput-object v9, v5, v2

    invoke-static {v5}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    const v2, 0x7f130123

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Ljava/lang/CharSequence;

    new-instance v10, Lgg/a;

    const/16 v2, 0xf

    invoke-direct {v10, v2}, Lgg/a;-><init>(I)V

    new-instance v20, Lnh/x;

    const/4 v5, 0x2

    move-object/from16 v3, p2

    move-object v2, v0

    move-object/from16 v0, v20

    invoke-direct/range {v0 .. v5}, Lnh/x;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    move-object v1, v4

    const v21, 0xffdc

    move-object v2, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v4, p1

    move-object v5, v6

    move-object v6, v2

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    return-void

    :cond_96
    move-object v1, v4

    const-string v4, "archive"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_163

    iget-object v0, v1, Lvg/e1;->i:Lvg/e1$b;

    iget-boolean v0, v0, Lvg/e1$b;->b:Z

    const v4, 0x7f13004d

    if-eqz v0, :cond_ea

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v10, Lcc/j;

    invoke-direct {v10, v9, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lcc/j;

    const-string v9, "xc"

    const-string v11, "Standard"

    invoke-direct {v0, v9, v11}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v9, Lcc/j;

    const-string v11, "xui"

    const-string v12, "XUI"

    invoke-direct {v9, v11, v12}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v5, v5, [Lcc/j;

    aput-object v10, v5, v3

    aput-object v0, v5, v6

    aput-object v9, v5, v2

    invoke-static {v5}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v26

    const/16 v0, 0xc77

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v28

    const/16 v29, 0x30

    const-string v24, "API (try changing if not working)"

    const-string v25, "pp:arproto"

    const/16 v27, 0x0

    move-object/from16 v23, p1

    move-object/from16 v22, p2

    invoke-static/range {v22 .. v29}, Lvh/r0;->b(Lvh/r0;Lsh/h;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lgg/a;Ljava/lang/Integer;I)V

    :cond_ea
    iget-object v0, v1, Lvg/e1;->i:Lvg/e1$b;

    iget-boolean v0, v0, Lvg/e1$b;->b:Z

    if-eqz v0, :cond_163

    invoke-virtual {v1, v8}, Lvg/e1;->C(Lng/e;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_163

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "0"

    invoke-static {v2, v0}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    new-instance v2, Luc/f;

    const/16 v3, 0xc

    invoke-direct {v2, v6, v3, v6}, Luc/d;-><init>(III)V

    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v2}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_11e
    move-object v4, v2

    check-cast v4, Luc/e;

    iget-boolean v4, v4, Luc/e;->c:Z

    if-eqz v4, :cond_147

    move-object v4, v2

    check-cast v4, Luc/e;

    invoke-virtual {v4}, Luc/e;->nextInt()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f1302d0

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-string v7, " "

    invoke-static {v4, v7, v6}, Landroidx/appcompat/widget/z;->e(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4, v3}, Landroidx/appcompat/view/menu/r;->i(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    goto :goto_11e

    :cond_147
    invoke-static {v0, v3}, Ldc/b0;->k(Ljava/util/Map;Ljava/util/ArrayList;)Ljava/util/Map;

    move-result-object v26

    new-instance v0, Lgg/a;

    const/16 v2, 0x42

    invoke-direct {v0, v2}, Lgg/a;-><init>(I)V

    const/16 v28, 0x0

    const/16 v29, 0x50

    const-string v24, "stream duration"

    const-string v25, "pp:dur"

    move-object/from16 v23, p1

    move-object/from16 v22, p2

    move-object/from16 v27, v0

    invoke-static/range {v22 .. v29}, Lvh/r0;->b(Lvh/r0;Lsh/h;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lgg/a;Ljava/lang/Integer;I)V

    :cond_163
    return-void
.end method

###### Class vg.e1.a (vg.e1$a)
.class public final Lvg/e1$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:I

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public f:I

.field public g:I

.field public h:Z

.field public i:Ljava/lang/String;

.field public j:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lvg/e1$a;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, ""

    iput-object p1, p0, Lvg/e1$a;->a:Ljava/lang/String;

    const/4 p1, 0x0

    iput p1, p0, Lvg/e1$a;->b:I

    const/4 v0, 0x0

    iput-object v0, p0, Lvg/e1$a;->c:Ljava/lang/String;

    iput-object v0, p0, Lvg/e1$a;->d:Ljava/lang/String;

    iput-object v0, p0, Lvg/e1$a;->e:Ljava/lang/String;

    iput p1, p0, Lvg/e1$a;->f:I

    iput p1, p0, Lvg/e1$a;->g:I

    iput-boolean p1, p0, Lvg/e1$a;->h:Z

    iput-object v0, p0, Lvg/e1$a;->i:Ljava/lang/String;

    iput-object v0, p0, Lvg/e1$a;->j:Ljava/lang/String;

    return-void
.end method

###### Class vg.e1.b (vg.e1$b)
.class public final Lvg/e1$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field public a:Ljava/lang/Object;

.field public b:Z

.field public c:I

.field public d:Ljava/lang/Object;

.field public e:Z

.field public f:J

.field public g:I

.field public h:Ljava/lang/String;

.field public i:Lvg/g1;

.field public j:Log/m$a;

.field public k:Lvg/a1$b;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "m3u8"

    const-string v1, "ts"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldc/l;->F([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lvg/e1$b;->d:Ljava/lang/Object;

    const/4 v0, 0x1

    iput v0, p0, Lvg/e1$b;->g:I

    return-void
.end method

###### Class vg.y0 (vg.y0)
.class public final synthetic Lvg/y0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Lvg/a1;

.field public final synthetic c:Lkotlin/jvm/internal/a0;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lvg/a1;Lkotlin/jvm/internal/a0;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/y0;->a:Ljava/lang/String;

    iput-object p2, p0, Lvg/y0;->b:Lvg/a1;

    iput-object p3, p0, Lvg/y0;->c:Lkotlin/jvm/internal/a0;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    check-cast p1, Ljava/lang/Integer;

    check-cast p2, Ljava/lang/Exception;

    iget-object p2, p0, Lvg/y0;->b:Lvg/a1;

    iget-object p2, p2, Lvg/a1;->a:Lvg/e1;

    invoke-virtual {p2}, Lvg/e1;->U()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lvg/e1;->Q()Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x6

    iget-object v2, p0, Lvg/y0;->a:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v1

    const-string v2, "get.php"

    invoke-static {v1, v2}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-string v2, "username"

    invoke-virtual {v1, v0, v2}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "password"

    invoke-virtual {v1, p2, v0}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "type"

    const-string v0, "m3u_plus"

    invoke-virtual {v1, v0, p2}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "output"

    const-string v0, "ts"

    invoke-virtual {v1, v0, p2}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p2, v1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {p2}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    sget-object v0, Lbg/f;->a:Lbg/f;

    const/16 v0, 0x400

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v1, 0x2e

    invoke-static {p2, v3, v0, v1}, Lbg/f;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_61

    const-string v0, "#EXTINF"

    const/4 v1, 0x0

    invoke-static {p2, v0, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_61

    new-instance p1, Lvg/a1$b;

    const/16 p2, 0xd

    invoke-direct {p1, v3, p2}, Lvg/a1$b;-><init>(Ljava/lang/Integer;I)V

    goto :goto_69

    :cond_61
    new-instance p2, Lvg/a1$b;

    const/16 v0, 0xb

    invoke-direct {p2, p1, v0}, Lvg/a1$b;-><init>(Ljava/lang/Integer;I)V

    move-object p1, p2

    :goto_69
    iget-object p2, p0, Lvg/y0;->c:Lkotlin/jvm/internal/a0;

    iput-object p1, p2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
