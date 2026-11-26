###### Class zc.h1 (zc.h1)
.class public final Lzc/h1;
.super Lzc/l1;


# static fields
.field public static final synthetic f:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;


# instance fields
.field private volatile synthetic _invoked$volatile:I

.field public final e:Lzc/f1;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-class v0, Lzc/h1;

    const-string v1, "_invoked$volatile"

    invoke-static {v0, v1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    move-result-object v0

    sput-object v0, Lzc/h1;->f:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    return-void
.end method

.method public constructor <init>(Lzc/f1;)V
    .registers 2

    invoke-direct {p0}, Lzc/l1;-><init>()V

    iput-object p1, p0, Lzc/h1;->e:Lzc/f1;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Throwable;)V
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    sget-object v2, Lzc/h1;->f:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v2, p0, v0, v1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lzc/h1;->e:Lzc/f1;

    invoke-interface {v0, p1}, Lzc/f1;->a(Ljava/lang/Throwable;)V

    :cond_f
    return-void
.end method
