###### Class s3.c (s3.c)
.class public final Ls3/c;
.super Ls3/i;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:[B

.field public final c:Lp3/c;


# direct methods
.method public constructor <init>(Ljava/lang/String;[BLp3/c;)V
    .registers 4

    invoke-direct {p0}, Ls3/i;-><init>()V

    iput-object p1, p0, Ls3/c;->a:Ljava/lang/String;

    iput-object p2, p0, Ls3/c;->b:[B

    iput-object p3, p0, Ls3/c;->c:Lp3/c;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ls3/c;->a:Ljava/lang/String;

    return-object v0
.end method

.method public final b()[B
    .registers 2

    iget-object v0, p0, Ls3/c;->b:[B

    return-object v0
.end method

.method public final c()Lp3/c;
    .registers 2

    iget-object v0, p0, Ls3/c;->c:Lp3/c;

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p1, p0, :cond_3

    goto :goto_37

    :cond_3
    instance-of v0, p1, Ls3/i;

    if-eqz v0, :cond_39

    check-cast p1, Ls3/i;

    iget-object v0, p0, Ls3/c;->a:Ljava/lang/String;

    invoke-virtual {p1}, Ls3/i;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    instance-of v0, p1, Ls3/c;

    if-eqz v0, :cond_1f

    move-object v0, p1

    check-cast v0, Ls3/c;

    iget-object v0, v0, Ls3/c;->b:[B

    goto :goto_23

    :cond_1f
    invoke-virtual {p1}, Ls3/i;->b()[B

    move-result-object v0

    :goto_23
    iget-object v1, p0, Ls3/c;->b:[B

    invoke-static {v1, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_39

    iget-object v0, p0, Ls3/c;->c:Lp3/c;

    invoke-virtual {p1}, Ls3/i;->c()Lp3/c;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_39

    :goto_37
    const/4 p1, 0x1

    return p1

    :cond_39
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 4

    iget-object v0, p0, Ls3/c;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int v0, v0, v1

    iget-object v2, p0, Ls3/c;->b:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    xor-int/2addr v0, v2

    mul-int v0, v0, v1

    iget-object v1, p0, Ls3/c;->c:Lp3/c;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    return v0
.end method
