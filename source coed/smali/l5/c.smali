###### Class l5.c (l5.c)
.class public final Ll5/c;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/u;


# instance fields
.field public final a:I

.field public final b:[I

.field public final c:[J

.field public final d:[J

.field public final e:[J

.field public final f:J


# direct methods
.method public constructor <init>([I[J[J[J)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll5/c;->b:[I

    iput-object p2, p0, Ll5/c;->c:[J

    iput-object p3, p0, Ll5/c;->d:[J

    iput-object p4, p0, Ll5/c;->e:[J

    array-length p1, p1

    iput p1, p0, Ll5/c;->a:I

    if-lez p1, :cond_1c

    add-int/lit8 p2, p1, -0x1

    aget-wide p2, p3, p2

    add-int/lit8 p1, p1, -0x1

    aget-wide v0, p4, p1

    add-long/2addr p2, v0

    iput-wide p2, p0, Ll5/c;->f:J

    return-void

    :cond_1c
    const-wide/16 p1, 0x0

    iput-wide p1, p0, Ll5/c;->f:J

    return-void
.end method


# virtual methods
.method public final c()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final d()J
    .registers 3

    iget-wide v0, p0, Ll5/c;->f:J

    return-wide v0
.end method

.method public final g(J)Ll5/u$a;
    .registers 12

    iget-object v0, p0, Ll5/c;->e:[J

    const/4 v1, 0x1

    invoke-static {v0, p1, p2, v1}, Ld7/j0;->f([JJZ)I

    move-result v2

    new-instance v3, Ll5/v;

    aget-wide v4, v0, v2

    iget-object v6, p0, Ll5/c;->c:[J

    aget-wide v7, v6, v2

    invoke-direct {v3, v4, v5, v7, v8}, Ll5/v;-><init>(JJ)V

    cmp-long v7, v4, p1

    if-gez v7, :cond_2c

    iget p1, p0, Ll5/c;->a:I

    sub-int/2addr p1, v1

    if-ne v2, p1, :cond_1c

    goto :goto_2c

    :cond_1c
    new-instance p1, Ll5/v;

    add-int/2addr v2, v1

    aget-wide v4, v0, v2

    aget-wide v0, v6, v2

    invoke-direct {p1, v4, v5, v0, v1}, Ll5/v;-><init>(JJ)V

    new-instance p2, Ll5/u$a;

    invoke-direct {p2, v3, p1}, Ll5/u$a;-><init>(Ll5/v;Ll5/v;)V

    return-object p2

    :cond_2c
    :goto_2c
    new-instance p1, Ll5/u$a;

    invoke-direct {p1, v3, v3}, Ll5/u$a;-><init>(Ll5/v;Ll5/v;)V

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ChunkIndex(length="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Ll5/c;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sizes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ll5/c;->b:[I

    invoke-static {v1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", offsets="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ll5/c;->c:[J

    invoke-static {v1}, Ljava/util/Arrays;->toString([J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", timeUs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ll5/c;->e:[J

    invoke-static {v1}, Ljava/util/Arrays;->toString([J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", durationsUs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ll5/c;->d:[J

    invoke-static {v1}, Ljava/util/Arrays;->toString([J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
