###### Class q4.b (q4.b)
.class public final Lq4/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq4/b;->a:Landroid/content/Context;

    iput p2, p0, Lq4/b;->b:I

    return-void
.end method

.method public static b(Lq4/s;Ljava/lang/String;)Z
    .registers 5

    iget-object p0, p0, Lq4/s;->b:Le4/o;

    iget-object p0, p0, Le4/o;->i:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    goto :goto_23

    :cond_c
    const-string v0, "(\\s*,\\s*)|(\\s*$)"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    :goto_13
    array-length v2, p0

    if-ge v0, v2, :cond_23

    aget-object v2, p0, v0

    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_20

    const/4 p0, 0x1

    return p0

    :cond_20
    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    :cond_23
    :goto_23
    return v1
.end method


# virtual methods
.method public final a(Lq4/f;Lq4/q;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    iget v1, p0, Lq4/b;->b:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_eb

    const/4 v3, 0x2

    if-ne v1, v3, :cond_b

    goto/16 :goto_eb

    :cond_b
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object p1, p1, Lq4/f;->c:Ljava/util/List;

    iget-object v3, p0, Lq4/b;->a:Landroid/content/Context;

    invoke-static {v3, p1, v0}, Le4/u;->a(Landroid/content/Context;Ljava/util/List;Z)[I

    move-result-object v3

    const/4 v4, 0x0

    :goto_19
    array-length v5, v3

    if-ge v4, v5, :cond_28

    aget v5, v3, v4

    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_19

    :cond_28
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x0

    :goto_33
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_60

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lq4/s;

    iget-object v7, v6, Lq4/s;->b:Le4/o;

    iget v7, v7, Le4/o;->e:I

    if-gtz v7, :cond_5a

    const-string v7, "avc"

    invoke-static {v6, v7}, Lq4/b;->b(Lq4/s;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4e

    goto :goto_5a

    :cond_4e
    const-string v7, "mp4a"

    invoke-static {v6, v7}, Lq4/b;->b(Lq4/s;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_5d

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5d

    :cond_5a
    :goto_5a
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5d
    :goto_5d
    add-int/lit8 v5, v5, 0x1

    goto :goto_33

    :cond_60
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_68

    move-object v1, v3

    goto :goto_75

    :cond_68
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v3, v5, :cond_75

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    :cond_75
    :goto_75
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-le v3, v2, :cond_cf

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v3, v2, [Lq4/s;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-object v4, p2

    check-cast v4, Lq4/d;

    new-instance v5, Lq4/c;

    invoke-direct {v5}, Lq4/c;-><init>()V

    invoke-static {v3, v5}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    const v5, 0x7fffffff

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_94
    if-ge v6, v2, :cond_a3

    aget-object v8, v3, v6

    invoke-interface {p1, v8}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v8

    if-ge v8, v5, :cond_a0

    move v7, v6

    move v5, v8

    :cond_a0
    add-int/lit8 v6, v6, 0x1

    goto :goto_94

    :cond_a3
    const/4 p1, -0x1

    const/4 v5, -0x1

    const/4 v6, 0x0

    :goto_a6
    if-ge v6, v2, :cond_bb

    aget-object v8, v3, v6

    iget-object v8, v8, Lq4/s;->b:Le4/o;

    iget v9, v8, Le4/o;->d:I

    invoke-static {v9, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget v8, v8, Le4/o;->e:I

    invoke-static {v8, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    add-int/lit8 v6, v6, 0x1

    goto :goto_a6

    :cond_bb
    if-lez p1, :cond_be

    goto :goto_c0

    :cond_be
    const/16 p1, 0x780

    :goto_c0
    if-lez v5, :cond_c3

    goto :goto_c5

    :cond_c3
    const/16 v5, 0x438

    :goto_c5
    iget-object v2, v4, Lq4/d;->i:Ljava/util/ArrayList;

    new-instance v4, Lq4/d$b;

    invoke-direct {v4, v3, v7, p1, v5}, Lq4/d$b;-><init>([Lq4/s;III)V

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_cf
    :goto_cf
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge v0, p1, :cond_116

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lq4/s;

    move-object v2, p2

    check-cast v2, Lq4/d;

    iget-object v2, v2, Lq4/d;->i:Ljava/util/ArrayList;

    new-instance v3, Lq4/d$b;

    invoke-direct {v3, p1}, Lq4/d$b;-><init>(Lq4/s;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_cf

    :cond_eb
    :goto_eb
    if-ne v1, v2, :cond_f0

    iget-object p1, p1, Lq4/f;->d:Ljava/util/List;

    goto :goto_f2

    :cond_f0
    iget-object p1, p1, Lq4/f;->e:Ljava/util/List;

    :goto_f2
    if-eqz p1, :cond_116

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_116

    :goto_fa
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_116

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lq4/s;

    move-object v2, p2

    check-cast v2, Lq4/d;

    iget-object v2, v2, Lq4/d;->i:Ljava/util/ArrayList;

    new-instance v3, Lq4/d$b;

    invoke-direct {v3, v1}, Lq4/d$b;-><init>(Lq4/s;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_fa

    :cond_116
    return-void
.end method
