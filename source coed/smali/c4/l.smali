###### Class c4.l (c4.l)
.class public final Lc4/l;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lc4/k;

.field public final b:Lc4/m;

.field public final c:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lc4/j;",
            ">;"
        }
    .end annotation
.end field

.field public final d:[[Lcom/google/android/exoplayer/MediaFormat;

.field public final e:[I

.field public f:Z

.field public g:I

.field public h:I


# direct methods
.method public constructor <init>(II)V
    .registers 11
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "HandlerLeak"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "ExoPlayerImpl"

    const-string v1, "Init ExoPlayerLib/1.5.16"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lc4/l;->f:Z

    const/4 v0, 0x1

    iput v0, p0, Lc4/l;->g:I

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lc4/l;->c:Ljava/util/concurrent/CopyOnWriteArraySet;

    const/4 v0, 0x4

    new-array v1, v0, [[Lcom/google/android/exoplayer/MediaFormat;

    iput-object v1, p0, Lc4/l;->d:[[Lcom/google/android/exoplayer/MediaFormat;

    new-array v5, v0, [I

    iput-object v5, p0, Lc4/l;->e:[I

    new-instance v3, Lc4/k;

    invoke-direct {v3, p0}, Lc4/k;-><init>(Lc4/l;)V

    iput-object v3, p0, Lc4/l;->a:Lc4/k;

    new-instance v2, Lc4/m;

    iget-boolean v4, p0, Lc4/l;->f:Z

    move v6, p1

    move v7, p2

    invoke-direct/range {v2 .. v7}, Lc4/m;-><init>(Lc4/k;Z[III)V

    iput-object v2, p0, Lc4/l;->b:Lc4/m;

    return-void
.end method


# virtual methods
.method public final a(Lc4/i;Ljava/lang/Object;)V
    .registers 6

    iget-object v0, p0, Lc4/l;->b:Lc4/m;

    iget v1, v0, Lc4/m;->r:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, v0, Lc4/m;->r:I

    iget-object v0, v0, Lc4/m;->a:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-static {p1, p2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    const/16 p2, 0x9

    invoke-virtual {v0, p2, v2, v1, p1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
