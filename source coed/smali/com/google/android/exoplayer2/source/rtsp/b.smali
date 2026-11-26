###### Class com.google.android.exoplayer2.source.rtsp.b (com.google.android.exoplayer2.source.rtsp.b)
.class public final Lcom/google/android/exoplayer2/source/rtsp/b;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/x$d;


# instance fields
.field public final a:I

.field public final b:Ln6/h;

.field public final c:Lc5/p;

.field public final d:Ll5/j;

.field public final e:Landroid/os/Handler;

.field public final f:Lcom/google/android/exoplayer2/source/rtsp/a$a;

.field public g:Ln6/b;

.field public volatile h:Z

.field public volatile i:J

.field public volatile j:J


# direct methods
.method public constructor <init>(ILn6/h;Lc5/p;Ll5/j;Lcom/google/android/exoplayer2/source/rtsp/a$a;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/android/exoplayer2/source/rtsp/b;->a:I

    iput-object p2, p0, Lcom/google/android/exoplayer2/source/rtsp/b;->b:Ln6/h;

    iput-object p3, p0, Lcom/google/android/exoplayer2/source/rtsp/b;->c:Lc5/p;

    iput-object p4, p0, Lcom/google/android/exoplayer2/source/rtsp/b;->d:Ll5/j;

    const/4 p1, 0x0

    invoke-static {p1}, Ld7/j0;->n(Landroid/os/Handler$Callback;)Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/b;->e:Landroid/os/Handler;

    iput-object p5, p0, Lcom/google/android/exoplayer2/source/rtsp/b;->f:Lcom/google/android/exoplayer2/source/rtsp/a$a;

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Lcom/google/android/exoplayer2/source/rtsp/b;->i:J

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v1, 0x0

    :try_start_1
    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/b;->f:Lcom/google/android/exoplayer2/source/rtsp/a$a;

    iget v2, p0, Lcom/google/android/exoplayer2/source/rtsp/b;->a:I

    invoke-interface {v0, v2}, Lcom/google/android/exoplayer2/source/rtsp/a$a;->a(I)Lcom/google/android/exoplayer2/source/rtsp/a;

    move-result-object v4
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_63

    :try_start_9
    invoke-interface {v4}, Lcom/google/android/exoplayer2/source/rtsp/a;->a()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/rtsp/b;->e:Landroid/os/Handler;

    new-instance v2, Lcom/applovin/impl/mediation/x;

    const/4 v3, 0x2

    invoke-direct {v2, p0, v0, v4, v3}, Lcom/applovin/impl/mediation/x;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    new-instance v3, Ll5/e;

    const-wide/16 v5, 0x0

    const-wide/16 v7, -0x1

    invoke-direct/range {v3 .. v8}, Ll5/e;-><init>(Lc7/g;JJ)V

    new-instance v0, Ln6/b;

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/rtsp/b;->b:Ln6/h;

    iget-object v1, v1, Ln6/h;->a:Ln6/f;

    iget v2, p0, Lcom/google/android/exoplayer2/source/rtsp/b;->a:I

    invoke-direct {v0, v1, v2}, Ln6/b;-><init>(Ln6/f;I)V

    iput-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/b;->g:Ln6/b;

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/rtsp/b;->d:Ll5/j;

    invoke-virtual {v0, v1}, Ln6/b;->e(Ll5/j;)V

    :cond_33
    iget-boolean v0, p0, Lcom/google/android/exoplayer2/source/rtsp/b;->h:Z

    if-nez v0, :cond_5f

    iget-wide v0, p0, Lcom/google/android/exoplayer2/source/rtsp/b;->i:J

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v2, v0, v5

    if-eqz v2, :cond_51

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/b;->g:Ln6/b;

    iget-wide v1, p0, Lcom/google/android/exoplayer2/source/rtsp/b;->j:J

    iget-wide v7, p0, Lcom/google/android/exoplayer2/source/rtsp/b;->i:J

    invoke-virtual {v0, v1, v2, v7, v8}, Ln6/b;->b(JJ)V

    iput-wide v5, p0, Lcom/google/android/exoplayer2/source/rtsp/b;->i:J

    goto :goto_51

    :catchall_4e
    move-exception v0

    move-object v1, v4

    goto :goto_64

    :cond_51
    :goto_51
    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/b;->g:Ln6/b;

    new-instance v1, Ll5/t;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v0, v3, v1}, Ln6/b;->i(Ll5/i;Ll5/t;)I

    move-result v0
    :try_end_5c
    .catchall {:try_start_9 .. :try_end_5c} :catchall_4e

    const/4 v1, -0x1

    if-ne v0, v1, :cond_33

    :cond_5f
    invoke-static {v4}, Ld7/j0;->h(Lc7/i;)V

    return-void

    :catchall_63
    move-exception v0

    :goto_64
    invoke-static {v1}, Ld7/j0;->h(Lc7/i;)V

    throw v0
.end method

.method public final b()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/exoplayer2/source/rtsp/b;->h:Z

    return-void
.end method
