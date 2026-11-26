###### Class uh.a (uh.a)
.class public final Luh/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Luh/d;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ljava/util/List;

.field public final synthetic d:I

.field public final synthetic e:Luh/b;


# direct methods
.method public constructor <init>(Luh/d;Ljava/lang/String;Ljava/util/List;ILuh/b;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Luh/a;->a:Luh/d;

    iput-object p2, p0, Luh/a;->b:Ljava/lang/String;

    iput-object p3, p0, Luh/a;->c:Ljava/util/List;

    iput p4, p0, Luh/a;->d:I

    iput-object p5, p0, Luh/a;->e:Luh/b;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    iget-object v0, p0, Luh/a;->c:Ljava/util/List;

    iget-object v1, p0, Luh/a;->a:Luh/d;

    :try_start_4
    iget-object v2, v1, Luh/d;->k:Landroid/util/LruCache;

    iget-object v3, p0, Luh/a;->b:Ljava/lang/String;

    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    new-instance v5, Lcc/j;

    invoke-direct {v5, v4, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v3, v5}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget v2, p0, Luh/a;->d:I

    iget-object v3, v1, Luh/d;->g:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    if-ne v2, v3, :cond_2f

    iget-object v2, p0, Luh/a;->e:Luh/b;

    invoke-virtual {v2, v1, v0}, Luh/b;->c(Luh/d;Ljava/util/List;)V
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_2c} :catch_2d

    return-void

    :catch_2d
    move-exception v0

    goto :goto_30

    :cond_2f
    return-void

    :goto_30
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
