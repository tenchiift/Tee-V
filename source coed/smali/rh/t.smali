###### Class rh.t (rh.t)
.class public final Lrh/t;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/Object;

.field public final synthetic b:I

.field public final synthetic c:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

.field public final synthetic d:Lkotlin/jvm/internal/a0;

.field public final synthetic e:Lkotlin/jvm/internal/a0;

.field public final synthetic f:Lkotlin/jvm/internal/a0;

.field public final synthetic g:Lkotlin/jvm/internal/a0;

.field public final synthetic h:Lkotlin/jvm/internal/a0;

.field public final synthetic i:Lkotlin/jvm/internal/a0;

.field public final synthetic j:Lkotlin/jvm/internal/a0;

.field public final synthetic k:Z


# direct methods
.method public constructor <init>(Ljava/lang/Object;ILstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;Z)V
    .registers 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrh/t;->a:Ljava/lang/Object;

    iput p2, p0, Lrh/t;->b:I

    iput-object p3, p0, Lrh/t;->c:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    iput-object p4, p0, Lrh/t;->d:Lkotlin/jvm/internal/a0;

    iput-object p5, p0, Lrh/t;->e:Lkotlin/jvm/internal/a0;

    iput-object p6, p0, Lrh/t;->f:Lkotlin/jvm/internal/a0;

    iput-object p7, p0, Lrh/t;->g:Lkotlin/jvm/internal/a0;

    iput-object p8, p0, Lrh/t;->h:Lkotlin/jvm/internal/a0;

    iput-object p9, p0, Lrh/t;->i:Lkotlin/jvm/internal/a0;

    iput-object p10, p0, Lrh/t;->j:Lkotlin/jvm/internal/a0;

    iput-boolean p11, p0, Lrh/t;->k:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 23

    move-object/from16 v1, p0

    const/4 v2, 0x0

    :try_start_3
    iget-object v0, v1, Lrh/t;->a:Ljava/lang/Object;

    instance-of v3, v0, Lng/c;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_7} :catch_1e

    iget v4, v1, Lrh/t;->b:I

    iget-object v5, v1, Lrh/t;->c:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-eqz v3, :cond_21

    :try_start_d
    instance-of v0, v0, Lng/i;

    if-nez v0, :cond_21

    iget-object v0, v5, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-ne v4, v0, :cond_111

    const/4 v0, 0x0

    invoke-virtual {v5, v0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->c(Z)V

    return-void

    :catch_1e
    move-exception v0

    goto/16 :goto_112

    :cond_21
    sget-boolean v0, Ljg/d;->a:Z
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_23} :catch_1e

    iget-object v3, v1, Lrh/t;->f:Lkotlin/jvm/internal/a0;

    const-string v6, ""

    iget-object v7, v1, Lrh/t;->d:Lkotlin/jvm/internal/a0;

    iget-object v8, v1, Lrh/t;->e:Lkotlin/jvm/internal/a0;

    if-eqz v0, :cond_4a

    :try_start_2d
    sget-object v0, Lvh/b0;->a:Lcc/n;

    new-instance v0, Luc/f;

    const/16 v9, 0xc

    const/16 v10, 0x78

    const/4 v11, 0x1

    invoke-direct {v0, v9, v10, v11}, Luc/d;-><init>(III)V

    sget-object v9, Lsc/d;->a:Lsc/d$a;

    invoke-static {v9, v0}, Luc/j;->t(Lsc/d;Luc/f;)I

    move-result v0

    const/4 v9, 0x2

    invoke-static {v0, v9}, Lvh/b0;->c(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lvh/b0;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_b1

    :cond_4a
    invoke-virtual {v5}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->getShowVodPath()Z

    move-result v0

    if-eqz v0, :cond_8e

    iget-object v0, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-eqz v0, :cond_8e

    check-cast v0, Ljh/j;

    invoke-virtual {v0}, Ljh/j;->l()Ljava/util/LinkedList;

    move-result-object v9

    const-string v10, "/"

    sget-object v13, Lrh/s;->a:Lrh/s;

    const/16 v14, 0x1e

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v9 .. v14}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    iget-object v9, v8, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v9, Lfg/c;

    if-eqz v9, :cond_71

    invoke-virtual {v9}, Lfg/c;->i()Ljava/lang/String;

    move-result-object v9

    goto :goto_72

    :cond_71
    move-object v9, v2

    :goto_72
    invoke-static {v9}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_79

    move-object v9, v6

    :cond_79
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_b1

    :cond_8e
    iget-object v0, v3, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v0, Lng/h;

    if-eqz v0, :cond_9a

    iget-object v0, v0, Lng/h;->e:Ljava/lang/String;

    if-nez v0, :cond_9b

    move-object v0, v6

    goto :goto_9b

    :cond_9a
    move-object v0, v2

    :cond_9b
    :goto_9b
    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b1

    iget-object v0, v8, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v0, Lfg/c;

    if-eqz v0, :cond_ac

    invoke-virtual {v0}, Lfg/c;->i()Ljava/lang/String;

    move-result-object v0

    goto :goto_ad

    :cond_ac
    move-object v0, v2

    :goto_ad
    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_b1
    :goto_b1
    iget-object v9, v5, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v10, v5, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->g:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v9

    if-ne v4, v9, :cond_111

    invoke-virtual {v10}, Ljava/util/concurrent/Semaphore;->tryAcquire()Z

    move-result v4
    :try_end_bf
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_bf} :catch_1e

    if-eqz v4, :cond_111

    :try_start_c1
    invoke-virtual {v5}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->d()V

    iget-object v11, v1, Lrh/t;->c:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    iget-object v4, v1, Lrh/t;->g:Lkotlin/jvm/internal/a0;

    iget-object v4, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object v12, v4

    check-cast v12, Ljava/lang/String;

    iget-object v4, v8, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object v13, v4

    check-cast v13, Lfg/c;

    iget-object v3, v3, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object v14, v3

    check-cast v14, Lng/h;

    iget-object v3, v1, Lrh/t;->h:Lkotlin/jvm/internal/a0;

    iget-object v3, v3, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object v15, v3

    check-cast v15, Ljava/util/List;

    iget-object v3, v1, Lrh/t;->i:Lkotlin/jvm/internal/a0;

    iget-object v3, v3, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object/from16 v16, v3

    check-cast v16, Ljava/util/List;

    iget-object v3, v1, Lrh/t;->j:Lkotlin/jvm/internal/a0;

    iget-object v3, v3, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object/from16 v17, v3

    check-cast v17, Lng/e;

    iget-object v3, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object/from16 v18, v3

    check-cast v18, Ljh/j;

    if-nez v0, :cond_f9

    move-object/from16 v19, v6

    goto :goto_fb

    :cond_f9
    move-object/from16 v19, v0

    :goto_fb
    iget v0, v1, Lrh/t;->b:I

    iget-boolean v3, v1, Lrh/t;->k:Z

    move/from16 v20, v0

    move/from16 v21, v3

    invoke-static/range {v11 .. v21}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->a(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Ljava/lang/String;Lfg/c;Lng/h;Ljava/util/List;Ljava/util/List;Lng/e;Ljh/j;Ljava/lang/String;IZ)V
    :try_end_106
    .catchall {:try_start_c1 .. :try_end_106} :catchall_10a

    :try_start_106
    invoke-virtual {v10}, Ljava/util/concurrent/Semaphore;->release()V

    return-void

    :catchall_10a
    move-exception v0

    iget-object v3, v5, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->g:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v3}, Ljava/util/concurrent/Semaphore;->release()V

    throw v0
    :try_end_111
    .catch Ljava/lang/Exception; {:try_start_106 .. :try_end_111} :catch_1e

    :cond_111
    return-void

    :goto_112
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
