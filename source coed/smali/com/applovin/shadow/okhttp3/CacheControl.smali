###### Class com.applovin.shadow.okhttp3.CacheControl (com.applovin.shadow.okhttp3.CacheControl)
.class public final Lcom/applovin/shadow/okhttp3/CacheControl;
.super Ljava/lang/Object;


# static fields
.field public static final Companion:Lcom/applovin/shadow/okhttp3/CacheControl$Companion;

.field public static final FORCE_CACHE:Lcom/applovin/shadow/okhttp3/CacheControl;

.field public static final FORCE_NETWORK:Lcom/applovin/shadow/okhttp3/CacheControl;


# instance fields
.field private headerValue:Ljava/lang/String;

.field private final immutable:Z

.field private final isPrivate:Z

.field private final isPublic:Z

.field private final maxAgeSeconds:I

.field private final maxStaleSeconds:I

.field private final minFreshSeconds:I

.field private final mustRevalidate:Z

.field private final noCache:Z

.field private final noStore:Z

.field private final noTransform:Z

.field private final onlyIfCached:Z

.field private final sMaxAgeSeconds:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/applovin/shadow/okhttp3/CacheControl$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/applovin/shadow/okhttp3/CacheControl$Companion;-><init>(Lkotlin/jvm/internal/g;)V

    sput-object v0, Lcom/applovin/shadow/okhttp3/CacheControl;->Companion:Lcom/applovin/shadow/okhttp3/CacheControl$Companion;

    new-instance v0, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;

    invoke-direct {v0}, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;-><init>()V

    invoke-virtual {v0}, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->noCache()Lcom/applovin/shadow/okhttp3/CacheControl$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->build()Lcom/applovin/shadow/okhttp3/CacheControl;

    move-result-object v0

    sput-object v0, Lcom/applovin/shadow/okhttp3/CacheControl;->FORCE_NETWORK:Lcom/applovin/shadow/okhttp3/CacheControl;

    new-instance v0, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;

    invoke-direct {v0}, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;-><init>()V

    invoke-virtual {v0}, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->onlyIfCached()Lcom/applovin/shadow/okhttp3/CacheControl$Builder;

    move-result-object v0

    const v1, 0x7fffffff

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->maxStale(ILjava/util/concurrent/TimeUnit;)Lcom/applovin/shadow/okhttp3/CacheControl$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->build()Lcom/applovin/shadow/okhttp3/CacheControl;

    move-result-object v0

    sput-object v0, Lcom/applovin/shadow/okhttp3/CacheControl;->FORCE_CACHE:Lcom/applovin/shadow/okhttp3/CacheControl;

    return-void
.end method

.method private constructor <init>(ZZIIZZZIIZZZLjava/lang/String;)V
    .registers 14

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->noCache:Z

    iput-boolean p2, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->noStore:Z

    iput p3, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->maxAgeSeconds:I

    iput p4, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->sMaxAgeSeconds:I

    iput-boolean p5, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->isPrivate:Z

    iput-boolean p6, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->isPublic:Z

    iput-boolean p7, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->mustRevalidate:Z

    iput p8, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->maxStaleSeconds:I

    iput p9, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->minFreshSeconds:I

    iput-boolean p10, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->onlyIfCached:Z

    iput-boolean p11, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->noTransform:Z

    iput-boolean p12, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->immutable:Z

    iput-object p13, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->headerValue:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(ZZIIZZZIIZZZLjava/lang/String;Lkotlin/jvm/internal/g;)V
    .registers 15

    invoke-direct/range {p0 .. p13}, Lcom/applovin/shadow/okhttp3/CacheControl;-><init>(ZZIIZZZIIZZZLjava/lang/String;)V

    return-void
.end method

.method public static final parse(Lcom/applovin/shadow/okhttp3/Headers;)Lcom/applovin/shadow/okhttp3/CacheControl;
    .registers 2

    sget-object v0, Lcom/applovin/shadow/okhttp3/CacheControl;->Companion:Lcom/applovin/shadow/okhttp3/CacheControl$Companion;

    invoke-virtual {v0, p0}, Lcom/applovin/shadow/okhttp3/CacheControl$Companion;->parse(Lcom/applovin/shadow/okhttp3/Headers;)Lcom/applovin/shadow/okhttp3/CacheControl;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final -deprecated_immutable()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->immutable:Z

    return v0
.end method

.method public final -deprecated_maxAgeSeconds()I
    .registers 2

    iget v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->maxAgeSeconds:I

    return v0
.end method

.method public final -deprecated_maxStaleSeconds()I
    .registers 2

    iget v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->maxStaleSeconds:I

    return v0
.end method

.method public final -deprecated_minFreshSeconds()I
    .registers 2

    iget v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->minFreshSeconds:I

    return v0
.end method

.method public final -deprecated_mustRevalidate()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->mustRevalidate:Z

    return v0
.end method

.method public final -deprecated_noCache()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->noCache:Z

    return v0
.end method

.method public final -deprecated_noStore()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->noStore:Z

    return v0
.end method

.method public final -deprecated_noTransform()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->noTransform:Z

    return v0
.end method

.method public final -deprecated_onlyIfCached()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->onlyIfCached:Z

    return v0
.end method

.method public final -deprecated_sMaxAgeSeconds()I
    .registers 2

    iget v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->sMaxAgeSeconds:I

    return v0
.end method

.method public final immutable()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->immutable:Z

    return v0
.end method

.method public final isPrivate()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->isPrivate:Z

    return v0
.end method

.method public final isPublic()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->isPublic:Z

    return v0
.end method

.method public final maxAgeSeconds()I
    .registers 2

    iget v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->maxAgeSeconds:I

    return v0
.end method

.method public final maxStaleSeconds()I
    .registers 2

    iget v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->maxStaleSeconds:I

    return v0
.end method

.method public final minFreshSeconds()I
    .registers 2

    iget v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->minFreshSeconds:I

    return v0
.end method

.method public final mustRevalidate()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->mustRevalidate:Z

    return v0
.end method

.method public final noCache()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->noCache:Z

    return v0
.end method

.method public final noStore()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->noStore:Z

    return v0
.end method

.method public final noTransform()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->noTransform:Z

    return v0
.end method

.method public final onlyIfCached()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->onlyIfCached:Z

    return v0
.end method

.method public final sMaxAgeSeconds()I
    .registers 2

    iget v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->sMaxAgeSeconds:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->headerValue:Ljava/lang/String;

    if-nez v0, :cond_b4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v1, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->noCache:Z

    if-eqz v1, :cond_12

    const-string v1, "no-cache, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_12
    iget-boolean v1, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->noStore:Z

    if-eqz v1, :cond_1b

    const-string v1, "no-store, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1b
    iget v1, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->maxAgeSeconds:I

    const-string v2, ", "

    const/4 v3, -0x1

    if-eq v1, v3, :cond_2f

    const-string v1, "max-age="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->maxAgeSeconds:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2f
    iget v1, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->sMaxAgeSeconds:I

    if-eq v1, v3, :cond_40

    const-string v1, "s-maxage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->sMaxAgeSeconds:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_40
    iget-boolean v1, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->isPrivate:Z

    if-eqz v1, :cond_49

    const-string v1, "private, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_49
    iget-boolean v1, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->isPublic:Z

    if-eqz v1, :cond_52

    const-string v1, "public, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_52
    iget-boolean v1, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->mustRevalidate:Z

    if-eqz v1, :cond_5b

    const-string v1, "must-revalidate, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5b
    iget v1, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->maxStaleSeconds:I

    if-eq v1, v3, :cond_6c

    const-string v1, "max-stale="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->maxStaleSeconds:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6c
    iget v1, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->minFreshSeconds:I

    if-eq v1, v3, :cond_7d

    const-string v1, "min-fresh="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->minFreshSeconds:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7d
    iget-boolean v1, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->onlyIfCached:Z

    if-eqz v1, :cond_86

    const-string v1, "only-if-cached, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_86
    iget-boolean v1, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->noTransform:Z

    if-eqz v1, :cond_8f

    const-string v1, "no-transform, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_8f
    iget-boolean v1, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->immutable:Z

    if-eqz v1, :cond_98

    const-string v1, "immutable, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_98
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_a1

    const-string v0, ""

    return-object v0

    :cond_a1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl;->headerValue:Ljava/lang/String;

    :cond_b4
    return-object v0
.end method

###### Class com.applovin.shadow.okhttp3.CacheControl.Builder (com.applovin.shadow.okhttp3.CacheControl$Builder)
.class public final Lcom/applovin/shadow/okhttp3/CacheControl$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private immutable:Z

.field private maxAgeSeconds:I

.field private maxStaleSeconds:I

.field private minFreshSeconds:I

.field private noCache:Z

.field private noStore:Z

.field private noTransform:Z

.field private onlyIfCached:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->maxAgeSeconds:I

    iput v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->maxStaleSeconds:I

    iput v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->minFreshSeconds:I

    return-void
.end method

.method private final clampToInt(J)I
    .registers 6

    const-wide/32 v0, 0x7fffffff

    cmp-long v2, p1, v0

    if-lez v2, :cond_b

    const p1, 0x7fffffff

    return p1

    :cond_b
    long-to-int p2, p1

    return p2
.end method


# virtual methods
.method public final build()Lcom/applovin/shadow/okhttp3/CacheControl;
    .registers 16

    new-instance v0, Lcom/applovin/shadow/okhttp3/CacheControl;

    iget-boolean v1, p0, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->noCache:Z

    iget-boolean v2, p0, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->noStore:Z

    iget v3, p0, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->maxAgeSeconds:I

    iget v8, p0, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->maxStaleSeconds:I

    iget v9, p0, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->minFreshSeconds:I

    iget-boolean v10, p0, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->onlyIfCached:Z

    iget-boolean v11, p0, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->noTransform:Z

    iget-boolean v12, p0, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->immutable:Z

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v0 .. v14}, Lcom/applovin/shadow/okhttp3/CacheControl;-><init>(ZZIIZZZIIZZZLjava/lang/String;Lkotlin/jvm/internal/g;)V

    return-object v0
.end method

.method public final immutable()Lcom/applovin/shadow/okhttp3/CacheControl$Builder;
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->immutable:Z

    return-object p0
.end method

.method public final maxAge(ILjava/util/concurrent/TimeUnit;)Lcom/applovin/shadow/okhttp3/CacheControl$Builder;
    .registers 5

    if-ltz p1, :cond_e

    int-to-long v0, p1

    invoke-virtual {p2, v0, v1}, Ljava/util/concurrent/TimeUnit;->toSeconds(J)J

    move-result-wide p1

    invoke-direct {p0, p1, p2}, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->clampToInt(J)I

    move-result p1

    iput p1, p0, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->maxAgeSeconds:I

    return-object p0

    :cond_e
    const-string p2, "maxAge < 0: "

    invoke-static {p1, p2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final maxStale(ILjava/util/concurrent/TimeUnit;)Lcom/applovin/shadow/okhttp3/CacheControl$Builder;
    .registers 5

    if-ltz p1, :cond_e

    int-to-long v0, p1

    invoke-virtual {p2, v0, v1}, Ljava/util/concurrent/TimeUnit;->toSeconds(J)J

    move-result-wide p1

    invoke-direct {p0, p1, p2}, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->clampToInt(J)I

    move-result p1

    iput p1, p0, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->maxStaleSeconds:I

    return-object p0

    :cond_e
    const-string p2, "maxStale < 0: "

    invoke-static {p1, p2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final minFresh(ILjava/util/concurrent/TimeUnit;)Lcom/applovin/shadow/okhttp3/CacheControl$Builder;
    .registers 5

    if-ltz p1, :cond_e

    int-to-long v0, p1

    invoke-virtual {p2, v0, v1}, Ljava/util/concurrent/TimeUnit;->toSeconds(J)J

    move-result-wide p1

    invoke-direct {p0, p1, p2}, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->clampToInt(J)I

    move-result p1

    iput p1, p0, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->minFreshSeconds:I

    return-object p0

    :cond_e
    const-string p2, "minFresh < 0: "

    invoke-static {p1, p2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final noCache()Lcom/applovin/shadow/okhttp3/CacheControl$Builder;
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->noCache:Z

    return-object p0
.end method

.method public final noStore()Lcom/applovin/shadow/okhttp3/CacheControl$Builder;
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->noStore:Z

    return-object p0
.end method

.method public final noTransform()Lcom/applovin/shadow/okhttp3/CacheControl$Builder;
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->noTransform:Z

    return-object p0
.end method

.method public final onlyIfCached()Lcom/applovin/shadow/okhttp3/CacheControl$Builder;
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/applovin/shadow/okhttp3/CacheControl$Builder;->onlyIfCached:Z

    return-object p0
.end method

###### Class com.applovin.shadow.okhttp3.CacheControl.Companion (com.applovin.shadow.okhttp3.CacheControl$Companion)
.class public final Lcom/applovin/shadow/okhttp3/CacheControl$Companion;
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

    invoke-direct {p0}, Lcom/applovin/shadow/okhttp3/CacheControl$Companion;-><init>()V

    return-void
.end method

.method private final indexOfElement(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    :goto_4
    if-ge p3, v0, :cond_14

    invoke-virtual {p1, p3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {p2, v1}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v1

    if-eqz v1, :cond_11

    return p3

    :cond_11
    add-int/lit8 p3, p3, 0x1

    goto :goto_4

    :cond_14
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    return p1
.end method

.method public static synthetic indexOfElement$default(Lcom/applovin/shadow/okhttp3/CacheControl$Companion;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)I
    .registers 6

    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_5

    const/4 p3, 0x0

    :cond_5
    invoke-direct {p0, p1, p2, p3}, Lcom/applovin/shadow/okhttp3/CacheControl$Companion;->indexOfElement(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method


# virtual methods
.method public final parse(Lcom/applovin/shadow/okhttp3/Headers;)Lcom/applovin/shadow/okhttp3/CacheControl;
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v1}, Lcom/applovin/shadow/okhttp3/Headers;->size()I

    move-result v2

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, -0x1

    const/4 v13, -0x1

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, -0x1

    const/16 v18, -0x1

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    :goto_1d
    if-ge v7, v2, :cond_162

    invoke-virtual {v1, v7}, Lcom/applovin/shadow/okhttp3/Headers;->name(I)Ljava/lang/String;

    move-result-object v3

    const/16 v23, 0x1

    invoke-virtual {v1, v7}, Lcom/applovin/shadow/okhttp3/Headers;->value(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "Cache-Control"

    invoke-static {v3, v6}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_37

    if-eqz v9, :cond_35

    :goto_33
    const/4 v8, 0x0

    goto :goto_40

    :cond_35
    move-object v9, v5

    goto :goto_40

    :cond_37
    const-string v6, "Pragma"

    invoke-static {v3, v6}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_15b

    goto :goto_33

    :goto_40
    const/4 v3, 0x0

    :goto_41
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v3, v6, :cond_15b

    const-string v6, "=,;"

    invoke-direct {v0, v5, v6, v3}, Lcom/applovin/shadow/okhttp3/CacheControl$Companion;->indexOfElement(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v5, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v4

    if-eq v6, v4, :cond_a5

    invoke-virtual {v5, v6}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v1, 0x2c

    if-eq v4, v1, :cond_a5

    invoke-virtual {v5, v6}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v4, 0x3b

    if-ne v1, v4, :cond_70

    goto :goto_a5

    :cond_70
    add-int/lit8 v6, v6, 0x1

    invoke-static {v5, v6}, Lcom/applovin/shadow/okhttp3/internal/Util;->indexOfNonWhitespace(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v1, v4, :cond_92

    invoke-virtual {v5, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v6, 0x22

    if-ne v4, v6, :cond_92

    add-int/lit8 v1, v1, 0x1

    const/4 v4, 0x4

    invoke-static {v5, v6, v1, v4}, Lxc/n;->G(Ljava/lang/CharSequence;CII)I

    move-result v4

    invoke-virtual {v5, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v4, v4, 0x1

    goto :goto_a9

    :cond_92
    const-string v4, ",;"

    invoke-direct {v0, v5, v4, v1}, Lcom/applovin/shadow/okhttp3/CacheControl$Companion;->indexOfElement(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v5, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_a9

    :cond_a5
    :goto_a5
    add-int/lit8 v6, v6, 0x1

    move v4, v6

    const/4 v1, 0x0

    :goto_a9
    const-string v6, "no-cache"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_b6

    move-object/from16 v1, p1

    move v3, v4

    const/4 v10, 0x1

    goto :goto_41

    :cond_b6
    const-string v6, "no-store"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_c4

    move-object/from16 v1, p1

    move v3, v4

    const/4 v11, 0x1

    goto/16 :goto_41

    :cond_c4
    const-string v6, "max-age"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_d6

    const/4 v6, -0x1

    invoke-static {v1, v6}, Lcom/applovin/shadow/okhttp3/internal/Util;->toNonNegativeInt(Ljava/lang/String;I)I

    move-result v12

    :cond_d1
    :goto_d1
    move-object/from16 v1, p1

    move v3, v4

    goto/16 :goto_41

    :cond_d6
    const-string v6, "s-maxage"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_e4

    const/4 v6, -0x1

    invoke-static {v1, v6}, Lcom/applovin/shadow/okhttp3/internal/Util;->toNonNegativeInt(Ljava/lang/String;I)I

    move-result v13

    goto :goto_d1

    :cond_e4
    const-string v6, "private"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_f2

    move-object/from16 v1, p1

    move v3, v4

    const/4 v14, 0x1

    goto/16 :goto_41

    :cond_f2
    const-string v6, "public"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_100

    move-object/from16 v1, p1

    move v3, v4

    const/4 v15, 0x1

    goto/16 :goto_41

    :cond_100
    const-string v6, "must-revalidate"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_10f

    move-object/from16 v1, p1

    move v3, v4

    const/16 v16, 0x1

    goto/16 :goto_41

    :cond_10f
    const-string v6, "max-stale"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_11f

    const v3, 0x7fffffff

    invoke-static {v1, v3}, Lcom/applovin/shadow/okhttp3/internal/Util;->toNonNegativeInt(Ljava/lang/String;I)I

    move-result v17

    goto :goto_d1

    :cond_11f
    const-string v6, "min-fresh"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_12d

    const/4 v6, -0x1

    invoke-static {v1, v6}, Lcom/applovin/shadow/okhttp3/internal/Util;->toNonNegativeInt(Ljava/lang/String;I)I

    move-result v18

    goto :goto_d1

    :cond_12d
    const/4 v6, -0x1

    const-string v1, "only-if-cached"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_13d

    move-object/from16 v1, p1

    move v3, v4

    const/16 v19, 0x1

    goto/16 :goto_41

    :cond_13d
    const-string v1, "no-transform"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_14c

    move-object/from16 v1, p1

    move v3, v4

    const/16 v20, 0x1

    goto/16 :goto_41

    :cond_14c
    const-string v1, "immutable"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d1

    move-object/from16 v1, p1

    move v3, v4

    const/16 v21, 0x1

    goto/16 :goto_41

    :cond_15b
    const/4 v6, -0x1

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v1, p1

    goto/16 :goto_1d

    :cond_162
    if-nez v8, :cond_167

    const/16 v22, 0x0

    goto :goto_169

    :cond_167
    move-object/from16 v22, v9

    :goto_169
    new-instance v9, Lcom/applovin/shadow/okhttp3/CacheControl;

    const/16 v23, 0x0

    invoke-direct/range {v9 .. v23}, Lcom/applovin/shadow/okhttp3/CacheControl;-><init>(ZZIIZZZIIZZZLjava/lang/String;Lkotlin/jvm/internal/g;)V

    return-object v9
.end method
