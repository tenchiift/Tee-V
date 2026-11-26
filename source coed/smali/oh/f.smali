###### Class oh.f (oh.f)
.class public final synthetic Loh/f;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 6

    iput p5, p0, Loh/f;->a:I

    iput-object p1, p0, Loh/f;->b:Ljava/lang/Object;

    iput-object p2, p0, Loh/f;->c:Ljava/lang/Object;

    iput-object p3, p0, Loh/f;->d:Ljava/lang/Object;

    iput-object p4, p0, Loh/f;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    iget v0, p0, Loh/f;->a:I

    iget-object v1, p0, Loh/f;->e:Ljava/lang/Object;

    iget-object v2, p0, Loh/f;->d:Ljava/lang/Object;

    iget-object v3, p0, Loh/f;->c:Ljava/lang/Object;

    iget-object v4, p0, Loh/f;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_8a

    check-cast v4, Loh/i1;

    check-cast v3, Ljava/util/ArrayList;

    check-cast v2, Lhh/v$b;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v4, v3, v2, v1}, Loh/i1;->a(Ljava/util/ArrayList;Lhh/v$b;Ljava/lang/String;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1b
    check-cast v4, Landroid/app/Activity;

    check-cast v3, Llh/f;

    check-cast v2, Lcc/n;

    check-cast v1, Lpc/a;

    new-instance v0, Llh/t;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f1300bc

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    const-wide v6, 0x728a00000000L

    sget-object v8, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v6, v7, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v6, Lkg/m2;

    const/16 v7, 0x1a

    invoke-direct {v6, v7}, Lkg/m2;-><init>(I)V

    invoke-direct {v0, v4, v5, v3, v6}, Llh/t;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lpc/l;)V

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5c
    :goto_5c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lng/e;

    sget-object v6, Lah/e2;->a:Lah/e2;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lah/e2;->i:Lah/v1;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v5}, Lah/v1;->h(Lng/e;)Z

    move-result v5

    if-eqz v5, :cond_5c

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5c

    :cond_7d
    new-instance v2, Llh/k;

    const/4 v4, 0x1

    invoke-direct {v2, v1, v4}, Llh/k;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v3, v2}, Llh/t;->b(Ljava/util/Collection;Lpc/p;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_8a
    .packed-switch 0x0
        :pswitch_1b
    .end packed-switch
.end method
