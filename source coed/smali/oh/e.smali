###### Class oh.e (oh.e)
.class public final synthetic Loh/e;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Lcc/a;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Lcc/a;Ljava/lang/Object;I)V
    .registers 6

    iput p5, p0, Loh/e;->a:I

    iput-object p1, p0, Loh/e;->b:Ljava/lang/Object;

    iput-object p2, p0, Loh/e;->c:Ljava/lang/Object;

    iput-object p3, p0, Loh/e;->d:Lcc/a;

    iput-object p4, p0, Loh/e;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 25

    move-object/from16 v1, p0

    iget v0, v1, Loh/e;->a:I

    iget-object v2, v1, Loh/e;->e:Ljava/lang/Object;

    iget-object v3, v1, Loh/e;->d:Lcc/a;

    iget-object v4, v1, Loh/e;->c:Ljava/lang/Object;

    iget-object v5, v1, Loh/e;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_fa

    check-cast v5, Lxg/c;

    move-object v7, v4

    check-cast v7, Ljava/lang/String;

    check-cast v3, Lnh/k;

    check-cast v2, Lsh/x;

    :try_start_18
    invoke-virtual {v5}, Lxg/c;->c()Ljava/util/List;

    move-result-object v8

    new-instance v6, Lxg/d$b;

    const/4 v13, 0x0

    const/16 v14, 0x3fc

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v6 .. v14}, Lxg/d$b;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/util/Map;I)V

    invoke-static {v6}, Lxg/d;->c(Lxg/d$b;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_53

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lxg/d$d;

    invoke-static {v5}, Lxg/c;->g(Lxg/d$d;)Lxg/c$a;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3b

    :catchall_4f
    move-exception v0

    goto :goto_67

    :catch_51
    move-exception v0

    goto :goto_5a

    :cond_53
    invoke-virtual {v3, v4}, Lnh/k;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_56} :catch_51
    .catchall {:try_start_18 .. :try_end_56} :catchall_4f

    :goto_56
    invoke-virtual {v2}, Lsh/x;->b()V

    goto :goto_64

    :goto_5a
    const/4 v4, 0x0

    :try_start_5b
    invoke-static {v0, v4}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    sget-object v0, Ldc/u;->a:Ldc/u;

    invoke-virtual {v3, v0}, Lnh/k;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_63
    .catchall {:try_start_5b .. :try_end_63} :catchall_4f

    goto :goto_56

    :goto_64
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :goto_67
    invoke-virtual {v2}, Lsh/x;->b()V

    throw v0

    :pswitch_6b
    check-cast v5, Llh/f;

    check-cast v4, Landroid/app/Activity;

    check-cast v3, Lpc/a;

    check-cast v2, Lcc/n;

    new-instance v6, Lsh/h;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v7, 0x7f130465

    invoke-virtual {v0, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v7, 0x741200000000L

    sget-object v9, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v7, v8, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v7, 0x4

    invoke-direct {v6, v0, v5, v7}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v0, 0x7f130150

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-wide v10, 0x742200000000L

    invoke-static {v10, v11, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v12, Lgg/a;

    const/16 v0, 0xc

    invoke-direct {v12, v0}, Lgg/a;-><init>(I)V

    new-instance v0, Lah/b1;

    const/4 v5, 0x3

    invoke-direct {v0, v5, v3, v2}, Lah/b1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v23, 0xffde

    const/4 v8, 0x0

    move-object v5, v9

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v22, v0

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v0, 0x7f130464

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-wide v8, 0x743200000000L

    invoke-static {v8, v9, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v12, Lgg/a;

    const/16 v0, 0x43

    invoke-direct {v12, v0}, Lgg/a;-><init>(I)V

    new-instance v0, Llh/r;

    const/4 v5, 0x2

    invoke-direct {v0, v5, v3, v2}, Llh/r;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v22, v0

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v6, v4}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_fa
    .packed-switch 0x0
        :pswitch_6b
    .end packed-switch
.end method
