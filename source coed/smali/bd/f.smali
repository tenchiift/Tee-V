###### Class bd.f (bd.f)
.class public final Lbd/f;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lbd/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lbd/l<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public static final b:I

.field public static final c:I

.field public static final d:Led/z;

.field public static final e:Led/z;

.field public static final f:Led/z;

.field public static final g:Led/z;

.field public static final h:Led/z;

.field public static final i:Led/z;

.field public static final j:Led/z;

.field public static final k:Led/z;

.field public static final l:Led/z;

.field public static final m:Led/z;

.field public static final n:Led/z;

.field public static final o:Led/z;

.field public static final p:Led/z;

.field public static final q:Led/z;

.field public static final r:Led/z;

.field public static final s:Led/z;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Lbd/l;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-wide/16 v1, -0x1

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lbd/l;-><init>(JLbd/l;Lbd/b;I)V

    sput-object v0, Lbd/f;->a:Lbd/l;

    const/16 v0, 0x20

    const/16 v1, 0xc

    const-string v2, "kotlinx.coroutines.bufferedChannel.segmentSize"

    invoke-static {v0, v1, v2}, Lcom/google/android/gms/common/api/internal/n;->i(IILjava/lang/String;)I

    move-result v0

    sput v0, Lbd/f;->b:I

    const-string v0, "kotlinx.coroutines.bufferedChannel.expandBufferCompletionWaitIterations"

    const/16 v2, 0x2710

    invoke-static {v2, v1, v0}, Lcom/google/android/gms/common/api/internal/n;->i(IILjava/lang/String;)I

    move-result v0

    sput v0, Lbd/f;->c:I

    new-instance v0, Led/z;

    const-string v1, "BUFFERED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lbd/f;->d:Led/z;

    new-instance v0, Led/z;

    const-string v1, "SHOULD_BUFFER"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lbd/f;->e:Led/z;

    new-instance v0, Led/z;

    const-string v1, "S_RESUMING_BY_RCV"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lbd/f;->f:Led/z;

    new-instance v0, Led/z;

    const-string v1, "RESUMING_BY_EB"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lbd/f;->g:Led/z;

    new-instance v0, Led/z;

    const-string v1, "POISONED"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lbd/f;->h:Led/z;

    new-instance v0, Led/z;

    const-string v1, "DONE_RCV"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lbd/f;->i:Led/z;

    new-instance v0, Led/z;

    const-string v1, "INTERRUPTED_SEND"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lbd/f;->j:Led/z;

    new-instance v0, Led/z;

    const-string v1, "INTERRUPTED_RCV"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lbd/f;->k:Led/z;

    new-instance v0, Led/z;

    const-string v1, "CHANNEL_CLOSED"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lbd/f;->l:Led/z;

    new-instance v0, Led/z;

    const-string v1, "SUSPEND"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lbd/f;->m:Led/z;

    new-instance v0, Led/z;

    const-string v1, "SUSPEND_NO_WAITER"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lbd/f;->n:Led/z;

    new-instance v0, Led/z;

    const-string v1, "FAILED"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lbd/f;->o:Led/z;

    new-instance v0, Led/z;

    const-string v1, "NO_RECEIVE_RESULT"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lbd/f;->p:Led/z;

    new-instance v0, Led/z;

    const-string v1, "CLOSE_HANDLER_CLOSED"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lbd/f;->q:Led/z;

    new-instance v0, Led/z;

    const-string v1, "CLOSE_HANDLER_INVOKED"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lbd/f;->r:Led/z;

    new-instance v0, Led/z;

    const-string v1, "NO_CLOSE_CAUSE"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lbd/f;->s:Led/z;

    return-void
.end method

.method public static final a(Lzc/h;Ljava/lang/Object;Led/s;)Z
    .registers 3

    invoke-interface {p0, p2, p1}, Lzc/h;->l(Lpc/l;Ljava/lang/Object;)Led/z;

    move-result-object p1

    if-eqz p1, :cond_b

    invoke-interface {p0, p1}, Lzc/h;->o(Ljava/lang/Object;)V

    const/4 p0, 0x1

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method
