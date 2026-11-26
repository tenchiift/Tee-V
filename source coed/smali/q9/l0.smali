###### Class q9.l0 (q9.l0)
.class public final Lq9/l0;
.super Lq9/r;


# static fields
.field public static final e:Lq9/l0;


# instance fields
.field public final transient c:[Ljava/lang/Object;

.field public final transient d:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lq9/l0;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-direct {v0, v1, v2}, Lq9/l0;-><init>(I[Ljava/lang/Object;)V

    sput-object v0, Lq9/l0;->e:Lq9/l0;

    return-void
.end method

.method public constructor <init>(I[Ljava/lang/Object;)V
    .registers 3

    invoke-direct {p0}, Lq9/r;-><init>()V

    iput-object p2, p0, Lq9/l0;->c:[Ljava/lang/Object;

    iput p1, p0, Lq9/l0;->d:I

    return-void
.end method


# virtual methods
.method public final A()I
    .registers 2

    iget v0, p0, Lq9/l0;->d:I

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

.method public final get(I)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    iget v0, p0, Lq9/l0;->d:I

    invoke-static {p1, v0}, Lp9/g;->b(II)V

    iget-object v0, p0, Lq9/l0;->c:[Ljava/lang/Object;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final size()I
    .registers 2

    iget v0, p0, Lq9/l0;->d:I

    return v0
.end method

.method public final v(I[Ljava/lang/Object;)I
    .registers 6

    iget-object v0, p0, Lq9/l0;->c:[Ljava/lang/Object;

    const/4 v1, 0x0

    iget v2, p0, Lq9/l0;->d:I

    invoke-static {v0, v1, p2, p1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p1, v2

    return p1
.end method

.method public final x()[Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lq9/l0;->c:[Ljava/lang/Object;

    return-object v0
.end method
