###### Class com.ctc.wstx.util.InternCache (com.ctc.wstx.util.InternCache)
.class public final Lcom/ctc/wstx/util/InternCache;
.super Ljava/util/LinkedHashMap;


# static fields
.field private static final DEFAULT_SIZE:I = 0x40

.field private static final MAX_SIZE:I = 0x294

.field private static final sInstance:Lcom/ctc/wstx/util/InternCache;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/util/InternCache;

    invoke-direct {v0}, Lcom/ctc/wstx/util/InternCache;-><init>()V

    sput-object v0, Lcom/ctc/wstx/util/InternCache;->sInstance:Lcom/ctc/wstx/util/InternCache;

    return-void
.end method

.method private constructor <init>()V
    .registers 4

    const v0, 0x3f2aa64c    # 0.6666f

    const/4 v1, 0x0

    const/16 v2, 0x40

    invoke-direct {p0, v2, v0, v1}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    return-void
.end method

.method public static getInstance()Lcom/ctc/wstx/util/InternCache;
    .registers 1

    sget-object v0, Lcom/ctc/wstx/util/InternCache;->sInstance:Lcom/ctc/wstx/util/InternCache;

    return-object v0
.end method


# virtual methods
.method public intern(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    monitor-enter p0

    :try_start_1
    invoke-virtual {p0, p1}, Ljava/util/AbstractMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    monitor-exit p0
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_18

    if-nez v0, :cond_17

    invoke-virtual {p1}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object p1

    monitor-enter p0

    :try_start_f
    invoke-virtual {p0, p1, p1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit p0

    return-object p1

    :catchall_14
    move-exception p1

    monitor-exit p0
    :try_end_16
    .catchall {:try_start_f .. :try_end_16} :catchall_14

    throw p1

    :cond_17
    return-object v0

    :catchall_18
    move-exception p1

    :try_start_19
    monitor-exit p0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_18

    throw p1
.end method

.method public removeEldestEntry(Ljava/util/Map$Entry;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    invoke-virtual {p0}, Ljava/util/AbstractMap;->size()I

    move-result p1

    const/16 v0, 0x294

    if-le p1, v0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method
