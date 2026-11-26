###### Class oh.v2 (oh.v2)
.class public final Loh/v2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Loh/s2;

.field public final synthetic d:Lpc/l;

.field public final synthetic e:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Ljava/lang/String;Loh/s2;Lpc/l;Ljava/lang/String;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/v2;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Loh/v2;->b:Ljava/lang/String;

    iput-object p3, p0, Loh/v2;->c:Loh/s2;

    iput-object p4, p0, Loh/v2;->d:Lpc/l;

    iput-object p5, p0, Loh/v2;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 28

    move-object/from16 v1, p0

    iget-object v0, v1, Loh/v2;->c:Loh/s2;

    iget-object v2, v1, Loh/v2;->b:Ljava/lang/String;

    const/4 v3, 0x0

    :try_start_7
    iget-object v4, v1, Loh/v2;->a:Ljava/lang/ref/WeakReference;

    if-eqz v4, :cond_1e

    invoke-virtual {v4}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    if-nez v4, :cond_14

    goto :goto_1a

    :cond_14
    invoke-virtual {v4}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v4

    if-nez v4, :cond_1e

    :goto_1a
    return-void

    :catch_1b
    move-exception v0

    goto/16 :goto_f9

    :cond_1e
    invoke-static {v2}, Log/a0;->p(Ljava/lang/String;)Log/v;

    move-result-object v4
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_22} :catch_1b

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    if-eqz v4, :cond_2c

    :try_start_26
    invoke-virtual {v4}, Log/v;->b()Ljava/lang/String;

    move-result-object v4

    :goto_2a
    move-object v8, v4

    goto :goto_36

    :cond_2c
    const-wide v6, 0x6a2c00000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_2a

    :goto_36
    new-instance v6, Lsh/h;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v7, 0x7f1304e6

    invoke-virtual {v4, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v9, 0x6a3100000000L

    invoke-static {v9, v10, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " ("

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x6

    invoke-direct {v6, v4, v3, v7}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v7, 0x7f1304b7

    invoke-virtual {v4, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-wide v9, 0x6a4100000000L

    invoke-static {v9, v10, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v4, 0x1e

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v9

    const-wide/16 v11, 0x3e8

    long-to-double v11, v11

    mul-double v9, v9, v11

    double-to-long v9, v9

    new-instance v4, Lag/a0;

    invoke-direct {v4, v9, v10}, Lag/a0;-><init>(J)V

    new-instance v9, Loh/t2;

    iget-object v10, v1, Loh/v2;->d:Lpc/l;

    iget-object v11, v1, Loh/v2;->e:Ljava/lang/String;

    invoke-direct {v9, v0, v2, v10, v11}, Loh/t2;-><init>(Loh/s2;Ljava/lang/String;Lpc/l;Ljava/lang/String;)V

    const v23, 0xbffc

    move-object/from16 v22, v9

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

    const/16 v21, 0x0

    move-object/from16 v20, v4

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v4, 0x7f1304b9

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    const-wide v7, 0x6a5100000000L

    invoke-static {v7, v8, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v25, Loh/u2;->a:Loh/u2;

    const v26, 0xfffe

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

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object v9, v6

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-wide v7, 0x6a6000000000L

    invoke-static {v7, v8, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v6, v0}, Lsh/h;->g(Landroid/app/Activity;)V
    :try_end_f8
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_f8} :catch_1b

    return-void

    :goto_f9
    invoke-static {v0, v3}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
