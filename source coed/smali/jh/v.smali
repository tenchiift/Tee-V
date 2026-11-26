###### Class jh.v (jh.v)
.class public final synthetic Ljh/v;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Ljh/v;->a:I

    iput-object p1, p0, Ljh/v;->b:Ljava/lang/Object;

    iput-object p2, p0, Ljh/v;->c:Ljava/lang/Object;

    iput-object p3, p0, Ljh/v;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 27

    move-object/from16 v0, p0

    iget v1, v0, Ljh/v;->a:I

    iget-object v2, v0, Ljh/v;->d:Ljava/lang/Object;

    iget-object v3, v0, Ljh/v;->c:Ljava/lang/Object;

    iget-object v4, v0, Ljh/v;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_f2

    check-cast v4, Loh/d4;

    check-cast v3, Ljh/j;

    check-cast v2, Ljh/j;

    invoke-virtual {v4, v3, v2}, Loh/d4;->W(Ljh/j;Ljh/j;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_19
    check-cast v4, Log/a0$a;

    check-cast v3, Landroid/app/Activity;

    check-cast v2, Loh/a3;

    new-instance v1, Lsh/a3;

    iget-object v5, v4, Log/a0$a;->d:Ljava/lang/String;

    const/16 v6, 0xe

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct {v1, v5, v7, v8, v6}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v4, v4, Log/a0$a;->d:Ljava/lang/String;

    const/4 v5, 0x2

    invoke-static {v1, v4, v5}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    new-instance v4, Lah/c0;

    const/4 v5, 0x6

    invoke-direct {v4, v2, v5}, Lah/c0;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, v3, v8, v4}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_3c
    move-object v5, v4

    check-cast v5, Llh/f;

    check-cast v3, Landroid/app/Activity;

    move-object v6, v2

    check-cast v6, Lcc/n;

    new-instance v1, Lsh/h;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v4, 0x7f1303f7

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v7, 0x738d00000000L

    sget-object v9, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v7, v8, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v4, 0x4

    invoke-direct {v1, v2, v5, v4}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v2, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->g()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v25

    :goto_72
    invoke-interface/range {v25 .. v25}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d4

    invoke-interface/range {v25 .. v25}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcc/j;

    iget-object v2, v4, Lcc/j;->b:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    if-nez v2, :cond_9a

    const-wide v7, 0x739c00000000L

    invoke-static {v7, v8, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_98
    move-object v8, v2

    goto :goto_ad

    :cond_9a
    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v7, 0x739d00000000L

    invoke-static {v7, v8, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_98

    :goto_ad
    new-instance v2, Loh/c;

    const/4 v7, 0x1

    invoke-direct/range {v2 .. v7}, Loh/c;-><init>(Landroid/app/Activity;Ljava/io/Serializable;Lpc/a;Ljava/lang/Object;I)V

    const v24, 0xfffe

    move-object v4, v9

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

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object v7, v1

    move-object/from16 v23, v2

    invoke-static/range {v7 .. v24}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v9, v4

    goto :goto_72

    :cond_d4
    move-object v7, v1

    invoke-virtual {v7, v3}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_db
    check-cast v4, Landroid/util/JsonReader;

    check-cast v3, Ljava/lang/String;

    check-cast v2, Ljh/a0;

    sget-object v1, Lag/k;->a:Lcc/n;

    iget-object v1, v2, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v4, v3, v1}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_data_f2
    .packed-switch 0x0
        :pswitch_db
        :pswitch_3c
        :pswitch_19
    .end packed-switch
.end method
