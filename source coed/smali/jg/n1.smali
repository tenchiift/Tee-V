###### Class jg.n1 (jg.n1)
.class public final synthetic Ljg/n1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/io/Serializable;

.field public final synthetic e:Ljava/io/Serializable;

.field public final synthetic f:Ljava/io/Serializable;

.field public final synthetic g:Ljava/io/Serializable;


# direct methods
.method public synthetic constructor <init>(Ljava/util/ArrayList;Lxg/g;Lxg/a;Lkotlin/jvm/internal/z;Lkotlin/jvm/internal/z;Lkotlin/jvm/internal/w;Lkotlin/jvm/internal/w;)V
    .registers 8

    const/4 p2, 0x1

    iput p2, p0, Ljg/n1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/n1;->b:Ljava/lang/Object;

    iput-object p3, p0, Ljg/n1;->c:Ljava/lang/Object;

    iput-object p4, p0, Ljg/n1;->d:Ljava/io/Serializable;

    iput-object p5, p0, Ljg/n1;->e:Ljava/io/Serializable;

    iput-object p6, p0, Ljg/n1;->f:Ljava/io/Serializable;

    iput-object p7, p0, Ljg/n1;->g:Ljava/io/Serializable;

    return-void
.end method

.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/f$a;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 8

    const/4 v0, 0x0

    iput v0, p0, Ljg/n1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/n1;->b:Ljava/lang/Object;

    iput-object p2, p0, Ljg/n1;->c:Ljava/lang/Object;

    iput-object p3, p0, Ljg/n1;->e:Ljava/io/Serializable;

    iput-object p4, p0, Ljg/n1;->f:Ljava/io/Serializable;

    iput-object p5, p0, Ljg/n1;->d:Ljava/io/Serializable;

    iput-object p6, p0, Ljg/n1;->g:Ljava/io/Serializable;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    iget v0, p0, Ljg/n1;->a:I

    iget-object v1, p0, Ljg/n1;->g:Ljava/io/Serializable;

    iget-object v2, p0, Ljg/n1;->f:Ljava/io/Serializable;

    iget-object v3, p0, Ljg/n1;->e:Ljava/io/Serializable;

    iget-object v4, p0, Ljg/n1;->d:Ljava/io/Serializable;

    iget-object v5, p0, Ljg/n1;->c:Ljava/lang/Object;

    iget-object v6, p0, Ljg/n1;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_14c

    check-cast v6, Ljava/util/ArrayList;

    check-cast v5, Lxg/a;

    check-cast v4, Lkotlin/jvm/internal/z;

    check-cast v3, Lkotlin/jvm/internal/z;

    check-cast v2, Lkotlin/jvm/internal/w;

    check-cast v1, Lkotlin/jvm/internal/w;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v7, 0x1

    if-eqz v0, :cond_4c

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3f

    invoke-static {v6}, Lxg/g;->d(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object p1

    iget-wide v0, v4, Lkotlin/jvm/internal/z;->a:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-wide v8, v3, Lkotlin/jvm/internal/z;->a:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v5, v0, v1, p1}, Lxg/a;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3f
    iput-boolean v7, v2, Lkotlin/jvm/internal/w;->a:Z

    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    const-wide/16 v0, 0x0

    iput-wide v0, v4, Lkotlin/jvm/internal/z;->a:J

    iput-wide v0, v3, Lkotlin/jvm/internal/z;->a:J

    goto/16 :goto_f4

    :cond_4c
    iget-boolean v0, v2, Lkotlin/jvm/internal/w;->a:Z

    const/4 v5, 0x0

    if-eqz v0, :cond_57

    iput-boolean v5, v2, Lkotlin/jvm/internal/w;->a:Z

    iput-boolean v7, v1, Lkotlin/jvm/internal/w;->a:Z

    goto/16 :goto_f4

    :cond_57
    iget-boolean v0, v1, Lkotlin/jvm/internal/w;->a:Z

    if-eqz v0, :cond_a8

    iput-boolean v5, v1, Lkotlin/jvm/internal/w;->a:Z

    const-string v0, "-->"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    invoke-static {p1, v0, v5, v1}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_77
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_77

    :cond_8f
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p1}, Lxg/g;->c(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, v4, Lkotlin/jvm/internal/z;->a:J

    invoke-static {v0}, Lxg/g;->c(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, v3, Lkotlin/jvm/internal/z;->a:J

    goto :goto_f4

    :cond_a8
    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "{\\a"

    invoke-static {p1, v0, v5}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_d7

    invoke-static {p1, v0}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-static {v0, v1}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0xa

    invoke-static {v2, v0}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_d8

    invoke-static {v1, p1, p1}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_d8

    :cond_d7
    const/4 v0, 0x0

    :cond_d8
    :goto_d8
    const/16 v1, 0x3c

    invoke-static {p1, v1}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v1

    if-nez v1, :cond_e8

    const/16 v1, 0x26

    invoke-static {p1, v1}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v1

    if-eqz v1, :cond_ec

    :cond_e8
    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    :cond_ec
    new-instance v1, Lcc/j;

    invoke-direct {v1, p1, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_f4
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_f7
    check-cast v6, Lstudio/scillarium/ottnavigator/f$a;

    check-cast v5, Ljava/lang/String;

    check-cast v3, Ljava/lang/Integer;

    check-cast v2, Ljava/lang/Integer;

    check-cast v4, Ljava/lang/String;

    check-cast v1, Ljava/lang/Integer;

    check-cast p1, Ljh/j;

    iget-object v0, v6, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    if-nez v0, :cond_148

    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget-object v0, v0, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v5, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_148

    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget v0, v0, Lfg/c;->j:I

    if-nez v3, :cond_11a

    goto :goto_148

    :cond_11a
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v0, :cond_148

    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget v0, v0, Lfg/c;->k:I

    if-nez v2, :cond_127

    goto :goto_148

    :cond_127
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, v0, :cond_148

    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget-object v0, v0, Lfg/c;->l:Ljava/lang/String;

    invoke-static {v4, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_148

    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget v0, v0, Lfg/c;->m:I

    if-nez v1, :cond_13e

    goto :goto_148

    :cond_13e
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v0, :cond_148

    sget-object v0, Lag/g0;->c:Lcc/n;

    iput-object p1, v6, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    :cond_148
    :goto_148
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_14c
    .packed-switch 0x0
        :pswitch_f7
    .end packed-switch
.end method
