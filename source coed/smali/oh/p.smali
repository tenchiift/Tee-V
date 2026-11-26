###### Class oh.p (oh.p)
.class public final synthetic Loh/p;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/io/Serializable;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/io/Serializable;Ljava/lang/Object;I)V
    .registers 6

    iput p5, p0, Loh/p;->a:I

    iput-object p1, p0, Loh/p;->b:Ljava/lang/Object;

    iput-object p2, p0, Loh/p;->c:Ljava/lang/Object;

    iput-object p3, p0, Loh/p;->d:Ljava/io/Serializable;

    iput-object p4, p0, Loh/p;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    iget v0, p0, Loh/p;->a:I

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    iget-object v2, p0, Loh/p;->e:Ljava/lang/Object;

    iget-object v3, p0, Loh/p;->d:Ljava/io/Serializable;

    iget-object v4, p0, Loh/p;->c:Ljava/lang/Object;

    iget-object v5, p0, Loh/p;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_c2

    check-cast v5, Ljava/util/LinkedHashMap;

    move-object v7, v4

    check-cast v7, Landroid/util/JsonReader;

    check-cast v3, Lkotlin/jvm/internal/w;

    check-cast v2, Lhh/n;

    move-object v9, p1

    check-cast v9, Ljava/lang/String;

    const-wide v10, 0x2a8c00000000L

    invoke-static {v10, v11, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v5, v9}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v8, p1

    check-cast v8, Lng/e;

    if-nez v8, :cond_2f

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_4d

    :cond_2f
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    sget-object p1, Lag/k;->a:Lcc/n;

    new-instance v6, Lwg/c;

    const/4 v11, 0x0

    invoke-direct/range {v6 .. v11}, Lwg/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v7, v6}, Lag/k;->g(Landroid/util/JsonReader;Lpc/a;)V

    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4b

    const/4 p1, 0x1

    iput-boolean p1, v3, Lkotlin/jvm/internal/w;->a:Z

    invoke-virtual {v2, v10, v8}, Lhh/n;->a(Ljava/util/List;Lng/e;)V

    :cond_4b
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_4d
    return-object p1

    :pswitch_4e
    check-cast v5, Landroid/app/Activity;

    check-cast v4, Llh/f;

    check-cast v3, Lcc/n;

    check-cast v2, Lpc/a;

    check-cast p1, Ljava/lang/String;

    const-wide v6, 0x73c500000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v6, 0x7f13047c

    invoke-virtual {v0, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    const-wide v6, 0x73d200000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Llh/t;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    new-instance v6, Lkg/z1;

    const/16 v7, 0x1b

    invoke-direct {v6, v7}, Lkg/z1;-><init>(I)V

    invoke-direct {v0, v5, v1, v4, v6}, Llh/t;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lpc/l;)V

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_97
    :goto_97
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lng/e;

    invoke-virtual {v5}, Lng/e;->q()Lah/m1;

    move-result-object v5

    invoke-virtual {v5}, Lah/m1;->b()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_97

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_97

    :cond_b6
    new-instance v1, Loh/q;

    const/4 v4, 0x0

    invoke-direct {v1, v2, p1, v4}, Loh/q;-><init>(Lpc/a;Ljava/lang/Object;I)V

    invoke-virtual {v0, v3, v1}, Llh/t;->b(Ljava/util/Collection;Lpc/p;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_c2
    .packed-switch 0x0
        :pswitch_4e
    .end packed-switch
.end method
