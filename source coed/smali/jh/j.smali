###### Class jh.j (jh.j)
.class public final Ljh/j;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Comparable;


# instance fields
.field public a:Ljh/j;

.field public b:Lng/j;

.field public c:Lfg/c;

.field public final d:Lag/y;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lag/y<",
            "Ljh/j;",
            ">;"
        }
    .end annotation
.end field

.field public e:I

.field public f:I

.field public transient g:Ljava/lang/Integer;

.field public h:J

.field public i:Ljava/lang/String;

.field public j:Ljava/lang/String;

.field public k:Ljava/lang/Integer;

.field public transient l:Ljava/lang/String;

.field public m:Ljava/lang/String;

.field public n:Z

.field public o:Ljava/lang/Boolean;

.field public p:Ljava/util/HashMap;

.field public q:I

.field public r:I


# direct methods
.method public constructor <init>(Ljh/j;Lng/j;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljh/j;->a:Ljh/j;

    iput-object p2, p0, Ljh/j;->b:Lng/j;

    new-instance p1, Lfg/c;

    invoke-direct {p1}, Lfg/c;-><init>()V

    iput-object p1, p0, Ljh/j;->c:Lfg/c;

    new-instance p1, Lag/y;

    invoke-direct {p1}, Lag/y;-><init>()V

    iput-object p1, p0, Ljh/j;->d:Lag/y;

    const-wide p1, 0x7fffffffffffffffL

    iput-wide p1, p0, Ljh/j;->h:J

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Ljh/j;->p:Ljava/util/HashMap;

    if-eqz v0, :cond_b

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_b
    const/4 p1, 0x0

    return-object p1
.end method

.method public final b(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    if-eqz p2, :cond_8

    invoke-static {p2}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    :cond_8
    iget-object v0, p0, Ljh/j;->p:Ljava/util/HashMap;

    if-nez v0, :cond_d

    goto :goto_36

    :cond_d
    iget-object v0, p0, Ljh/j;->p:Ljava/util/HashMap;

    if-nez v0, :cond_18

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ljh/j;->p:Ljava/util/HashMap;

    :cond_18
    if-eqz p2, :cond_2c

    invoke-static {p2}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_2c

    :cond_21
    iget-object v0, p0, Ljh/j;->p:Ljava/util/HashMap;

    if-eqz v0, :cond_36

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-void

    :cond_2c
    :goto_2c
    iget-object p2, p0, Ljh/j;->p:Ljava/util/HashMap;

    if-eqz p2, :cond_36

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    :cond_36
    :goto_36
    return-void
.end method

.method public final c(Ljh/j;)Ljh/j;
    .registers 5

    new-instance v0, Ljh/j;

    iget-object v1, p0, Ljh/j;->b:Lng/j;

    invoke-direct {v0, p1, v1}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object p1, p0, Ljh/j;->c:Lfg/c;

    iput-object p1, v0, Ljh/j;->c:Lfg/c;

    iget p1, p0, Ljh/j;->e:I

    iput p1, v0, Ljh/j;->e:I

    iget p1, p0, Ljh/j;->f:I

    iput p1, v0, Ljh/j;->f:I

    iget-object p1, p0, Ljh/j;->g:Ljava/lang/Integer;

    iput-object p1, v0, Ljh/j;->g:Ljava/lang/Integer;

    iget-object p1, p0, Ljh/j;->j:Ljava/lang/String;

    iput-object p1, v0, Ljh/j;->j:Ljava/lang/String;

    iget-object p1, p0, Ljh/j;->k:Ljava/lang/Integer;

    iput-object p1, v0, Ljh/j;->k:Ljava/lang/Integer;

    iget-object p1, p0, Ljh/j;->l:Ljava/lang/String;

    iput-object p1, v0, Ljh/j;->l:Ljava/lang/String;

    iget-object p1, p0, Ljh/j;->m:Ljava/lang/String;

    iput-object p1, v0, Ljh/j;->m:Ljava/lang/String;

    iget-wide v1, p0, Ljh/j;->h:J

    iput-wide v1, v0, Ljh/j;->h:J

    iget-object p1, p0, Ljh/j;->p:Ljava/util/HashMap;

    iput-object p1, v0, Ljh/j;->p:Ljava/util/HashMap;

    return-object v0
.end method

.method public final compareTo(Ljava/lang/Object;)I
    .registers 2

    invoke-static {p0, p1}, Lvh/c0;->b(Ljh/j;Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public final d()Ljava/lang/String;
    .registers 9

    invoke-virtual {p0}, Ljh/j;->l()Ljava/util/LinkedList;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljh/j;

    iget-object v2, v2, Ljh/j;->c:Lfg/c;

    iget-object v2, v2, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_25
    iget-object v0, p0, Ljh/j;->c:Lfg/c;

    iget-object v0, v0, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v1, v0}, Ldc/s;->m0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v2

    const/4 v6, 0x0

    const/16 v7, 0x3e

    const-string v3, "/"

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final e()Lfg/c;
    .registers 2

    iget-object v0, p0, Ljh/j;->c:Lfg/c;

    return-object v0
.end method

.method public final f()I
    .registers 4

    iget-object v0, p0, Ljh/j;->b:Lng/j;

    sget-object v1, Lng/j;->h:Lng/j;

    if-ne v0, v1, :cond_9

    const/16 v0, 0x151

    return v0

    :cond_9
    sget-object v1, Lng/j;->d:Lng/j;

    const/16 v2, 0x86e

    if-ne v0, v1, :cond_10

    return v2

    :cond_10
    sget-object v1, Lng/j;->e:Lng/j;

    if-ne v0, v1, :cond_15

    return v2

    :cond_15
    sget-object v1, Lng/j;->i:Lng/j;

    if-ne v0, v1, :cond_1c

    const/16 v0, 0x4b

    return v0

    :cond_1c
    sget-object v1, Lng/j;->j:Lng/j;

    if-ne v0, v1, :cond_23

    const/16 v0, 0x4cd

    return v0

    :cond_23
    sget-object v1, Lng/j;->o:Lng/j;

    if-ne v0, v1, :cond_2a

    const/16 v0, 0x70d

    return v0

    :cond_2a
    sget-object v1, Lng/j;->k:Lng/j;

    if-ne v0, v1, :cond_31

    const/16 v0, 0x6bb

    return v0

    :cond_31
    sget-object v1, Lng/j;->l:Lng/j;

    if-ne v0, v1, :cond_38

    const/16 v0, 0x1c7

    return v0

    :cond_38
    sget-object v1, Lng/j;->m:Lng/j;

    if-ne v0, v1, :cond_3f

    const/16 v0, 0x23b

    return v0

    :cond_3f
    sget-object v1, Lng/j;->n:Lng/j;

    if-ne v0, v1, :cond_46

    const/16 v0, 0x49e

    return v0

    :cond_46
    iget-object v0, p0, Ljh/j;->g:Ljava/lang/Integer;

    if-eqz v0, :cond_4f

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :cond_4f
    iget-object v0, p0, Ljh/j;->d:Lag/y;

    invoke-virtual {v0}, Lag/y;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5a

    const/16 v0, 0x22f

    return v0

    :cond_5a
    const/16 v0, 0x331

    return v0
.end method

.method public final g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljh/j;->j:Ljava/lang/String;

    return-object v0
.end method

.method public final h()Z
    .registers 4

    iget-object v0, p0, Ljh/j;->d:Lag/y;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_a

    return v1

    :cond_a
    iget-object v0, p0, Ljh/j;->b:Lng/j;

    sget-object v2, Lng/j;->d:Lng/j;

    if-ne v0, v2, :cond_11

    return v1

    :cond_11
    iget-boolean v0, v0, Lng/j;->a:Z

    if-eqz v0, :cond_16

    return v1

    :cond_16
    const/4 v0, 0x0

    return v0
.end method

.method public final i(Ljava/util/Set;)V
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    iget-object v1, v0, Ljh/j;->c:Lfg/c;

    iget-object v1, v1, Lfg/c;->a:Ljava/lang/String;

    const/16 v2, 0x2e

    const/16 v3, 0x20

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x5f

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0x2d

    invoke-virtual {v1, v4, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v4, 0x32

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    new-instance v4, Ljava/util/ArrayList;

    const/4 v6, 0x5

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v1, v4}, Landroidx/lifecycle/s;->q(Ljava/lang/String;Ljava/util/ArrayList;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x0

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8, v1}, Landroidx/lifecycle/s;->s(Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_44
    const/4 v12, 0x4

    const/4 v13, 0x1

    if-ge v9, v8, :cond_264

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v15

    if-nez v15, :cond_58

    move-object v15, v14

    :goto_55
    move-object/from16 v3, p1

    goto :goto_61

    :cond_58
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v15

    goto :goto_55

    :goto_61
    invoke-interface {v3, v15}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_db

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v15

    const/4 v11, 0x6

    if-gt v12, v15, :cond_9c

    if-ge v15, v11, :cond_9c

    sget-object v15, Ljh/k;->a:[C

    invoke-static {v14}, Lxc/o;->p0(Ljava/lang/CharSequence;)C

    move-result v6

    invoke-static {v15, v6}, Ldc/k;->t([CC)Z

    move-result v6

    if-eqz v6, :cond_9c

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v13

    invoke-static {v6, v14}, Lxc/o;->r0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v15, 0x0

    :goto_86
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v12

    if-ge v15, v12, :cond_db

    invoke-virtual {v6, v15}, Ljava/lang/String;->charAt(I)C

    move-result v12

    const/16 v11, 0x30

    if-gt v11, v12, :cond_9c

    const/16 v11, 0x3a

    if-ge v12, v11, :cond_9c

    add-int/lit8 v15, v15, 0x1

    const/4 v11, 0x6

    goto :goto_86

    :cond_9c
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v11, 0x2

    const/16 v12, 0x73

    const/4 v15, 0x3

    if-ne v6, v15, :cond_df

    invoke-virtual {v14, v7}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v6

    if-ne v6, v12, :cond_df

    invoke-virtual {v14, v13}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Landroidx/lifecycle/s;->m(C)Z

    move-result v6

    if-eqz v6, :cond_df

    invoke-virtual {v14, v11}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Landroidx/lifecycle/s;->m(C)Z

    move-result v6

    if-eqz v6, :cond_df

    iget-object v6, v0, Ljh/j;->c:Lfg/c;

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v11

    invoke-virtual {v14, v13, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    iget-object v12, v0, Ljh/j;->c:Lfg/c;

    iget-object v12, v12, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v7, v11}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v11

    iput v11, v6, Lfg/c;->j:I

    if-lez v9, :cond_db

    :goto_da
    const/4 v10, 0x1

    :cond_db
    :goto_db
    const/16 v6, 0x20

    goto/16 :goto_25d

    :cond_df
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v12, 0x65

    if-ne v6, v15, :cond_11c

    invoke-virtual {v14, v7}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v6

    if-ne v6, v12, :cond_11c

    invoke-virtual {v14, v13}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Landroidx/lifecycle/s;->m(C)Z

    move-result v6

    if-eqz v6, :cond_11c

    invoke-virtual {v14, v11}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Landroidx/lifecycle/s;->m(C)Z

    move-result v6

    if-eqz v6, :cond_11c

    iget-object v6, v0, Ljh/j;->c:Lfg/c;

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v11

    invoke-virtual {v14, v13, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    iget-object v12, v0, Ljh/j;->c:Lfg/c;

    iget-object v12, v12, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v7, v11}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v11

    iput v11, v6, Lfg/c;->k:I

    if-lez v9, :cond_db

    goto :goto_da

    :cond_11c
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v11, 0x6

    if-ne v6, v11, :cond_173

    invoke-virtual {v14, v7}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v6

    const/16 v11, 0x73

    if-ne v6, v11, :cond_173

    invoke-virtual {v14, v15}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v6

    if-ne v6, v12, :cond_173

    invoke-virtual {v14, v13}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Landroidx/lifecycle/s;->m(C)Z

    move-result v6

    if-eqz v6, :cond_173

    const/4 v6, 0x4

    invoke-virtual {v14, v6}, Ljava/lang/String;->charAt(I)C

    move-result v11

    invoke-static {v11}, Landroidx/lifecycle/s;->m(C)Z

    move-result v11

    if-eqz v11, :cond_173

    iget-object v11, v0, Ljh/j;->c:Lfg/c;

    invoke-virtual {v14, v13, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    iget-object v15, v0, Ljh/j;->c:Lfg/c;

    iget-object v15, v15, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v7, v12}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v12

    iput v12, v11, Lfg/c;->j:I

    iget-object v11, v0, Ljh/j;->c:Lfg/c;

    const/4 v12, 0x6

    invoke-virtual {v14, v6, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    iget-object v12, v0, Ljh/j;->c:Lfg/c;

    iget-object v12, v12, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v7, v6}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v6

    iput v6, v11, Lfg/c;->k:I

    if-lez v9, :cond_db

    goto/16 :goto_da

    :cond_173
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v11, 0x9

    if-ne v6, v11, :cond_206

    invoke-virtual {v14, v7}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v11, 0x73

    if-ne v6, v11, :cond_206

    invoke-virtual {v14, v15}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v12, :cond_206

    const/4 v11, 0x6

    invoke-virtual {v14, v11}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v12, :cond_206

    invoke-virtual {v14, v13}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Landroidx/lifecycle/s;->m(C)Z

    move-result v6

    if-eqz v6, :cond_206

    const/4 v6, 0x2

    invoke-virtual {v14, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Landroidx/lifecycle/s;->m(C)Z

    move-result v6

    if-eqz v6, :cond_206

    const/4 v6, 0x4

    invoke-virtual {v14, v6}, Ljava/lang/String;->charAt(I)C

    move-result v11

    invoke-static {v11}, Landroidx/lifecycle/s;->m(C)Z

    move-result v6

    if-eqz v6, :cond_206

    const/4 v6, 0x5

    invoke-virtual {v14, v6}, Ljava/lang/String;->charAt(I)C

    move-result v11

    invoke-static {v11}, Landroidx/lifecycle/s;->m(C)Z

    move-result v11

    if-eqz v11, :cond_206

    const/4 v11, 0x7

    invoke-virtual {v14, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    invoke-static {v11}, Landroidx/lifecycle/s;->m(C)Z

    move-result v11

    if-eqz v11, :cond_206

    const/16 v11, 0x8

    invoke-virtual {v14, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    invoke-static {v11}, Landroidx/lifecycle/s;->m(C)Z

    move-result v11

    if-eqz v11, :cond_206

    iget-object v11, v0, Ljh/j;->c:Lfg/c;

    invoke-virtual {v14, v13, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    iget-object v6, v0, Ljh/j;->c:Lfg/c;

    iget-object v6, v6, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v7, v12}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v6

    iput v6, v11, Lfg/c;->j:I

    iget-object v6, v0, Ljh/j;->c:Lfg/c;

    const/4 v11, 0x6

    const/4 v12, 0x4

    invoke-virtual {v14, v12, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    iget-object v12, v0, Ljh/j;->c:Lfg/c;

    iget-object v12, v12, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v7, v11}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v11

    iput v11, v6, Lfg/c;->k:I

    iget-object v6, v0, Ljh/j;->c:Lfg/c;

    iget-object v11, v6, Lfg/c;->l:Ljava/lang/String;

    invoke-virtual {v14, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v6, Lfg/c;->l:Ljava/lang/String;

    if-lez v9, :cond_db

    goto/16 :goto_da

    :cond_206
    if-lez v9, :cond_235

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_235

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v12, 0x4

    if-ne v6, v12, :cond_235

    invoke-static {v14}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_235

    invoke-static {v7, v14}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v6

    sget-boolean v11, Lvh/j1;->a:Z

    const/16 v11, 0x79e

    if-lt v6, v11, :cond_235

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v11

    invoke-virtual {v11, v13}, Ljava/util/Calendar;->get(I)I

    move-result v11

    if-gt v6, v11, :cond_235

    iget-object v11, v0, Ljh/j;->c:Lfg/c;

    iput v6, v11, Lfg/c;->f:I

    goto/16 :goto_db

    :cond_235
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_24f

    if-eqz v10, :cond_24f

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_249

    const/16 v6, 0x20

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_24b

    :cond_249
    const/16 v6, 0x20

    :goto_24b
    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_25d

    :cond_24f
    const/16 v6, 0x20

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v11

    if-lez v11, :cond_25a

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_25a
    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_25d
    add-int/lit8 v9, v9, 0x1

    const/16 v3, 0x20

    const/4 v6, 0x5

    goto/16 :goto_44

    :cond_264
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x1

    :goto_269
    if-ge v3, v1, :cond_29c

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v12, 0x4

    if-ne v8, v12, :cond_297

    invoke-static {v6}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_297

    invoke-static {v7, v6}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v6

    sget-boolean v8, Lvh/j1;->a:Z

    const/16 v11, 0x79e

    if-lt v6, v11, :cond_299

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v8

    invoke-virtual {v8, v13}, Ljava/util/Calendar;->get(I)I

    move-result v8

    if-gt v6, v8, :cond_299

    iget-object v8, v0, Ljh/j;->c:Lfg/c;

    iput v6, v8, Lfg/c;->f:I

    goto :goto_299

    :cond_297
    const/16 v11, 0x79e

    :cond_299
    :goto_299
    add-int/lit8 v3, v3, 0x1

    goto :goto_269

    :cond_29c
    iget-object v1, v0, Ljh/j;->c:Lfg/c;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_2b2

    iget-object v1, v0, Ljh/j;->c:Lfg/c;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lfg/c;->l:Ljava/lang/String;

    :cond_2b2
    return-void
.end method

.method public final j(Ljh/j;)V
    .registers 2

    iput-object p1, p0, Ljh/j;->a:Ljh/j;

    return-void
.end method

.method public final k(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Ljh/j;->c:Lfg/c;

    iput-object p1, v0, Lfg/c;->a:Ljava/lang/String;

    iget-object v0, p0, Ljh/j;->b:Lng/j;

    sget-object v1, Lng/j;->f:Lng/j;

    if-eq v0, v1, :cond_e

    sget-object v1, Lng/j;->d:Lng/j;

    if-ne v0, v1, :cond_2b

    :cond_e
    iget-object v0, p0, Ljh/j;->o:Ljava/lang/Boolean;

    if-nez v0, :cond_2b

    sget-object v0, Lng/d;->f:Lng/d$a;

    invoke-static {v0, p1}, Lng/d$a;->b(Lng/d$a;Ljava/lang/String;)Lng/d;

    move-result-object p1

    if-eqz p1, :cond_1d

    iget-object p1, p1, Lng/d;->a:Log/i;

    goto :goto_1e

    :cond_1d
    const/4 p1, 0x0

    :goto_1e
    sget-object v0, Log/i;->i:Log/i;

    if-ne p1, v0, :cond_24

    const/4 p1, 0x1

    goto :goto_25

    :cond_24
    const/4 p1, 0x0

    :goto_25
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Ljh/j;->o:Ljava/lang/Boolean;

    :cond_2b
    return-void
.end method

.method public final l()Ljava/util/LinkedList;
    .registers 5

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iget-object v1, p0, Ljh/j;->a:Ljh/j;

    new-instance v2, Ldc/a;

    const/4 v3, 0x1

    invoke-direct {v2, v0, v3}, Ldc/a;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, v2}, Loh/u3;->c(Ljh/j;Lpc/l;)Z

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 8

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iget-object v1, p0, Ljh/j;->a:Ljh/j;

    new-instance v2, Lah/s4;

    const/4 v3, 0x2

    invoke-direct {v2, v0, v3}, Lah/s4;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, v2}, Loh/u3;->c(Ljh/j;Lpc/l;)Z

    iget-object v6, p0, Ljh/j;->b:Lng/j;

    const/4 v4, 0x0

    const/16 v5, 0x3e

    const-string v1, "/"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ljh/j;->c:Lfg/c;

    iget-object v1, v1, Lfg/c;->a:Ljava/lang/String;

    iget-object v2, p0, Ljh/j;->j:Ljava/lang/String;

    if-eqz v2, :cond_26

    goto :goto_30

    :cond_26
    iget-object v2, p0, Ljh/j;->d:Lag/y;

    iget v2, v2, Lag/y;->b:I

    const-string v3, " children"

    invoke-static {v2, v3}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_30
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Vod"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " - "

    invoke-static {v3, v1, v0, v2}, Landroidx/appcompat/app/q;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
