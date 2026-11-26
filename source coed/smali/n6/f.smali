###### Class n6.f (n6.f)
.class public final Ln6/f;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:I

.field public final c:Lcom/google/android/exoplayer2/Format;

.field public final d:Lq9/t;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lq9/t<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/Format;IILq9/m0;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Ln6/f;->a:I

    iput p3, p0, Ln6/f;->b:I

    iput-object p1, p0, Ln6/f;->c:Lcom/google/android/exoplayer2/Format;

    invoke-static {p4}, Lq9/t;->a(Ljava/util/Map;)Lq9/t;

    move-result-object p1

    iput-object p1, p0, Ln6/f;->d:Lq9/t;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_33

    const-class v2, Ln6/f;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_10

    goto :goto_33

    :cond_10
    check-cast p1, Ln6/f;

    iget v2, p0, Ln6/f;->a:I

    iget v3, p1, Ln6/f;->a:I

    if-ne v2, v3, :cond_33

    iget v2, p0, Ln6/f;->b:I

    iget v3, p1, Ln6/f;->b:I

    if-ne v2, v3, :cond_33

    iget-object v2, p0, Ln6/f;->c:Lcom/google/android/exoplayer2/Format;

    iget-object v3, p1, Ln6/f;->c:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v2, v3}, Lcom/google/android/exoplayer2/Format;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_33

    iget-object v2, p0, Ln6/f;->d:Lq9/t;

    iget-object p1, p1, Ln6/f;->d:Lq9/t;

    invoke-virtual {v2, p1}, Lq9/t;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_33

    return v0

    :cond_33
    :goto_33
    return v1
.end method

.method public final hashCode()I
    .registers 3

    const/16 v0, 0xd9

    iget v1, p0, Ln6/f;->a:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Ln6/f;->b:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Ln6/f;->c:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v1}, Lcom/google/android/exoplayer2/Format;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Ln6/f;->d:Lq9/t;

    invoke-virtual {v0}, Lq9/t;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    return v0
.end method
