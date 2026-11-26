###### Class ch.i (ch.i)
.class public final synthetic Lch/i;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lch/i;->a:I

    iput-object p1, p0, Lch/i;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    iget v0, p0, Lch/i;->a:I

    packed-switch v0, :pswitch_data_14c

    iget-object v0, p0, Lch/i;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    move-object v3, p1

    check-cast v3, Ljava/lang/CharSequence;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result p2

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v7, 0x0

    if-ne p2, v2, :cond_7e

    check-cast v0, Ljava/lang/Iterable;

    instance-of p2, v0, Ljava/util/List;

    if-eqz p2, :cond_42

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    if-eqz p2, :cond_3a

    if-ne p2, v2, :cond_32

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    goto :goto_57

    :cond_32
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "List has more than one element."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3a
    new-instance p1, Ljava/util/NoSuchElementException;

    const-string p2, "List is empty."

    invoke-direct {p1, p2}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_42
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_76

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_6e

    move-object p2, v0

    :goto_57
    check-cast p2, Ljava/lang/String;

    const/4 v0, 0x4

    invoke-static {v3, p2, p1, v1, v0}, Lxc/n;->H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result p1

    if-gez p1, :cond_63

    :cond_60
    move-object v0, v7

    goto/16 :goto_10c

    :cond_63
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-instance v0, Lcc/j;

    invoke-direct {v0, p1, p2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_10c

    :cond_6e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Collection has more than one element."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_76
    new-instance p1, Ljava/util/NoSuchElementException;

    const-string p2, "Collection is empty."

    invoke-direct {p1, p2}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7e
    new-instance p2, Luc/f;

    if-gez p1, :cond_83

    const/4 p1, 0x0

    :cond_83
    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v4

    invoke-direct {p2, p1, v4, v2}, Luc/d;-><init>(III)V

    instance-of v2, v3, Ljava/lang/String;

    iget v8, p2, Luc/d;->c:I

    iget p2, p2, Luc/d;->b:I

    if-eqz v2, :cond_cf

    if-lez v8, :cond_96

    if-le p1, p2, :cond_9a

    :cond_96
    if-gez v8, :cond_60

    if-gt p2, p1, :cond_60

    :cond_9a
    :goto_9a
    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_a1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_bc

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    move-object v6, v3

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v9

    invoke-virtual {v5, v1, v6, p1, v9}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v5

    if-eqz v5, :cond_a1

    goto :goto_bd

    :cond_bc
    move-object v4, v7

    :goto_bd
    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_cb

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-instance v0, Lcc/j;

    invoke-direct {v0, p1, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_10c

    :cond_cb
    if-eq p1, p2, :cond_60

    add-int/2addr p1, v8

    goto :goto_9a

    :cond_cf
    if-lez v8, :cond_d3

    if-le p1, p2, :cond_d7

    :cond_d3
    if-gez v8, :cond_60

    if-gt p2, p1, :cond_60

    :cond_d7
    move v4, p1

    :goto_d8
    move-object p1, v0

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_df
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_f9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v1, v9

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lxc/n;->Q(Ljava/lang/CharSequence;ILjava/lang/CharSequence;IIZ)Z

    move-result v1

    if-eqz v1, :cond_df

    goto :goto_fa

    :cond_f9
    move-object v9, v7

    :goto_fa
    check-cast v9, Ljava/lang/String;

    if-eqz v9, :cond_108

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-instance v0, Lcc/j;

    invoke-direct {v0, p1, v9}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_10c

    :cond_108
    if-eq v4, p2, :cond_60

    add-int/2addr v4, v8

    goto :goto_d8

    :goto_10c
    if-eqz v0, :cond_121

    iget-object p1, v0, Lcc/j;->a:Ljava/lang/Object;

    iget-object p2, v0, Lcc/j;->b:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v7, Lcc/j;

    invoke-direct {v7, p1, p2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_121
    return-object v7

    :pswitch_122
    iget-object v0, p0, Lch/i;->b:Ljava/lang/Object;

    check-cast v0, Lcom/unity3d/ads/core/domain/HttpClientProvider;

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-static {v0, p1, p2}, Lcom/unity3d/services/core/configuration/InitializeThread$InitializeStateLoadWeb;->a(Lcom/unity3d/ads/core/domain/HttpClientProvider;Lzc/c0;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :pswitch_12f
    iget-object v0, p0, Lch/i;->b:Ljava/lang/Object;

    check-cast v0, Ljg/w;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p2, Ljava/lang/String;

    const-wide p1, 0x849100000000L

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {p1, p2, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Ljg/w;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_14c
    .packed-switch 0x0
        :pswitch_12f
        :pswitch_122
    .end packed-switch
.end method
