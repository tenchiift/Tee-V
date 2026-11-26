###### Class com.applovin.shadow.okio.SegmentPool (com.applovin.shadow.okio.SegmentPool)
.class public final Lcom/applovin/shadow/okio/SegmentPool;
.super Ljava/lang/Object;


# static fields
.field private static final HASH_BUCKET_COUNT:I

.field public static final INSTANCE:Lcom/applovin/shadow/okio/SegmentPool;

.field private static final LOCK:Lcom/applovin/shadow/okio/Segment;

.field private static final MAX_SIZE:I

.field private static final hashBuckets:[Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lcom/applovin/shadow/okio/Segment;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lcom/applovin/shadow/okio/SegmentPool;

    invoke-direct {v0}, Lcom/applovin/shadow/okio/SegmentPool;-><init>()V

    sput-object v0, Lcom/applovin/shadow/okio/SegmentPool;->INSTANCE:Lcom/applovin/shadow/okio/SegmentPool;

    const/high16 v0, 0x10000

    sput v0, Lcom/applovin/shadow/okio/SegmentPool;->MAX_SIZE:I

    new-instance v1, Lcom/applovin/shadow/okio/Segment;

    const/4 v0, 0x0

    new-array v2, v0, [B

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v6}, Lcom/applovin/shadow/okio/Segment;-><init>([BIIZZ)V

    sput-object v1, Lcom/applovin/shadow/okio/SegmentPool;->LOCK:Lcom/applovin/shadow/okio/Segment;

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result v1

    sput v1, Lcom/applovin/shadow/okio/SegmentPool;->HASH_BUCKET_COUNT:I

    new-array v2, v1, [Ljava/util/concurrent/atomic/AtomicReference;

    :goto_2d
    if-ge v0, v1, :cond_39

    new-instance v3, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v3}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2d

    :cond_39
    sput-object v2, Lcom/applovin/shadow/okio/SegmentPool;->hashBuckets:[Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final firstRef()Ljava/util/concurrent/atomic/AtomicReference;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lcom/applovin/shadow/okio/Segment;",
            ">;"
        }
    .end annotation

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v0

    sget v2, Lcom/applovin/shadow/okio/SegmentPool;->HASH_BUCKET_COUNT:I

    int-to-long v2, v2

    const-wide/16 v4, 0x1

    sub-long/2addr v2, v4

    and-long/2addr v0, v2

    long-to-int v1, v0

    sget-object v0, Lcom/applovin/shadow/okio/SegmentPool;->hashBuckets:[Ljava/util/concurrent/atomic/AtomicReference;

    aget-object v0, v0, v1

    return-object v0
.end method

.method public static final recycle(Lcom/applovin/shadow/okio/Segment;)V
    .registers 6

    iget-object v0, p0, Lcom/applovin/shadow/okio/Segment;->next:Lcom/applovin/shadow/okio/Segment;

    if-nez v0, :cond_39

    iget-object v0, p0, Lcom/applovin/shadow/okio/Segment;->prev:Lcom/applovin/shadow/okio/Segment;

    if-nez v0, :cond_39

    iget-boolean v0, p0, Lcom/applovin/shadow/okio/Segment;->shared:Z

    if-eqz v0, :cond_d

    goto :goto_1d

    :cond_d
    sget-object v0, Lcom/applovin/shadow/okio/SegmentPool;->INSTANCE:Lcom/applovin/shadow/okio/SegmentPool;

    invoke-direct {v0}, Lcom/applovin/shadow/okio/SegmentPool;->firstRef()Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object v0

    sget-object v1, Lcom/applovin/shadow/okio/SegmentPool;->LOCK:Lcom/applovin/shadow/okio/Segment;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/applovin/shadow/okio/Segment;

    if-ne v2, v1, :cond_1e

    :goto_1d
    return-void

    :cond_1e
    const/4 v1, 0x0

    if-eqz v2, :cond_24

    iget v3, v2, Lcom/applovin/shadow/okio/Segment;->limit:I

    goto :goto_25

    :cond_24
    const/4 v3, 0x0

    :goto_25
    sget v4, Lcom/applovin/shadow/okio/SegmentPool;->MAX_SIZE:I

    if-lt v3, v4, :cond_2d

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    return-void

    :cond_2d
    iput-object v2, p0, Lcom/applovin/shadow/okio/Segment;->next:Lcom/applovin/shadow/okio/Segment;

    iput v1, p0, Lcom/applovin/shadow/okio/Segment;->pos:I

    add-int/lit16 v3, v3, 0x2000

    iput v3, p0, Lcom/applovin/shadow/okio/Segment;->limit:I

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    return-void

    :cond_39
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Failed requirement."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final take()Lcom/applovin/shadow/okio/Segment;
    .registers 4

    sget-object v0, Lcom/applovin/shadow/okio/SegmentPool;->INSTANCE:Lcom/applovin/shadow/okio/SegmentPool;

    invoke-direct {v0}, Lcom/applovin/shadow/okio/SegmentPool;->firstRef()Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object v0

    sget-object v1, Lcom/applovin/shadow/okio/SegmentPool;->LOCK:Lcom/applovin/shadow/okio/Segment;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/applovin/shadow/okio/Segment;

    if-ne v2, v1, :cond_16

    new-instance v0, Lcom/applovin/shadow/okio/Segment;

    invoke-direct {v0}, Lcom/applovin/shadow/okio/Segment;-><init>()V

    return-object v0

    :cond_16
    const/4 v1, 0x0

    if-nez v2, :cond_22

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    new-instance v0, Lcom/applovin/shadow/okio/Segment;

    invoke-direct {v0}, Lcom/applovin/shadow/okio/Segment;-><init>()V

    return-object v0

    :cond_22
    iget-object v3, v2, Lcom/applovin/shadow/okio/Segment;->next:Lcom/applovin/shadow/okio/Segment;

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    iput-object v1, v2, Lcom/applovin/shadow/okio/Segment;->next:Lcom/applovin/shadow/okio/Segment;

    const/4 v0, 0x0

    iput v0, v2, Lcom/applovin/shadow/okio/Segment;->limit:I

    return-object v2
.end method


# virtual methods
.method public final getByteCount()I
    .registers 2

    invoke-direct {p0}, Lcom/applovin/shadow/okio/SegmentPool;->firstRef()Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/applovin/shadow/okio/Segment;

    if-nez v0, :cond_e

    const/4 v0, 0x0

    return v0

    :cond_e
    iget v0, v0, Lcom/applovin/shadow/okio/Segment;->limit:I

    return v0
.end method

.method public final getMAX_SIZE()I
    .registers 2

    sget v0, Lcom/applovin/shadow/okio/SegmentPool;->MAX_SIZE:I

    return v0
.end method
