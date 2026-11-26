###### Class c7.n (c7.n)
.class public final synthetic Lc7/n;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/u$a;


# instance fields
.field public final synthetic a:Lc7/o;


# direct methods
.method public synthetic constructor <init>(Lc7/o;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc7/n;->a:Lc7/o;

    return-void
.end method


# virtual methods
.method public final a(I)V
    .registers 11

    iget-object v1, p0, Lc7/n;->a:Lc7/o;

    monitor-enter v1

    :try_start_3
    iget v0, v1, Lc7/o;->i:I

    if-eqz v0, :cond_10

    iget-boolean v2, v1, Lc7/o;->e:Z
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_d

    if-nez v2, :cond_10

    monitor-exit v1

    return-void

    :catchall_d
    move-exception v0

    move-object p1, v0

    goto :goto_5c

    :cond_10
    if-ne v0, p1, :cond_14

    monitor-exit v1

    return-void

    :cond_14
    :try_start_14
    iput p1, v1, Lc7/o;->i:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_5a

    if-eqz p1, :cond_5a

    const/16 v0, 0x8

    if-ne p1, v0, :cond_20

    goto :goto_5a

    :cond_20
    invoke-virtual {v1, p1}, Lc7/o;->g(I)J

    move-result-wide v2

    iput-wide v2, v1, Lc7/o;->l:J

    iget-object p1, v1, Lc7/o;->d:Ld7/b;

    invoke-interface {p1}, Ld7/b;->c()J

    move-result-wide v7

    iget p1, v1, Lc7/o;->f:I

    const/4 v0, 0x0

    if-lez p1, :cond_38

    iget-wide v2, v1, Lc7/o;->g:J

    sub-long v2, v7, v2

    long-to-int p1, v2

    move v2, p1

    goto :goto_39

    :cond_38
    const/4 v2, 0x0

    :goto_39
    iget-wide v3, v1, Lc7/o;->h:J

    iget-wide v5, v1, Lc7/o;->l:J

    invoke-virtual/range {v1 .. v6}, Lc7/o;->h(IJJ)V

    iput-wide v7, v1, Lc7/o;->g:J

    const-wide/16 v2, 0x0

    iput-wide v2, v1, Lc7/o;->h:J

    iput-wide v2, v1, Lc7/o;->k:J

    iput-wide v2, v1, Lc7/o;->j:J

    iget-object p1, v1, Lc7/o;->c:Ld7/a0;

    iget-object v2, p1, Ld7/a0;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    const/4 v2, -0x1

    iput v2, p1, Ld7/a0;->d:I

    iput v0, p1, Ld7/a0;->e:I

    iput v0, p1, Ld7/a0;->f:I
    :try_end_58
    .catchall {:try_start_14 .. :try_end_58} :catchall_d

    monitor-exit v1

    return-void

    :cond_5a
    :goto_5a
    monitor-exit v1

    return-void

    :goto_5c
    :try_start_5c
    monitor-exit v1
    :try_end_5d
    .catchall {:try_start_5c .. :try_end_5d} :catchall_d

    throw p1
.end method
