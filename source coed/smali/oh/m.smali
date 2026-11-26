###### Class oh.m (oh.m)
.class public final synthetic Loh/m;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/io/Serializable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/io/Serializable;I)V
    .registers 5

    iput p4, p0, Loh/m;->a:I

    iput-object p1, p0, Loh/m;->b:Ljava/lang/Object;

    iput-object p2, p0, Loh/m;->c:Ljava/lang/Object;

    iput-object p3, p0, Loh/m;->d:Ljava/io/Serializable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    iget v0, p0, Loh/m;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget-object v3, p0, Loh/m;->d:Ljava/io/Serializable;

    iget-object v4, p0, Loh/m;->c:Ljava/lang/Object;

    iget-object v5, p0, Loh/m;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_16a

    check-cast v5, Lvg/v;

    check-cast v4, Ljava/util/HashMap;

    check-cast v3, Ljava/util/ArrayList;

    check-cast p1, Ljava/util/Map;

    check-cast p2, Ljava/lang/String;

    sget-object v0, Lfh/g$b;->e:Lfh/g$b;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_25

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto/16 :goto_e5

    :cond_25
    iget-boolean v6, v5, Lvg/v;->b:Z

    if-nez v6, :cond_4b

    sget-object v6, Lfh/g$b;->o:Lfh/g$b;

    invoke-interface {p1, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_49

    sget-object v6, Lfh/g$b;->t:Lfh/g$b;

    invoke-interface {p1, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_49

    sget-object v6, Lfh/g$b;->s:Lfh/g$b;

    invoke-interface {p1, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_49

    sget-object v6, Lfh/g$b;->n:Lfh/g$b;

    invoke-interface {p1, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4b

    :cond_49
    iput-boolean v2, v5, Lvg/v;->b:Z

    :cond_4b
    sget-object v6, Lfh/g$b;->m:Lfh/g$b;

    invoke-interface {p1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_6b

    iget-object v5, v5, Lvg/v;->e:Ljava/lang/String;

    if-eqz v5, :cond_6b

    invoke-interface {p1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_6c

    :cond_6b
    move-object v5, v1

    :goto_6c
    sget-object v6, Lfh/g$b;->l:Lfh/g$b;

    invoke-interface {p1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {p1, v4}, Log/m;->D(Ljava/util/Map;Ljava/util/Map;)Lng/c;

    move-result-object v4

    new-instance v7, Lng/e;

    invoke-direct {v7}, Lng/e;-><init>()V

    sget-object v8, Lfh/g$b;->j:Lfh/g$b;

    invoke-interface {p1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v7, v1, v0}, Lng/e;->w(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v8, v7, Lng/e;->b:Ljava/lang/String;

    iput-object v0, v7, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v7, v6}, Lng/e;->x(Ljava/lang/String;)V

    iput-object v4, v7, Lng/e;->f:Lng/c;

    iput-object p2, v7, Lng/e;->g:Ljava/lang/String;

    sget-object p2, Lfh/g$b;->k:Lfh/g$b;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    if-nez p2, :cond_9e

    goto :goto_9f

    :cond_9e
    move-object v8, p2

    :goto_9f
    iput-object v8, v7, Lng/e;->h:Ljava/lang/String;

    const/4 p2, 0x0

    if-eqz v5, :cond_c6

    invoke-static {v5}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_ab

    goto :goto_c6

    :cond_ab
    const-string v0, "://"

    invoke-static {v5, v0, p2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-nez v0, :cond_b4

    goto :goto_c6

    :cond_b4
    const-string v0, "http"

    invoke-static {v5, v0, p2}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_bd

    goto :goto_c6

    :cond_bd
    invoke-static {v5}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_c4

    goto :goto_c6

    :cond_c4
    iput-object v0, v7, Lng/e;->e:Ljava/lang/String;

    :cond_c6
    :goto_c6
    sget-object v0, Lfh/g$b;->n:Lfh/g$b;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "1"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_de

    sget-object v0, Lfh/g$b;->o:Lfh/g$b;

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_dd

    goto :goto_de

    :cond_dd
    const/4 v2, 0x0

    :cond_de
    :goto_de
    iput-boolean v2, v7, Lng/e;->k:Z

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_e5
    return-object p1

    :pswitch_e6
    check-cast v5, Landroid/app/Activity;

    check-cast v4, Llh/f;

    check-cast v3, Lcc/n;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-nez v0, :cond_fe

    if-nez v6, :cond_fe

    move-object p1, v1

    goto :goto_121

    :cond_fe
    const-wide/16 v6, 0x3e8

    if-gez v0, :cond_112

    invoke-static {p1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v8

    invoke-static {p2}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide p1

    sub-long/2addr v8, p1

    div-long/2addr v8, v6

    long-to-int p1, v8

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_121

    :cond_112
    invoke-static {p1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v8

    invoke-static {p2}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide p1

    add-long/2addr p1, v8

    div-long/2addr p1, v6

    long-to-int p2, p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :goto_121
    invoke-static {p1}, Lhh/f0;->c(Ljava/lang/Integer;)Lag/a0;

    move-result-object p2

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    if-nez p2, :cond_132

    const-wide v6, 0x73f900000000L    # 6.2999933037968E-310

    invoke-static {v6, v7, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_139

    :cond_132
    sget-object v6, Lvh/n;->a:Lag/x;

    iget-wide v6, p2, Lag/a0;->a:J

    invoke-static {v6, v7}, Lvh/n;->a(J)Ljava/lang/String;

    :goto_139
    new-instance p2, Llh/t;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f130127

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    const-wide v6, 0x73ff00000000L

    invoke-static {v6, v7, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lkg/a2;

    const/16 v6, 0x1d

    invoke-direct {v0, v6}, Lkg/a2;-><init>(I)V

    invoke-direct {p2, v5, v3, v4, v0}, Llh/t;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lpc/l;)V

    new-instance v0, Llh/l;

    invoke-direct {v0, p1, v2}, Llh/l;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p2, v1, v0}, Llh/t;->b(Ljava/util/Collection;Lpc/p;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_16a
    .packed-switch 0x0
        :pswitch_e6
    .end packed-switch
.end method
