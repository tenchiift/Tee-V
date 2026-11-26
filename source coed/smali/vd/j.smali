###### Class vd.j (vd.j)
.class public abstract Lvd/j;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field public a:Z

.field public b:I

.field public final c:Ljava/util/concurrent/locks/ReentrantLock;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lvd/j;->c:Ljava/util/concurrent/locks/ReentrantLock;

    return-void
.end method


# virtual methods
.method public abstract a()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract b(J[BII)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public final close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lvd/j;->c:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_5
    iget-boolean v1, p0, Lvd/j;->a:Z
    :try_end_7
    .catchall {:try_start_5 .. :try_end_7} :catchall_21

    if-eqz v1, :cond_d

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :cond_d
    const/4 v1, 0x1

    :try_start_e
    iput-boolean v1, p0, Lvd/j;->a:Z

    iget v1, p0, Lvd/j;->b:I
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_21

    if-eqz v1, :cond_18

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :cond_18
    :try_start_18
    sget-object v1, Lcc/r;->a:Lcc/r;
    :try_end_1a
    .catchall {:try_start_18 .. :try_end_1a} :catchall_21

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    invoke-virtual {p0}, Lvd/j;->a()V

    return-void

    :catchall_21
    move-exception v1

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v1
.end method

.method public abstract d()J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public final h(J)Lvd/j$a;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lvd/j;->c:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_5
    iget-boolean v1, p0, Lvd/j;->a:Z

    if-nez v1, :cond_1a

    iget v1, p0, Lvd/j;->b:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lvd/j;->b:I
    :try_end_f
    .catchall {:try_start_5 .. :try_end_f} :catchall_18

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    new-instance v0, Lvd/j$a;

    invoke-direct {v0, p0, p1, p2}, Lvd/j$a;-><init>(Lvd/j;J)V

    return-object v0

    :catchall_18
    move-exception p1

    goto :goto_22

    :cond_1a
    :try_start_1a
    const-string p1, "closed"

    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_22
    .catchall {:try_start_1a .. :try_end_22} :catchall_18

    :goto_22
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p1
.end method

.method public final size()J
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lvd/j;->c:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_5
    iget-boolean v1, p0, Lvd/j;->a:Z

    if-nez v1, :cond_15

    sget-object v1, Lcc/r;->a:Lcc/r;
    :try_end_b
    .catchall {:try_start_5 .. :try_end_b} :catchall_13

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    invoke-virtual {p0}, Lvd/j;->d()J

    move-result-wide v0

    return-wide v0

    :catchall_13
    move-exception v1

    goto :goto_1d

    :cond_15
    :try_start_15
    const-string v1, "closed"

    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_1d
    .catchall {:try_start_15 .. :try_end_1d} :catchall_13

    :goto_1d
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v1
.end method

###### Class vd.j.a (vd.j$a)
.class public final Lvd/j$a;
.super Ljava/lang/Object;

# interfaces
.implements Lvd/i0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Lvd/j;

.field public b:J

.field public c:Z


# direct methods
.method public constructor <init>(Lvd/j;J)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvd/j$a;->a:Lvd/j;

    iput-wide p2, p0, Lvd/j$a;->b:J

    return-void
.end method


# virtual methods
.method public final close()V
    .registers 4

    iget-boolean v0, p0, Lvd/j$a;->c:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lvd/j$a;->c:Z

    iget-object v0, p0, Lvd/j$a;->a:Lvd/j;

    iget-object v1, v0, Lvd/j;->c:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_f
    iget v2, v0, Lvd/j;->b:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v0, Lvd/j;->b:I

    if-nez v2, :cond_27

    iget-boolean v2, v0, Lvd/j;->a:Z

    if-nez v2, :cond_1c

    goto :goto_27

    :cond_1c
    sget-object v2, Lcc/r;->a:Lcc/r;
    :try_end_1e
    .catchall {:try_start_f .. :try_end_1e} :catchall_25

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    invoke-virtual {v0}, Lvd/j;->a()V

    return-void

    :catchall_25
    move-exception v0

    goto :goto_2b

    :cond_27
    :goto_27
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :goto_2b
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0
.end method

.method public final read(Lvd/e;J)J
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    iget-boolean v4, v0, Lvd/j$a;->c:Z

    if-nez v4, :cond_78

    iget-wide v4, v0, Lvd/j$a;->b:J

    const-wide/16 v6, 0x0

    cmp-long v8, v2, v6

    if-ltz v8, :cond_68

    add-long/2addr v2, v4

    move-wide v7, v4

    :goto_14
    cmp-long v6, v7, v2

    if-gez v6, :cond_5b

    const/4 v6, 0x1

    invoke-virtual {v1, v6}, Lvd/e;->p(I)Lvd/d0;

    move-result-object v14

    iget-object v9, v14, Lvd/d0;->a:[B

    iget v10, v14, Lvd/d0;->c:I

    const-wide/16 p2, -0x1

    sub-long v12, v2, v7

    rsub-int v6, v10, 0x2000

    move-wide v15, v2

    int-to-long v2, v6

    invoke-static {v12, v13, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v11, v2

    iget-object v6, v0, Lvd/j$a;->a:Lvd/j;

    invoke-virtual/range {v6 .. v11}, Lvd/j;->b(J[BII)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_4d

    iget v2, v14, Lvd/d0;->b:I

    iget v3, v14, Lvd/d0;->c:I

    if-ne v2, v3, :cond_46

    invoke-virtual {v14}, Lvd/d0;->a()Lvd/d0;

    move-result-object v2

    iput-object v2, v1, Lvd/e;->a:Lvd/d0;

    invoke-static {v14}, Lvd/e0;->a(Lvd/d0;)V

    :cond_46
    cmp-long v1, v4, v7

    if-nez v1, :cond_5d

    move-wide/from16 v7, p2

    goto :goto_5e

    :cond_4d
    iget v3, v14, Lvd/d0;->c:I

    add-int/2addr v3, v2

    iput v3, v14, Lvd/d0;->c:I

    int-to-long v2, v2

    add-long/2addr v7, v2

    iget-wide v9, v1, Lvd/e;->b:J

    add-long/2addr v9, v2

    iput-wide v9, v1, Lvd/e;->b:J

    move-wide v2, v15

    goto :goto_14

    :cond_5b
    const-wide/16 p2, -0x1

    :cond_5d
    sub-long/2addr v7, v4

    :goto_5e
    cmp-long v1, v7, p2

    if-eqz v1, :cond_67

    iget-wide v1, v0, Lvd/j$a;->b:J

    add-long/2addr v1, v7

    iput-wide v1, v0, Lvd/j$a;->b:J

    :cond_67
    return-wide v7

    :cond_68
    const-string v1, "byteCount < 0: "

    invoke-static {v2, v3, v1}, Landroidx/appcompat/view/menu/r;->g(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_78
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "closed"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final timeout()Lvd/j0;
    .registers 2

    sget-object v0, Lvd/j0;->NONE:Lvd/j0;

    return-object v0
.end method
