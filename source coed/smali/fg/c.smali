###### Class fg.c (fg.c)
.class public final Lfg/c;
.super Ljava/lang/Object;


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public f:I

.field public g:J

.field public h:J

.field public i:Ljava/lang/String;

.field public j:I

.field public k:I

.field public l:Ljava/lang/String;

.field public m:I

.field public n:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public o:I

.field public p:Ljava/lang/String;

.field public q:D

.field public r:I

.field public s:Ljava/lang/String;

.field public t:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lfg/c;->a:Ljava/lang/String;

    const-string v0, "_"

    iput-object v0, p0, Lfg/c;->i:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 15

    move-object v0, p0

    move-wide v1, p2

    move-wide v3, p4

    move-object v5, p6

    invoke-direct/range {v0 .. v5}, Lfg/c;-><init>(JJLjava/lang/String;)V

    iput-object p7, v0, Lfg/c;->a:Ljava/lang/String;

    iput-object p8, v0, Lfg/c;->b:Ljava/lang/String;

    iput p1, v0, Lfg/c;->f:I

    return-void
.end method

.method public constructor <init>(JJLjava/lang/String;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lfg/c;->a:Ljava/lang/String;

    iput-wide p1, p0, Lfg/c;->g:J

    iput-wide p3, p0, Lfg/c;->h:J

    iput-object p5, p0, Lfg/c;->i:Ljava/lang/String;

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 4

    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    if-eqz v0, :cond_2e

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_2e

    :cond_c
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1, p0}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10

    return-object p1

    :cond_23
    new-instance v0, Ljava/util/ArrayList;

    check-cast p1, Ljava/util/Collection;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0

    :cond_2e
    :goto_2e
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static b(Lfg/c;Ljava/lang/String;Lag/a0;I)Lfg/c;
    .registers 10

    and-int/lit8 v0, p3, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p1, v1

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_b

    move-object p2, v1

    :cond_b
    if-eqz p2, :cond_13

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide p2, p2, Lag/a0;->a:J

    goto :goto_15

    :cond_13
    const-wide/16 p2, 0x0

    :goto_15
    new-instance v0, Lfg/c;

    iget-wide v1, p0, Lfg/c;->g:J

    add-long/2addr v1, p2

    iget-wide v3, p0, Lfg/c;->h:J

    add-long/2addr v3, p2

    if-nez p1, :cond_21

    iget-object p1, p0, Lfg/c;->i:Ljava/lang/String;

    :cond_21
    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lfg/c;-><init>(JJLjava/lang/String;)V

    iget-object p1, p0, Lfg/c;->a:Ljava/lang/String;

    iput-object p1, v0, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {p0}, Lfg/c;->i()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lfg/c;->b:Ljava/lang/String;

    invoke-virtual {p0}, Lfg/c;->g()Ljava/util/List;

    move-result-object p1

    iput-object p1, v0, Lfg/c;->c:Ljava/util/List;

    invoke-virtual {p0}, Lfg/c;->f()Ljava/util/List;

    move-result-object p1

    iput-object p1, v0, Lfg/c;->d:Ljava/util/List;

    invoke-virtual {p0}, Lfg/c;->j()Ljava/util/List;

    move-result-object p1

    iput-object p1, v0, Lfg/c;->e:Ljava/util/List;

    iget p1, p0, Lfg/c;->f:I

    iput p1, v0, Lfg/c;->f:I

    iget p1, p0, Lfg/c;->j:I

    iput p1, v0, Lfg/c;->j:I

    iget p1, p0, Lfg/c;->k:I

    iput p1, v0, Lfg/c;->k:I

    iget-object p1, p0, Lfg/c;->l:Ljava/lang/String;

    iput-object p1, v0, Lfg/c;->l:Ljava/lang/String;

    iget p1, p0, Lfg/c;->m:I

    iput p1, v0, Lfg/c;->m:I

    invoke-virtual {p0}, Lfg/c;->h()Ljava/util/List;

    move-result-object p1

    iput-object p1, v0, Lfg/c;->n:Ljava/util/List;

    iget p1, p0, Lfg/c;->o:I

    iput p1, v0, Lfg/c;->o:I

    iget-object p1, p0, Lfg/c;->p:Ljava/lang/String;

    iput-object p1, v0, Lfg/c;->p:Ljava/lang/String;

    iget-wide p1, p0, Lfg/c;->q:D

    iput-wide p1, v0, Lfg/c;->q:D

    iget p1, p0, Lfg/c;->r:I

    iput p1, v0, Lfg/c;->r:I

    iget-object p1, p0, Lfg/c;->s:Ljava/lang/String;

    iput-object p1, v0, Lfg/c;->s:Ljava/lang/String;

    iget-object p0, p0, Lfg/c;->t:Ljava/lang/String;

    iput-object p0, v0, Lfg/c;->t:Ljava/lang/String;

    return-object v0
.end method

.method public static l(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .registers 5

    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    if-eqz v0, :cond_59

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_59

    :cond_c
    move-object v1, p0

    check-cast v1, Ljava/util/Collection;

    if-eqz v1, :cond_58

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_18

    goto :goto_58

    :cond_18
    invoke-interface {p0, v0}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_1f

    goto :goto_59

    :cond_1f
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v2, v1

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast p0, Ljava/util/Collection;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    check-cast p1, Ljava/lang/Iterable;

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3d
    :goto_3d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_54

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3d

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3d

    :cond_54
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-object v0

    :cond_58
    :goto_58
    return-object p1

    :cond_59
    :goto_59
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public final c()Ljava/lang/String;
    .registers 10

    iget-object v0, p0, Lfg/c;->l:Ljava/lang/String;

    iget v1, p0, Lfg/c;->j:I

    const-string v2, "]"

    const-string v3, " ["

    const-string v4, " E"

    const-string v5, "S"

    if-lez v1, :cond_1f

    iget v6, p0, Lfg/c;->k:I

    if-lez v6, :cond_1f

    iget v7, p0, Lfg/c;->m:I

    if-lez v7, :cond_1f

    invoke-static {v5, v1, v4, v6, v3}, Landroidx/appcompat/widget/z;->f(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v1, v7, v2}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_3f

    :cond_1f
    iget v6, p0, Lfg/c;->k:I

    const-string v7, "E"

    if-lez v6, :cond_2e

    iget v8, p0, Lfg/c;->m:I

    if-lez v8, :cond_2e

    invoke-static {v7, v6, v3, v8, v2}, Landroidx/mediarouter/media/x;->c(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_3f

    :cond_2e
    if-lez v1, :cond_37

    if-lez v6, :cond_37

    invoke-static {v1, v5, v6, v4}, Landroidx/appcompat/widget/p;->a(ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_3f

    :cond_37
    if-lez v6, :cond_3e

    invoke-static {v6, v7}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_3f

    :cond_3e
    const/4 v1, 0x0

    :goto_3f
    if-eqz v1, :cond_43

    const/4 v2, 0x1

    goto :goto_44

    :cond_43
    const/4 v2, 0x0

    :goto_44
    if-eqz v0, :cond_4f

    if-eqz v2, :cond_4f

    const-string v2, " \u2014 "

    invoke-static {v1, v2, v0}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_4f
    if-nez v0, :cond_56

    if-eqz v2, :cond_54

    return-object v1

    :cond_54
    const-string v0, ""

    :cond_56
    return-object v0
.end method

.method public final d()Ljava/lang/String;
    .registers 8

    iget v0, p0, Lfg/c;->j:I

    const-string v1, " P"

    const-string v2, " E"

    const-string v3, "S"

    if-lez v0, :cond_1e

    iget v4, p0, Lfg/c;->k:I

    if-lez v4, :cond_1e

    iget v5, p0, Lfg/c;->m:I

    if-lez v5, :cond_1e

    invoke-static {v3, v0, v2, v4, v1}, Landroidx/appcompat/widget/z;->f(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1e
    iget v4, p0, Lfg/c;->k:I

    const-string v5, "E"

    if-lez v4, :cond_2d

    iget v6, p0, Lfg/c;->m:I

    if-lez v6, :cond_2d

    invoke-static {v4, v5, v6, v1}, Landroidx/appcompat/widget/p;->a(ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2d
    if-lez v0, :cond_36

    if-lez v4, :cond_36

    invoke-static {v0, v3, v4, v2}, Landroidx/appcompat/widget/p;->a(ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_36
    if-lez v4, :cond_3d

    invoke-static {v4, v5}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_3d
    iget-object v0, p0, Lfg/c;->l:Ljava/lang/String;

    if-eqz v0, :cond_4b

    invoke-static {v0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_48

    goto :goto_4b

    :cond_48
    iget-object v0, p0, Lfg/c;->l:Ljava/lang/String;

    return-object v0

    :cond_4b
    :goto_4b
    const-string v0, ""

    return-object v0
.end method

.method public final e()Ljava/lang/String;
    .registers 4

    invoke-virtual {p0}, Lfg/c;->c()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lfg/c;->a:Ljava/lang/String;

    return-object v0

    :cond_d
    iget-object v1, p0, Lfg/c;->l:Ljava/lang/String;

    if-eqz v1, :cond_1a

    iget-object v1, p0, Lfg/c;->a:Ljava/lang/String;

    const-string v2, " \u2014 "

    invoke-static {v1, v2, v0}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1a
    iget-object v1, p0, Lfg/c;->a:Ljava/lang/String;

    const-string v2, "  "

    invoke-static {v1, v2, v0}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final f()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lfg/c;->d:Ljava/util/List;

    if-nez v0, :cond_6

    sget-object v0, Ldc/u;->a:Ldc/u;

    :cond_6
    return-object v0
.end method

.method public final g()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lfg/c;->c:Ljava/util/List;

    if-nez v0, :cond_6

    sget-object v0, Ldc/u;->a:Ldc/u;

    :cond_6
    return-object v0
.end method

.method public final h()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lfg/c;->n:Ljava/util/List;

    if-nez v0, :cond_6

    sget-object v0, Ldc/u;->a:Ldc/u;

    :cond_6
    return-object v0
.end method

.method public final i()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lfg/c;->b:Ljava/lang/String;

    if-nez v0, :cond_6

    const-string v0, ""

    :cond_6
    return-object v0
.end method

.method public final j()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lfg/c;->e:Ljava/util/List;

    if-nez v0, :cond_6

    sget-object v0, Ldc/u;->a:Ldc/u;

    :cond_6
    return-object v0
.end method

.method public final k()I
    .registers 2

    iget v0, p0, Lfg/c;->k:I

    return v0
.end method

.method public final m(Lfg/c;)Z
    .registers 9

    invoke-virtual {p0}, Lfg/c;->i()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_d

    invoke-static {v0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_22

    :cond_d
    invoke-virtual {p1}, Lfg/c;->i()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_22

    invoke-static {v0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_22

    :cond_1a
    invoke-virtual {p1}, Lfg/c;->i()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lfg/c;->b:Ljava/lang/String;

    const/4 v0, 0x1

    goto :goto_23

    :cond_22
    :goto_22
    const/4 v0, 0x0

    :goto_23
    iget v2, p0, Lfg/c;->f:I

    const/16 v3, 0x76c

    if-ge v2, v3, :cond_30

    iget v2, p1, Lfg/c;->f:I

    if-le v2, v3, :cond_30

    iput v2, p0, Lfg/c;->f:I

    const/4 v0, 0x1

    :cond_30
    iget v2, p0, Lfg/c;->j:I

    if-nez v2, :cond_3b

    iget v2, p1, Lfg/c;->j:I

    if-lez v2, :cond_3b

    iput v2, p0, Lfg/c;->j:I

    const/4 v0, 0x1

    :cond_3b
    iget v2, p0, Lfg/c;->k:I

    if-nez v2, :cond_46

    iget v2, p1, Lfg/c;->k:I

    if-lez v2, :cond_46

    iput v2, p0, Lfg/c;->k:I

    const/4 v0, 0x1

    :cond_46
    iget-object v2, p0, Lfg/c;->l:Ljava/lang/String;

    if-eqz v2, :cond_50

    invoke-static {v2}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_60

    :cond_50
    iget-object v2, p1, Lfg/c;->l:Ljava/lang/String;

    if-eqz v2, :cond_60

    invoke-static {v2}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5b

    goto :goto_60

    :cond_5b
    iget-object v0, p1, Lfg/c;->l:Ljava/lang/String;

    iput-object v0, p0, Lfg/c;->l:Ljava/lang/String;

    const/4 v0, 0x1

    :cond_60
    :goto_60
    iget v2, p0, Lfg/c;->m:I

    if-nez v2, :cond_6b

    iget v2, p1, Lfg/c;->m:I

    if-lez v2, :cond_6b

    iput v2, p0, Lfg/c;->m:I

    const/4 v0, 0x1

    :cond_6b
    iget v2, p0, Lfg/c;->o:I

    if-nez v2, :cond_76

    iget v2, p1, Lfg/c;->o:I

    if-lez v2, :cond_76

    iput v2, p0, Lfg/c;->o:I

    const/4 v0, 0x1

    :cond_76
    iget-wide v2, p0, Lfg/c;->q:D

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    cmpg-double v6, v2, v4

    if-gez v6, :cond_87

    iget-wide v2, p1, Lfg/c;->q:D

    cmpl-double v6, v2, v4

    if-lez v6, :cond_87

    iput-wide v2, p0, Lfg/c;->q:D

    const/4 v0, 0x1

    :cond_87
    iget-object v2, p0, Lfg/c;->p:Ljava/lang/String;

    if-eqz v2, :cond_91

    invoke-static {v2}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_a1

    :cond_91
    iget-object v2, p1, Lfg/c;->p:Ljava/lang/String;

    if-eqz v2, :cond_a1

    invoke-static {v2}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_9c

    goto :goto_a1

    :cond_9c
    iget-object v0, p1, Lfg/c;->p:Ljava/lang/String;

    iput-object v0, p0, Lfg/c;->p:Ljava/lang/String;

    const/4 v0, 0x1

    :cond_a1
    :goto_a1
    iget-object v2, p0, Lfg/c;->s:Ljava/lang/String;

    if-eqz v2, :cond_ab

    invoke-static {v2}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_bb

    :cond_ab
    iget-object v2, p1, Lfg/c;->s:Ljava/lang/String;

    if-eqz v2, :cond_bb

    invoke-static {v2}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_b6

    goto :goto_bb

    :cond_b6
    iget-object v0, p1, Lfg/c;->s:Ljava/lang/String;

    iput-object v0, p0, Lfg/c;->s:Ljava/lang/String;

    const/4 v0, 0x1

    :cond_bb
    :goto_bb
    iget-object v2, p0, Lfg/c;->t:Ljava/lang/String;

    if-eqz v2, :cond_c5

    invoke-static {v2}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_d5

    :cond_c5
    iget-object v2, p1, Lfg/c;->t:Ljava/lang/String;

    if-eqz v2, :cond_d5

    invoke-static {v2}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_d0

    goto :goto_d5

    :cond_d0
    iget-object v0, p1, Lfg/c;->t:Ljava/lang/String;

    iput-object v0, p0, Lfg/c;->t:Ljava/lang/String;

    const/4 v0, 0x1

    :cond_d5
    :goto_d5
    invoke-virtual {p0}, Lfg/c;->g()Ljava/util/List;

    move-result-object v2

    invoke-virtual {p1}, Lfg/c;->g()Ljava/util/List;

    move-result-object v3

    invoke-static {v2, v3}, Lfg/c;->l(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_e6

    iput-object v2, p0, Lfg/c;->c:Ljava/util/List;

    const/4 v0, 0x1

    :cond_e6
    invoke-virtual {p0}, Lfg/c;->f()Ljava/util/List;

    move-result-object v2

    invoke-virtual {p1}, Lfg/c;->f()Ljava/util/List;

    move-result-object v3

    invoke-static {v2, v3}, Lfg/c;->l(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_f7

    iput-object v2, p0, Lfg/c;->d:Ljava/util/List;

    const/4 v0, 0x1

    :cond_f7
    invoke-virtual {p0}, Lfg/c;->j()Ljava/util/List;

    move-result-object v2

    invoke-virtual {p1}, Lfg/c;->j()Ljava/util/List;

    move-result-object v3

    invoke-static {v2, v3}, Lfg/c;->l(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_108

    iput-object v2, p0, Lfg/c;->e:Ljava/util/List;

    const/4 v0, 0x1

    :cond_108
    invoke-virtual {p0}, Lfg/c;->h()Ljava/util/List;

    move-result-object v2

    invoke-virtual {p1}, Lfg/c;->h()Ljava/util/List;

    move-result-object p1

    invoke-static {v2, p1}, Lfg/c;->l(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_119

    iput-object p1, p0, Lfg/c;->n:Ljava/util/List;

    return v1

    :cond_119
    return v0
.end method

.method public final n()Z
    .registers 2

    iget-object v0, p0, Lfg/c;->l:Ljava/lang/String;

    if-nez v0, :cond_12

    iget v0, p0, Lfg/c;->j:I

    if-nez v0, :cond_12

    iget v0, p0, Lfg/c;->k:I

    if-nez v0, :cond_12

    iget v0, p0, Lfg/c;->m:I

    if-nez v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public final o(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lfg/c;->d:Ljava/util/List;

    return-void
.end method

.method public final p(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lfg/c;->b:Ljava/lang/String;

    return-void
.end method

.method public final q(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lfg/c;->e:Ljava/util/List;

    return-void
.end method

.method public final r(I)V
    .registers 2

    iput p1, p0, Lfg/c;->k:I

    return-void
.end method

.method public final s(J)V
    .registers 3

    iput-wide p1, p0, Lfg/c;->h:J

    return-void
.end method

.method public final t(I)V
    .registers 2

    iput p1, p0, Lfg/c;->f:I

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 8

    iget-object v0, p0, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {p0}, Lfg/c;->n()Z

    move-result v1

    if-eqz v1, :cond_a

    const/4 v1, 0x0

    goto :goto_2e

    :cond_a
    iget v1, p0, Lfg/c;->j:I

    iget v2, p0, Lfg/c;->k:I

    iget v3, p0, Lfg/c;->m:I

    iget-object v4, p0, Lfg/c;->l:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " - "

    invoke-static {v5, v1, v4}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_2e
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "MMM-dd HH:mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iget-wide v3, p0, Lfg/c;->g:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iget-wide v3, p0, Lfg/c;->h:J

    iget-wide v5, p0, Lfg/c;->g:J

    sub-long/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3

    const-wide/32 v5, 0xea60

    div-long/2addr v3, v5

    long-to-int v4, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "+"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "m"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v5, 0x0

    const/16 v6, 0x3e

    const-string v2, "; "

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Epg("

    const-string v2, ")"

    invoke-static {v1, v0, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
