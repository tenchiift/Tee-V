###### Class vh.q0 (vh.q0)
.class public final synthetic Lvh/q0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lvh/r0;


# direct methods
.method public synthetic constructor <init>(ILvh/r0;)V
    .registers 3

    iput p1, p0, Lvh/q0;->a:I

    iput-object p2, p0, Lvh/q0;->b:Lvh/r0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 22

    move-object/from16 v0, p0

    iget v1, v0, Lvh/q0;->a:I

    iget-object v2, v0, Lvh/q0;->b:Lvh/r0;

    packed-switch v1, :pswitch_data_b4

    new-instance v3, Lsh/h;

    const-wide v4, 0x9f500000000L

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lvh/l0;

    const/4 v6, 0x0

    invoke-direct {v5, v6, v2}, Lvh/l0;-><init>(ILvh/r0;)V

    const/4 v7, 0x4

    invoke-direct {v3, v4, v5, v7}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f13004d

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v7, 0xa0300000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    sget-object v4, Lfh/a;->b:Lfh/a$c;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lfh/a;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Lfh/a;

    new-instance v5, Ljava/util/ArrayList;

    array-length v7, v4

    invoke-direct {v5, v7}, Ljava/util/ArrayList;-><init>(I)V

    array-length v7, v4

    const/4 v8, 0x0

    :goto_50
    if-ge v8, v7, :cond_62

    aget-object v9, v4, v8

    iget-object v9, v9, Lfh/a;->a:Ljava/util/List;

    invoke-interface {v9, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_50

    :cond_62
    invoke-static {v5}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-static {v4}, Ldc/s;->q0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-static {v1}, Ldc/s;->z0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v1

    invoke-static {v4, v1}, Ldc/p;->P(Ljava/lang/Iterable;Ljava/util/Collection;)V

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_79
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    new-instance v5, Lag/h;

    const/16 v6, 0x8

    invoke-direct {v5, v6, v4, v2}, Lag/h;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v20, 0xfffe

    move-object/from16 v19, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_79

    :cond_a6
    iget-object v1, v2, Lvh/r0;->a:Landroid/app/Activity;

    invoke-virtual {v3, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_ae
    invoke-virtual {v2}, Lvh/r0;->e()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_data_b4
    .packed-switch 0x0
        :pswitch_ae
    .end packed-switch
.end method
