###### Class q9.n0 (q9.n0)
.class public final Lq9/n0;
.super Lq9/v;


# static fields
.field public static final i:Lq9/n0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lq9/n0<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final transient d:[Ljava/lang/Object;

.field public final transient e:[Ljava/lang/Object;

.field public final transient f:I

.field public final transient g:I

.field public final transient h:I


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Lq9/n0;

    const/4 v1, 0x0

    new-array v4, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lq9/n0;-><init>(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    sput-object v0, Lq9/n0;->i:Lq9/n0;

    return-void
.end method

.method public constructor <init>(III[Ljava/lang/Object;[Ljava/lang/Object;)V
    .registers 6

    invoke-direct {p0}, Lq9/v;-><init>()V

    iput-object p4, p0, Lq9/n0;->d:[Ljava/lang/Object;

    iput-object p5, p0, Lq9/n0;->e:[Ljava/lang/Object;

    iput p2, p0, Lq9/n0;->f:I

    iput p1, p0, Lq9/n0;->g:I

    iput p3, p0, Lq9/n0;->h:I

    return-void
.end method


# virtual methods
.method public final A()I
    .registers 2

    iget v0, p0, Lq9/n0;->h:I

    return v0
.end method

.method public final C()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final E()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final F()Lq9/v0;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lq9/v0<",
            "TE;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lq9/v;->u()Lq9/r;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lq9/r;->I(I)Lq9/r$b;

    move-result-object v0

    return-object v0
.end method

.method public final K()Lq9/r;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lq9/r<",
            "TE;>;"
        }
    .end annotation

    iget-object v0, p0, Lq9/n0;->d:[Ljava/lang/Object;

    iget v1, p0, Lq9/n0;->h:I

    invoke-static {v1, v0}, Lq9/r;->G(I[Ljava/lang/Object;)Lq9/l0;

    move-result-object v0

    return-object v0
.end method

.method public final contains(Ljava/lang/Object;)Z
    .registers 5
    .param p1    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param

    if-eqz p1, :cond_22

    iget-object v0, p0, Lq9/n0;->e:[Ljava/lang/Object;

    if-nez v0, :cond_7

    goto :goto_22

    :cond_7
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, La4/c;->p(I)I

    move-result v1

    :goto_f
    iget v2, p0, Lq9/n0;->f:I

    and-int/2addr v1, v2

    aget-object v2, v0, v1

    if-nez v2, :cond_17

    goto :goto_22

    :cond_17
    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    const/4 p1, 0x1

    return p1

    :cond_1f
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_22
    :goto_22
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget v0, p0, Lq9/n0;->g:I

    return v0
.end method

.method public final size()I
    .registers 2

    iget v0, p0, Lq9/n0;->h:I

    return v0
.end method

.method public final v(I[Ljava/lang/Object;)I
    .registers 6

    iget-object v0, p0, Lq9/n0;->d:[Ljava/lang/Object;

    const/4 v1, 0x0

    iget v2, p0, Lq9/n0;->h:I

    invoke-static {v0, v1, p2, p1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p1, v2

    return p1
.end method

.method public final x()[Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lq9/n0;->d:[Ljava/lang/Object;

    return-object v0
.end method
