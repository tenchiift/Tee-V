###### Class v5.s (v5.s)
.class public final Lv5/s;
.super Ljava/lang/Object;

# interfaces
.implements Lv5/x;


# instance fields
.field public a:Lcom/google/android/exoplayer2/Format;

.field public b:Ld7/g0;

.field public c:Ll5/w;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v0}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    iput-object p1, v0, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    new-instance p1, Lcom/google/android/exoplayer2/Format;

    invoke-direct {p1, v0}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    iput-object p1, p0, Lv5/s;->a:Lcom/google/android/exoplayer2/Format;

    return-void
.end method


# virtual methods
.method public final a(Ld7/g0;Ll5/j;Lv5/d0$c;)V
    .registers 4

    iput-object p1, p0, Lv5/s;->b:Ld7/g0;

    invoke-virtual {p3}, Lv5/d0$c;->a()V

    invoke-virtual {p3}, Lv5/d0$c;->b()V

    iget p1, p3, Lv5/d0$c;->d:I

    const/4 p3, 0x5

    invoke-interface {p2, p1, p3}, Ll5/j;->b(II)Ll5/w;

    move-result-object p1

    iput-object p1, p0, Lv5/s;->c:Ll5/w;

    iget-object p2, p0, Lv5/s;->a:Lcom/google/android/exoplayer2/Format;

    invoke-interface {p1, p2}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    return-void
.end method

.method public final c(Ld7/x;)V
    .registers 15

    iget-object v0, p0, Lv5/s;->b:Ld7/g0;

    invoke-static {v0}, Ld7/a;->e(Ljava/lang/Object;)V

    sget v0, Ld7/j0;->a:I

    iget-object v1, p0, Lv5/s;->b:Ld7/g0;

    monitor-enter v1

    :try_start_a
    iget-wide v2, v1, Ld7/g0;->c:J

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v2, v4

    if-eqz v0, :cond_1d

    iget-wide v6, v1, Ld7/g0;->b:J

    add-long/2addr v2, v6

    :goto_18
    move-wide v7, v2

    goto :goto_22

    :catchall_1a
    move-exception v0

    move-object p1, v0

    goto :goto_5e

    :cond_1d
    invoke-virtual {v1}, Ld7/g0;->c()J

    move-result-wide v2
    :try_end_21
    .catchall {:try_start_a .. :try_end_21} :catchall_1a

    goto :goto_18

    :goto_22
    monitor-exit v1

    iget-object v0, p0, Lv5/s;->b:Ld7/g0;

    invoke-virtual {v0}, Ld7/g0;->d()J

    move-result-wide v0

    cmp-long v2, v7, v4

    if-eqz v2, :cond_5d

    cmp-long v2, v0, v4

    if-nez v2, :cond_32

    goto :goto_5d

    :cond_32
    iget-object v2, p0, Lv5/s;->a:Lcom/google/android/exoplayer2/Format;

    iget-wide v3, v2, Lcom/google/android/exoplayer2/Format;->p:J

    cmp-long v5, v0, v3

    if-eqz v5, :cond_4c

    invoke-virtual {v2}, Lcom/google/android/exoplayer2/Format;->a()Lcom/google/android/exoplayer2/Format$b;

    move-result-object v2

    iput-wide v0, v2, Lcom/google/android/exoplayer2/Format$b;->o:J

    new-instance v0, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v0, v2}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    iput-object v0, p0, Lv5/s;->a:Lcom/google/android/exoplayer2/Format;

    iget-object v1, p0, Lv5/s;->c:Ll5/w;

    invoke-interface {v1, v0}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    :cond_4c
    invoke-virtual {p1}, Ld7/x;->a()I

    move-result v10

    iget-object v0, p0, Lv5/s;->c:Ll5/w;

    invoke-interface {v0, v10, p1}, Ll5/w;->a(ILd7/x;)V

    iget-object v6, p0, Lv5/s;->c:Ll5/w;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v9, 0x1

    invoke-interface/range {v6 .. v12}, Ll5/w;->d(JIIILl5/w$a;)V

    :cond_5d
    :goto_5d
    return-void

    :goto_5e
    :try_start_5e
    monitor-exit v1
    :try_end_5f
    .catchall {:try_start_5e .. :try_end_5f} :catchall_1a

    throw p1
.end method
