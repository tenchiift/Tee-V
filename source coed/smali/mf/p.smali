###### Class mf.p (mf.p)
.class public final Lmf/p;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lmf/p;

.field public static b:Lmf/e;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lmf/p;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lmf/p;->a:Lmf/p;

    return-void
.end method

.method public static final a(Ljava/lang/String;)V
    .registers 11

    sget-boolean v0, Lze/i;->b:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    :try_start_5
    sget-object v0, Lmf/p;->b:Lmf/e;
    :try_end_7
    .catch Ljava/lang/IllegalStateException; {:try_start_5 .. :try_end_7} :catch_75

    if-eqz v0, :cond_6d

    iget-object v0, v0, Lmf/e;->d:Lmf/l;

    iget-object v1, v0, Lmf/l;->h:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, v0, Lmf/l;->i:J

    sub-long/2addr v2, v4

    new-instance v4, Lmf/k;

    sget-object v5, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    array-length v6, v5

    const/4 v7, 0x0

    const v8, 0xffe2

    if-gt v6, v8, :cond_24

    goto :goto_3e

    :cond_24
    aget-byte v6, v5, v8

    and-int/lit16 v6, v6, 0xc0

    const/16 v9, 0x80

    if-ne v6, v9, :cond_36

    :cond_2c
    add-int/lit8 v8, v8, -0x1

    if-ltz v8, :cond_36

    aget-byte v6, v5, v8

    and-int/lit16 v6, v6, 0xc0

    if-eq v6, v9, :cond_2c

    :cond_36
    array-length v6, v5

    invoke-static {v8, v6}, La8/d;->h(II)V

    invoke-static {v5, v7, v8}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v5

    :goto_3e
    invoke-direct {v4, v2, v3, v5}, Lmf/k;-><init>(J[B)V

    invoke-virtual {v1, v4}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    iget v2, v0, Lmf/l;->g:I

    iget v3, v4, Lmf/k;->c:I

    add-int/2addr v2, v3

    iput v2, v0, Lmf/l;->g:I

    :goto_4b
    iget v2, v0, Lmf/l;->g:I

    const/high16 v3, 0x10000

    if-le v2, v3, :cond_64

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmf/k;

    if-eqz v2, :cond_61

    iget v3, v0, Lmf/l;->g:I

    iget v2, v2, Lmf/k;->c:I

    sub-int/2addr v3, v2

    iput v3, v0, Lmf/l;->g:I

    goto :goto_4b

    :cond_61
    iput v7, v0, Lmf/l;->g:I

    goto :goto_4b

    :cond_64
    new-instance v1, Lcom/applovin/impl/ga;

    invoke-direct {v1, v0, p0, v4}, Lcom/applovin/impl/ga;-><init>(Lmf/l;Ljava/lang/String;Lmf/k;)V

    invoke-static {v1}, Ltf/h;->a(Ljava/lang/Runnable;)V

    return-void

    :cond_6d
    :try_start_6d
    const-string p0, "Required value was null."

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_75
    .catch Ljava/lang/IllegalStateException; {:try_start_6d .. :try_end_75} :catch_75

    :catch_75
    return-void
.end method
