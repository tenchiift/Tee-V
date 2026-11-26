###### Class com.ctc.wstx.util.SimpleCache (com.ctc.wstx.util.SimpleCache)
.class public final Lcom/ctc/wstx/util/SimpleCache;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field final mItems:Lcom/ctc/wstx/util/SimpleCache$LimitMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ctc/wstx/util/SimpleCache$LimitMap<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field final mMaxSize:I


# direct methods
.method public constructor <init>(I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/ctc/wstx/util/SimpleCache$LimitMap;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/util/SimpleCache$LimitMap;-><init>(I)V

    iput-object v0, p0, Lcom/ctc/wstx/util/SimpleCache;->mItems:Lcom/ctc/wstx/util/SimpleCache$LimitMap;

    iput p1, p0, Lcom/ctc/wstx/util/SimpleCache;->mMaxSize:I

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/util/SimpleCache;->mItems:Lcom/ctc/wstx/util/SimpleCache$LimitMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public find(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)TV;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/util/SimpleCache;->mItems:Lcom/ctc/wstx/util/SimpleCache$LimitMap;

    invoke-virtual {v0, p1}, Ljava/util/AbstractMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.ctc.wstx.util.SimpleCache.LimitMap (com.ctc.wstx.util.SimpleCache$LimitMap)
.class final Lcom/ctc/wstx/util/SimpleCache$LimitMap;
.super Ljava/util/LinkedHashMap;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LimitMap"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/LinkedHashMap<",
        "TK;TV;>;"
    }
.end annotation


# instance fields
.field final mMaxSize:I


# direct methods
.method public constructor <init>(I)V
    .registers 4

    const v0, 0x3f4ccccd    # 0.8f

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    iput p1, p0, Lcom/ctc/wstx/util/SimpleCache$LimitMap;->mMaxSize:I

    return-void
.end method


# virtual methods
.method public removeEldestEntry(Ljava/util/Map$Entry;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;)Z"
        }
    .end annotation

    invoke-virtual {p0}, Ljava/util/AbstractMap;->size()I

    move-result p1

    iget v0, p0, Lcom/ctc/wstx/util/SimpleCache$LimitMap;->mMaxSize:I

    if-lt p1, v0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method
