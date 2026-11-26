###### Class com.google.android.exoplayer2.source.rtsp.d (com.google.android.exoplayer2.source.rtsp.d)
.class public final Lcom/google/android/exoplayer2/source/rtsp/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field public final a:Lcom/google/android/exoplayer2/source/rtsp/f$a;

.field public final b:Lcom/google/android/exoplayer2/source/rtsp/f$a;

.field public final c:Landroid/net/Uri;

.field public final d:Lcom/google/android/exoplayer2/source/rtsp/h$a;

.field public final e:Ljava/lang/String;

.field public final f:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/google/android/exoplayer2/source/rtsp/f$b;",
            ">;"
        }
    .end annotation
.end field

.field public final g:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ln6/i;",
            ">;"
        }
    .end annotation
.end field

.field public final h:Lcom/google/android/exoplayer2/source/rtsp/d$c;

.field public i:Lcom/google/android/exoplayer2/source/rtsp/g;

.field public j:Ljava/lang/String;

.field public k:Lcom/google/android/exoplayer2/source/rtsp/d$a;

.field public l:Lcom/google/android/exoplayer2/source/rtsp/c;

.field public m:Z

.field public n:Z

.field public o:J


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/rtsp/f$a;Lcom/google/android/exoplayer2/source/rtsp/f$a;Ljava/lang/String;Landroid/net/Uri;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->a:Lcom/google/android/exoplayer2/source/rtsp/f$a;

    iput-object p2, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->b:Lcom/google/android/exoplayer2/source/rtsp/f$a;

    sget-object p1, Lcom/google/android/exoplayer2/source/rtsp/h;->a:Ljava/util/regex/Pattern;

    invoke-virtual {p4}, Landroid/net/Uri;->getUserInfo()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    if-nez p1, :cond_12

    move-object p1, p4

    goto :goto_37

    :cond_12
    invoke-virtual {p4}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "@"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    invoke-static {v1}, Ld7/a;->b(Z)V

    sget v1, Ld7/j0;->a:I

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    aget-object p1, p1, p2

    invoke-virtual {p4}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/Uri$Builder;->encodedAuthority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p1

    :goto_37
    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->c:Landroid/net/Uri;

    invoke-virtual {p4}, Landroid/net/Uri;->getUserInfo()Ljava/lang/String;

    move-result-object p1

    const/4 p4, 0x0

    if-nez p1, :cond_41

    goto :goto_5a

    :cond_41
    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5a

    sget p4, Ld7/j0;->a:I

    const/4 p4, 0x2

    invoke-virtual {p1, v0, p4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    new-instance p4, Lcom/google/android/exoplayer2/source/rtsp/h$a;

    const/4 v0, 0x0

    aget-object v0, p1, v0

    aget-object p1, p1, p2

    invoke-direct {p4, v0, p1}, Lcom/google/android/exoplayer2/source/rtsp/h$a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5a
    :goto_5a
    iput-object p4, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->d:Lcom/google/android/exoplayer2/source/rtsp/h$a;

    iput-object p3, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->e:Ljava/lang/String;

    new-instance p1, Ljava/util/ArrayDeque;

    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->f:Ljava/util/ArrayDeque;

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->g:Landroid/util/SparseArray;

    new-instance p1, Lcom/google/android/exoplayer2/source/rtsp/d$c;

    invoke-direct {p1, p0}, Lcom/google/android/exoplayer2/source/rtsp/d$c;-><init>(Lcom/google/android/exoplayer2/source/rtsp/d;)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->h:Lcom/google/android/exoplayer2/source/rtsp/d$c;

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->o:J

    new-instance p1, Lcom/google/android/exoplayer2/source/rtsp/g;

    new-instance p2, Lcom/google/android/exoplayer2/source/rtsp/d$b;

    invoke-direct {p2, p0}, Lcom/google/android/exoplayer2/source/rtsp/d$b;-><init>(Lcom/google/android/exoplayer2/source/rtsp/d;)V

    invoke-direct {p1, p2}, Lcom/google/android/exoplayer2/source/rtsp/g;-><init>(Lcom/google/android/exoplayer2/source/rtsp/d$b;)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->i:Lcom/google/android/exoplayer2/source/rtsp/g;

    return-void
.end method

.method public static a(Lcom/google/android/exoplayer2/source/rtsp/d;Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$a;)V
    .registers 4

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->m:Z

    if-eqz v0, :cond_b

    iget-object p0, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->b:Lcom/google/android/exoplayer2/source/rtsp/f$a;

    iget-object p0, p0, Lcom/google/android/exoplayer2/source/rtsp/f$a;->a:Lcom/google/android/exoplayer2/source/rtsp/f;

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->l:Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$a;

    return-void

    :cond_b
    iget-object p0, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->a:Lcom/google/android/exoplayer2/source/rtsp/f$a;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    sget v1, Lp9/f;->a:I

    if-nez v0, :cond_17

    const-string v0, ""

    :cond_17
    invoke-virtual {p0, v0, p1}, Lcom/google/android/exoplayer2/source/rtsp/f$a;->f(Ljava/lang/String;Ljava/io/IOException;)V

    return-void
.end method

.method public static d(Landroid/net/Uri;)Ljava/net/Socket;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    invoke-static {v0}, Ld7/a;->b(Z)V

    invoke-virtual {p0}, Landroid/net/Uri;->getPort()I

    move-result v0

    if-lez v0, :cond_17

    invoke-virtual {p0}, Landroid/net/Uri;->getPort()I

    move-result v0

    goto :goto_19

    :cond_17
    const/16 v0, 0x22a

    :goto_19
    invoke-static {}, Ljavax/net/SocketFactory;->getDefault()Ljavax/net/SocketFactory;

    move-result-object v1

    invoke-virtual {p0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1, p0, v0}, Ljavax/net/SocketFactory;->createSocket(Ljava/lang/String;I)Ljava/net/Socket;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final b()V
    .registers 8

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->f:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/exoplayer2/source/rtsp/f$b;

    if-nez v0, :cond_16

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->b:Lcom/google/android/exoplayer2/source/rtsp/f$a;

    iget-object v0, v0, Lcom/google/android/exoplayer2/source/rtsp/f$a;->a:Lcom/google/android/exoplayer2/source/rtsp/f;

    iget-object v0, v0, Lcom/google/android/exoplayer2/source/rtsp/f;->d:Lcom/google/android/exoplayer2/source/rtsp/d;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/google/android/exoplayer2/source/rtsp/d;->h(J)V

    return-void

    :cond_16
    iget-object v1, v0, Lcom/google/android/exoplayer2/source/rtsp/f$b;->b:Lcom/google/android/exoplayer2/source/rtsp/b;

    iget-object v1, v1, Lcom/google/android/exoplayer2/source/rtsp/b;->b:Ln6/h;

    iget-object v1, v1, Ln6/h;->b:Landroid/net/Uri;

    iget-object v2, v0, Lcom/google/android/exoplayer2/source/rtsp/f$b;->c:Ljava/lang/String;

    invoke-static {v2}, Ld7/a;->e(Ljava/lang/Object;)V

    iget-object v0, v0, Lcom/google/android/exoplayer2/source/rtsp/f$b;->c:Ljava/lang/String;

    iget-object v2, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->j:Ljava/lang/String;

    iget-object v3, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->h:Lcom/google/android/exoplayer2/source/rtsp/d$c;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v4, "Transport"

    invoke-static {v4, v0}, La4/b;->f(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v4, v5, v6

    const/4 v4, 0x1

    aput-object v0, v5, v4

    invoke-static {v4, v5}, Lq9/m0;->r(I[Ljava/lang/Object;)Lq9/m0;

    move-result-object v0

    const/16 v4, 0xa

    invoke-virtual {v3, v4, v2, v0, v1}, Lcom/google/android/exoplayer2/source/rtsp/d$c;->a(ILjava/lang/String;Ljava/util/Map;Landroid/net/Uri;)Ln6/i;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/google/android/exoplayer2/source/rtsp/d$c;->c(Ln6/i;)V

    return-void
.end method

.method public final close()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->k:Lcom/google/android/exoplayer2/source/rtsp/d$a;

    if-eqz v0, :cond_21

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/source/rtsp/d$a;->close()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->k:Lcom/google/android/exoplayer2/source/rtsp/d$a;

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->j:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->h:Lcom/google/android/exoplayer2/source/rtsp/d$c;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v2, 0xc

    sget-object v3, Lq9/m0;->g:Lq9/m0;

    iget-object v4, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->c:Landroid/net/Uri;

    invoke-virtual {v1, v2, v0, v3, v4}, Lcom/google/android/exoplayer2/source/rtsp/d$c;->a(ILjava/lang/String;Ljava/util/Map;Landroid/net/Uri;)Ln6/i;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/google/android/exoplayer2/source/rtsp/d$c;->c(Ln6/i;)V

    :cond_21
    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->i:Lcom/google/android/exoplayer2/source/rtsp/g;

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/source/rtsp/g;->close()V

    return-void
.end method

.method public final h(J)V
    .registers 8

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->j:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->h:Lcom/google/android/exoplayer2/source/rtsp/d$c;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Ln6/j;->c:Ln6/j;

    long-to-double p1, p1

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr p1, v2

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    const/4 p2, 0x1

    new-array v2, p2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    sget p1, Ld7/j0;->a:I

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "npt=%.3f-"

    invoke-static {p1, v4, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const-string v4, "Range"

    aput-object v4, v2, v3

    aput-object p1, v2, p2

    invoke-static {p2, v2}, Lq9/m0;->r(I[Ljava/lang/Object;)Lq9/m0;

    move-result-object p1

    const/4 p2, 0x6

    iget-object v2, p0, Lcom/google/android/exoplayer2/source/rtsp/d;->c:Landroid/net/Uri;

    invoke-virtual {v1, p2, v0, p1, v2}, Lcom/google/android/exoplayer2/source/rtsp/d$c;->a(ILjava/lang/String;Ljava/util/Map;Landroid/net/Uri;)Ln6/i;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/google/android/exoplayer2/source/rtsp/d$c;->c(Ln6/i;)V

    return-void
.end method

###### Class com.google.android.exoplayer2.source.rtsp.d.a (com.google.android.exoplayer2.source.rtsp.d$a)
.class public final Lcom/google/android/exoplayer2/source/rtsp/d$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/os/Handler;

.field public b:Z

.field public final synthetic c:Lcom/google/android/exoplayer2/source/rtsp/d;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/rtsp/d;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/d$a;->c:Lcom/google/android/exoplayer2/source/rtsp/d;

    const/4 p1, 0x0

    invoke-static {p1}, Ld7/j0;->n(Landroid/os/Handler$Callback;)Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/d$a;->a:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final close()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/exoplayer2/source/rtsp/d$a;->b:Z

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/d$a;->a:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final run()V
    .registers 6

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/d$a;->c:Lcom/google/android/exoplayer2/source/rtsp/d;

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/rtsp/d;->h:Lcom/google/android/exoplayer2/source/rtsp/d$c;

    iget-object v2, v0, Lcom/google/android/exoplayer2/source/rtsp/d;->c:Landroid/net/Uri;

    iget-object v0, v0, Lcom/google/android/exoplayer2/source/rtsp/d;->j:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v3, 0x4

    sget-object v4, Lq9/m0;->g:Lq9/m0;

    invoke-virtual {v1, v3, v0, v4, v2}, Lcom/google/android/exoplayer2/source/rtsp/d$c;->a(ILjava/lang/String;Ljava/util/Map;Landroid/net/Uri;)Ln6/i;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/google/android/exoplayer2/source/rtsp/d$c;->c(Ln6/i;)V

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/d$a;->a:Landroid/os/Handler;

    const-wide/16 v1, 0x7530

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

###### Class com.google.android.exoplayer2.source.rtsp.d.b (com.google.android.exoplayer2.source.rtsp.d$b)
.class public final Lcom/google/android/exoplayer2/source/rtsp/d$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field public final a:Landroid/os/Handler;

.field public final synthetic b:Lcom/google/android/exoplayer2/source/rtsp/d;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/rtsp/d;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/d$b;->b:Lcom/google/android/exoplayer2/source/rtsp/d;

    const/4 p1, 0x0

    invoke-static {p1}, Ld7/j0;->n(Landroid/os/Handler$Callback;)Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/d$b;->a:Landroid/os/Handler;

    return-void
.end method

###### Class com.google.android.exoplayer2.source.rtsp.d.c (com.google.android.exoplayer2.source.rtsp.d$c)
.class public final Lcom/google/android/exoplayer2/source/rtsp/d$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation


# instance fields
.field public a:I

.field public b:Ln6/i;

.field public final synthetic c:Lcom/google/android/exoplayer2/source/rtsp/d;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/rtsp/d;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/d$c;->c:Lcom/google/android/exoplayer2/source/rtsp/d;

    return-void
.end method


# virtual methods
.method public final a(ILjava/lang/String;Ljava/util/Map;Landroid/net/Uri;)Ln6/i;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/net/Uri;",
            ")",
            "Ln6/i;"
        }
    .end annotation

    new-instance v0, Lcom/google/android/exoplayer2/source/rtsp/e$a;

    invoke-direct {v0}, Lcom/google/android/exoplayer2/source/rtsp/e$a;-><init>()V

    iget v1, p0, Lcom/google/android/exoplayer2/source/rtsp/d$c;->a:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/google/android/exoplayer2/source/rtsp/d$c;->a:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "CSeq"

    invoke-virtual {v0, v2, v1}, Lcom/google/android/exoplayer2/source/rtsp/e$a;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/rtsp/d$c;->c:Lcom/google/android/exoplayer2/source/rtsp/d;

    iget-object v2, v1, Lcom/google/android/exoplayer2/source/rtsp/d;->d:Lcom/google/android/exoplayer2/source/rtsp/h$a;

    iget-object v3, v1, Lcom/google/android/exoplayer2/source/rtsp/d;->e:Ljava/lang/String;

    const-string v4, "User-Agent"

    invoke-virtual {v0, v4, v3}, Lcom/google/android/exoplayer2/source/rtsp/e$a;->a(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_26

    const-string v3, "Session"

    invoke-virtual {v0, v3, p2}, Lcom/google/android/exoplayer2/source/rtsp/e$a;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_26
    iget-object p2, v1, Lcom/google/android/exoplayer2/source/rtsp/d;->l:Lcom/google/android/exoplayer2/source/rtsp/c;

    if-eqz p2, :cond_42

    invoke-static {v2}, Ld7/a;->e(Ljava/lang/Object;)V

    :try_start_2d
    const-string p2, "Authorization"

    iget-object v3, v1, Lcom/google/android/exoplayer2/source/rtsp/d;->l:Lcom/google/android/exoplayer2/source/rtsp/c;

    invoke-virtual {v3, v2, p4, p1}, Lcom/google/android/exoplayer2/source/rtsp/c;->a(Lcom/google/android/exoplayer2/source/rtsp/h$a;Landroid/net/Uri;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p2, v2}, Lcom/google/android/exoplayer2/source/rtsp/e$a;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_38
    .catch Lc5/c1; {:try_start_2d .. :try_end_38} :catch_39

    goto :goto_42

    :catch_39
    move-exception p2

    new-instance v2, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$a;

    invoke-direct {v2, p2}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    invoke-static {v1, v2}, Lcom/google/android/exoplayer2/source/rtsp/d;->a(Lcom/google/android/exoplayer2/source/rtsp/d;Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$a;)V

    :cond_42
    :goto_42
    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_4a
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_66

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/Map$Entry;

    invoke-interface {p3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {p3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-virtual {v0, v1, p3}, Lcom/google/android/exoplayer2/source/rtsp/e$a;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4a

    :cond_66
    new-instance p2, Ln6/i;

    new-instance p3, Lcom/google/android/exoplayer2/source/rtsp/e;

    invoke-direct {p3, v0}, Lcom/google/android/exoplayer2/source/rtsp/e;-><init>(Lcom/google/android/exoplayer2/source/rtsp/e$a;)V

    invoke-direct {p2, p4, p1, p3}, Ln6/i;-><init>(Landroid/net/Uri;ILcom/google/android/exoplayer2/source/rtsp/e;)V

    return-object p2
.end method

.method public final b()V
    .registers 6

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/d$c;->b:Ln6/i;

    invoke-static {v0}, Ld7/a;->e(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/d$c;->b:Ln6/i;

    iget-object v0, v0, Ln6/i;->c:Lcom/google/android/exoplayer2/source/rtsp/e;

    iget-object v0, v0, Lcom/google/android/exoplayer2/source/rtsp/e;->a:Lq9/s;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iget-object v2, v0, Lq9/u;->d:Lq9/t;

    iget-object v3, v2, Lq9/t;->b:Lq9/v;

    if-nez v3, :cond_1c

    invoke-virtual {v2}, Lq9/t;->p()Lq9/m0$b;

    move-result-object v3

    iput-object v3, v2, Lq9/t;->b:Lq9/v;

    :cond_1c
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_20
    :goto_20
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "CSeq"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_20

    const-string v4, "User-Agent"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_20

    const-string v4, "Session"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_20

    const-string v4, "Authorization"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4d

    goto :goto_20

    :cond_4d
    invoke-virtual {v0, v3}, Lq9/s;->b(Ljava/lang/String;)Lq9/r;

    move-result-object v4

    invoke-static {v4}, Lq9/w;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_20

    :cond_5b
    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/d$c;->b:Ln6/i;

    iget v2, v0, Ln6/i;->b:I

    iget-object v3, p0, Lcom/google/android/exoplayer2/source/rtsp/d$c;->c:Lcom/google/android/exoplayer2/source/rtsp/d;

    iget-object v3, v3, Lcom/google/android/exoplayer2/source/rtsp/d;->j:Ljava/lang/String;

    iget-object v0, v0, Ln6/i;->a:Landroid/net/Uri;

    invoke-virtual {p0, v2, v3, v1, v0}, Lcom/google/android/exoplayer2/source/rtsp/d$c;->a(ILjava/lang/String;Ljava/util/Map;Landroid/net/Uri;)Ln6/i;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/google/android/exoplayer2/source/rtsp/d$c;->c(Ln6/i;)V

    return-void
.end method

.method public final c(Ln6/i;)V
    .registers 7

    iget-object v0, p1, Ln6/i;->c:Lcom/google/android/exoplayer2/source/rtsp/e;

    const-string v1, "CSeq"

    invoke-virtual {v0, v1}, Lcom/google/android/exoplayer2/source/rtsp/e;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/rtsp/d$c;->c:Lcom/google/android/exoplayer2/source/rtsp/d;

    iget-object v2, v1, Lcom/google/android/exoplayer2/source/rtsp/d;->g:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_1b

    const/4 v3, 0x1

    goto :goto_1c

    :cond_1b
    const/4 v3, 0x0

    :goto_1c
    invoke-static {v3}, Ld7/a;->d(Z)V

    invoke-virtual {v2, v0, p1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    iget-object v0, v1, Lcom/google/android/exoplayer2/source/rtsp/d;->i:Lcom/google/android/exoplayer2/source/rtsp/g;

    invoke-static {p1}, Lcom/google/android/exoplayer2/source/rtsp/h;->c(Ln6/i;)Lq9/l0;

    move-result-object v1

    iget-object v2, v0, Lcom/google/android/exoplayer2/source/rtsp/g;->d:Lcom/google/android/exoplayer2/source/rtsp/g$e;

    invoke-static {v2}, Ld7/a;->e(Ljava/lang/Object;)V

    iget-object v0, v0, Lcom/google/android/exoplayer2/source/rtsp/g;->d:Lcom/google/android/exoplayer2/source/rtsp/g$e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lcom/google/android/exoplayer2/source/rtsp/h;->h:Ljava/lang/String;

    new-instance v3, Lo7/t;

    invoke-direct {v3, v2}, Lo7/t;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Lo7/t;->b(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/google/android/exoplayer2/source/rtsp/g;->g:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    iget-object v3, v0, Lcom/google/android/exoplayer2/source/rtsp/g$e;->c:Landroid/os/Handler;

    new-instance v4, Lcom/applovin/impl/sdk/b0;

    invoke-direct {v4, v0, v2, v1}, Lcom/applovin/impl/sdk/b0;-><init>(Lcom/google/android/exoplayer2/source/rtsp/g$e;[BLq9/l0;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/d$c;->b:Ln6/i;

    return-void
.end method
