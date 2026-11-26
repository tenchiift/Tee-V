###### Class oh.c (oh.c)
.class public final synthetic Loh/c;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Ljava/io/Serializable;

.field public final synthetic d:Lpc/a;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Ljava/io/Serializable;Lpc/a;Ljava/lang/Object;I)V
    .registers 6

    iput p5, p0, Loh/c;->a:I

    iput-object p1, p0, Loh/c;->b:Landroid/app/Activity;

    iput-object p2, p0, Loh/c;->c:Ljava/io/Serializable;

    iput-object p3, p0, Loh/c;->d:Lpc/a;

    iput-object p4, p0, Loh/c;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 27

    move-object/from16 v0, p0

    iget v1, v0, Loh/c;->a:I

    const/4 v2, 0x4

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    iget-object v4, v0, Loh/c;->e:Ljava/lang/Object;

    iget-object v5, v0, Loh/c;->c:Ljava/io/Serializable;

    packed-switch v1, :pswitch_data_198

    check-cast v5, Lcc/j;

    iget-object v1, v0, Loh/c;->d:Lpc/a;

    check-cast v1, Llh/f;

    check-cast v4, Lcc/n;

    new-instance v6, Llh/t;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    const v8, 0x7f1303f7

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    const-wide v7, 0x736d00000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v7, v5, Lcc/j;->b:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    if-nez v7, :cond_45

    const-wide v7, 0x737c00000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_54

    :cond_45
    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    const-wide v7, 0x737d00000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_54
    new-instance v3, Lkg/t1;

    const/16 v7, 0x1c

    invoke-direct {v3, v7}, Lkg/t1;-><init>(I)V

    iget-object v7, v0, Loh/c;->b:Landroid/app/Activity;

    invoke-direct {v6, v7, v4, v1, v3}, Llh/t;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lpc/l;)V

    new-instance v1, Lcom/unity3d/services/core/configuration/a;

    invoke-direct {v1, v5, v2}, Lcom/unity3d/services/core/configuration/a;-><init>(Ljava/lang/Object;I)V

    const/4 v2, 0x0

    invoke-virtual {v6, v2, v1}, Llh/t;->b(Ljava/util/Collection;Lpc/p;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_6c
    check-cast v5, Lng/c;

    move-object v8, v4

    check-cast v8, Lpc/l;

    new-instance v4, Lhh/k;

    const/4 v9, 0x1

    iget-object v6, v0, Loh/c;->b:Landroid/app/Activity;

    iget-object v7, v0, Loh/c;->d:Lpc/a;

    invoke-direct/range {v4 .. v9}, Lhh/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    new-instance v8, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v9, 0x7f130477

    invoke-virtual {v1, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v9, 0x6fd600000000L

    invoke-static {v9, v10, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {v8, v1, v4, v2}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    invoke-virtual {v5}, Lng/c;->p()Lah/r;

    move-result-object v1

    iget-object v10, v1, Lah/r;->g:Ljava/lang/String;

    const/4 v1, 0x2

    if-eqz v10, :cond_d8

    const v2, 0x7f13039e

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v9

    invoke-virtual {v9, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    const-wide v11, 0x6fe600000000L

    invoke-static {v11, v12, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v2, 0x373

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    new-instance v2, Lah/l4;

    invoke-direct {v2, v1, v5, v7}, Lah/l4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v25, 0xffbc

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v24, v2

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_d8
    const v2, 0x7f130147

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v9

    invoke-virtual {v9, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    const-wide v10, 0x6ff600000000L

    invoke-static {v10, v11, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v2, 0x414

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    new-instance v2, Lhh/k;

    move-object v3, v6

    move-object v6, v7

    const/4 v7, 0x2

    invoke-direct/range {v2 .. v7}, Lhh/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v25, 0xffbe

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v24, v2

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->e:Lah/i0;

    const/4 v4, 0x5

    invoke-static {v2, v4}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_12d
    :goto_12d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_145

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lng/c;

    invoke-virtual {v7}, Lng/c;->p()Lah/r;

    move-result-object v7

    iget-object v7, v7, Lah/r;->g:Ljava/lang/String;

    if-eqz v7, :cond_12d

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_12d

    :cond_145
    invoke-static {v4}, Ldc/s;->V(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v4, Loh/t;

    const/4 v7, 0x0

    invoke-direct {v4, v7}, Loh/t;-><init>(I)V

    invoke-static {v2, v4}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_15b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_191

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v9, v4

    check-cast v9, Ljava/lang/String;

    const/16 v4, 0x24a

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    new-instance v4, Ljh/w;

    invoke-direct {v4, v5, v6, v9, v1}, Ljh/w;-><init>(Ljava/lang/Object;Lpc/a;Ljava/lang/String;I)V

    const v25, 0xffbe

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v24, v4

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_15b

    :cond_191
    invoke-virtual {v8, v3}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    nop

    :pswitch_data_198
    .packed-switch 0x0
        :pswitch_6c
    .end packed-switch
.end method
