###### Class sc.e (sc.e)
.class public final Lsc/e;
.super Lsc/d;

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field public c:I

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:I


# direct methods
.method public constructor <init>(II)V
    .registers 6

    not-int v0, p1

    shl-int/lit8 v1, p1, 0xa

    ushr-int/lit8 v2, p2, 0x4

    xor-int/2addr v1, v2

    invoke-direct {p0}, Lsc/d;-><init>()V

    iput p1, p0, Lsc/e;->c:I

    iput p2, p0, Lsc/e;->d:I

    const/4 v2, 0x0

    iput v2, p0, Lsc/e;->e:I

    iput v2, p0, Lsc/e;->f:I

    iput v0, p0, Lsc/e;->g:I

    iput v1, p0, Lsc/e;->h:I

    or-int/2addr p1, p2

    or-int/2addr p1, v0

    if-eqz p1, :cond_25

    :goto_1a
    const/16 p1, 0x40

    if-ge v2, p1, :cond_24

    invoke-virtual {p0}, Lsc/e;->r()I

    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    :cond_24
    return-void

    :cond_25
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Initial state must have at least one non-zero element."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a(I)I
    .registers 4

    invoke-virtual {p0}, Lsc/e;->r()I

    move-result v0

    rsub-int/lit8 v1, p1, 0x20

    ushr-int/2addr v0, v1

    neg-int p1, p1

    shr-int/lit8 p1, p1, 0x1f

    and-int/2addr p1, v0

    return p1
.end method

.method public final r()I
    .registers 4

    iget v0, p0, Lsc/e;->c:I

    ushr-int/lit8 v1, v0, 0x2

    xor-int/2addr v0, v1

    iget v1, p0, Lsc/e;->d:I

    iput v1, p0, Lsc/e;->c:I

    iget v1, p0, Lsc/e;->e:I

    iput v1, p0, Lsc/e;->d:I

    iget v1, p0, Lsc/e;->f:I

    iput v1, p0, Lsc/e;->e:I

    iget v1, p0, Lsc/e;->g:I

    iput v1, p0, Lsc/e;->f:I

    shl-int/lit8 v2, v0, 0x1

    xor-int/2addr v0, v2

    xor-int/2addr v0, v1

    shl-int/lit8 v1, v1, 0x4

    xor-int/2addr v0, v1

    iput v0, p0, Lsc/e;->g:I

    iget v1, p0, Lsc/e;->h:I

    const v2, 0x587c5

    add-int/2addr v1, v2

    iput v1, p0, Lsc/e;->h:I

    add-int/2addr v0, v1

    return v0
.end method
