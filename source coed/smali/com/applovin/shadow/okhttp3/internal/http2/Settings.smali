###### Class com.applovin.shadow.okhttp3.internal.http2.Settings (com.applovin.shadow.okhttp3.internal.http2.Settings)
.class public final Lcom/applovin/shadow/okhttp3/internal/http2/Settings;
.super Ljava/lang/Object;


# static fields
.field public static final COUNT:I = 0xa

.field public static final Companion:Lcom/applovin/shadow/okhttp3/internal/http2/Settings$Companion;

.field public static final DEFAULT_INITIAL_WINDOW_SIZE:I = 0xffff

.field public static final ENABLE_PUSH:I = 0x2

.field public static final HEADER_TABLE_SIZE:I = 0x1

.field public static final INITIAL_WINDOW_SIZE:I = 0x7

.field public static final MAX_CONCURRENT_STREAMS:I = 0x4

.field public static final MAX_FRAME_SIZE:I = 0x5

.field public static final MAX_HEADER_LIST_SIZE:I = 0x6


# instance fields
.field private set:I

.field private final values:[I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/applovin/shadow/okhttp3/internal/http2/Settings$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/applovin/shadow/okhttp3/internal/http2/Settings$Companion;-><init>(Lkotlin/jvm/internal/g;)V

    sput-object v0, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->Companion:Lcom/applovin/shadow/okhttp3/internal/http2/Settings$Companion;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xa

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->values:[I

    return-void
.end method


# virtual methods
.method public final clear()V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->set:I

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->values:[I

    array-length v2, v1

    invoke-static {v1, v0, v2, v0}, Ljava/util/Arrays;->fill([IIII)V

    return-void
.end method

.method public final get(I)I
    .registers 3

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->values:[I

    aget p1, v0, p1

    return p1
.end method

.method public final getEnablePush(Z)Z
    .registers 3

    iget v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->set:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_10

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->values:[I

    const/4 v0, 0x2

    aget p1, p1, v0

    const/4 v0, 0x1

    if-ne p1, v0, :cond_f

    return v0

    :cond_f
    const/4 p1, 0x0

    :cond_10
    return p1
.end method

.method public final getHeaderTableSize()I
    .registers 3

    iget v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->set:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->values:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    return v0

    :cond_c
    const/4 v0, -0x1

    return v0
.end method

.method public final getInitialWindowSize()I
    .registers 3

    iget v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->set:I

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->values:[I

    const/4 v1, 0x7

    aget v0, v0, v1

    return v0

    :cond_c
    const v0, 0xffff

    return v0
.end method

.method public final getMaxConcurrentStreams()I
    .registers 3

    iget v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->set:I

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->values:[I

    const/4 v1, 0x4

    aget v0, v0, v1

    return v0

    :cond_c
    const v0, 0x7fffffff

    return v0
.end method

.method public final getMaxFrameSize(I)I
    .registers 3

    iget v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->set:I

    and-int/lit8 v0, v0, 0x20

    if-eqz v0, :cond_b

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->values:[I

    const/4 v0, 0x5

    aget p1, p1, v0

    :cond_b
    return p1
.end method

.method public final getMaxHeaderListSize(I)I
    .registers 3

    iget v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->set:I

    and-int/lit8 v0, v0, 0x40

    if-eqz v0, :cond_b

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->values:[I

    const/4 v0, 0x6

    aget p1, p1, v0

    :cond_b
    return p1
.end method

.method public final isSet(I)Z
    .registers 4

    const/4 v0, 0x1

    shl-int p1, v0, p1

    iget v1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->set:I

    and-int/2addr p1, v1

    if-eqz p1, :cond_9

    return v0

    :cond_9
    const/4 p1, 0x0

    return p1
.end method

.method public final merge(Lcom/applovin/shadow/okhttp3/internal/http2/Settings;)V
    .registers 4

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0xa

    if-ge v0, v1, :cond_15

    invoke-virtual {p1, v0}, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->isSet(I)Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-virtual {p1, v0}, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->get(I)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->set(II)Lcom/applovin/shadow/okhttp3/internal/http2/Settings;

    :cond_12
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_15
    return-void
.end method

.method public final set(II)Lcom/applovin/shadow/okhttp3/internal/http2/Settings;
    .registers 6

    if-ltz p1, :cond_11

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->values:[I

    array-length v1, v0

    if-lt p1, v1, :cond_8

    goto :goto_11

    :cond_8
    const/4 v1, 0x1

    shl-int/2addr v1, p1

    iget v2, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->set:I

    or-int/2addr v1, v2

    iput v1, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->set:I

    aput p2, v0, p1

    :cond_11
    :goto_11
    return-object p0
.end method

.method public final size()I
    .registers 2

    iget v0, p0, Lcom/applovin/shadow/okhttp3/internal/http2/Settings;->set:I

    invoke-static {v0}, Ljava/lang/Integer;->bitCount(I)I

    move-result v0

    return v0
.end method

###### Class com.applovin.shadow.okhttp3.internal.http2.Settings.Companion (com.applovin.shadow.okhttp3.internal.http2.Settings$Companion)
.class public final Lcom/applovin/shadow/okhttp3/internal/http2/Settings$Companion;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/g;)V
    .registers 2

    invoke-direct {p0}, Lcom/applovin/shadow/okhttp3/internal/http2/Settings$Companion;-><init>()V

    return-void
.end method
