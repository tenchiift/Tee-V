###### Class k6.i (k6.i)
.class public final Lk6/i;
.super Ljava/lang/Object;


# instance fields
.field public final a:J

.field public final b:J

.field public final c:Ljava/lang/String;

.field public d:I


# direct methods
.method public constructor <init>(Ljava/lang/String;JJ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p1, :cond_7

    const-string p1, ""

    :cond_7
    iput-object p1, p0, Lk6/i;->c:Ljava/lang/String;

    iput-wide p2, p0, Lk6/i;->a:J

    iput-wide p4, p0, Lk6/i;->b:J

    return-void
.end method


# virtual methods
.method public final a(Lk6/i;Ljava/lang/String;)Lk6/i;
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v0, Lk6/i;->c:Ljava/lang/String;

    invoke-static {v2, v3}, Ld7/h0;->c(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v1, :cond_1c

    iget-wide v6, v1, Lk6/i;->b:J

    iget-object v4, v1, Lk6/i;->c:Ljava/lang/String;

    invoke-static {v2, v4}, Ld7/h0;->c(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    :cond_1c
    const/4 v2, 0x0

    goto :goto_5b

    :cond_1e
    const-wide/16 v8, -0x1

    iget-wide v10, v0, Lk6/i;->b:J

    cmp-long v2, v10, v8

    move-wide v12, v6

    if-eqz v2, :cond_3f

    iget-wide v6, v0, Lk6/i;->a:J

    add-long v14, v6, v10

    const/4 v2, 0x0

    iget-wide v3, v1, Lk6/i;->a:J

    cmp-long v16, v14, v3

    if-nez v16, :cond_40

    new-instance v4, Lk6/i;

    cmp-long v1, v12, v8

    if-nez v1, :cond_39

    goto :goto_3b

    :cond_39
    add-long v8, v10, v12

    :goto_3b
    invoke-direct/range {v4 .. v9}, Lk6/i;-><init>(Ljava/lang/String;JJ)V

    return-object v4

    :cond_3f
    const/4 v2, 0x0

    :cond_40
    cmp-long v3, v12, v8

    if-eqz v3, :cond_5b

    iget-wide v6, v1, Lk6/i;->a:J

    add-long v3, v6, v12

    iget-wide v14, v0, Lk6/i;->a:J

    cmp-long v1, v3, v14

    if-nez v1, :cond_5b

    new-instance v4, Lk6/i;

    cmp-long v1, v10, v8

    if-nez v1, :cond_55

    goto :goto_57

    :cond_55
    add-long v8, v12, v10

    :goto_57
    invoke-direct/range {v4 .. v9}, Lk6/i;-><init>(Ljava/lang/String;JJ)V

    return-object v4

    :cond_5b
    :goto_5b
    return-object v2
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_2d

    const-class v2, Lk6/i;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_10

    goto :goto_2d

    :cond_10
    check-cast p1, Lk6/i;

    iget-wide v2, p0, Lk6/i;->a:J

    iget-wide v4, p1, Lk6/i;->a:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_2d

    iget-wide v2, p0, Lk6/i;->b:J

    iget-wide v4, p1, Lk6/i;->b:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_2d

    iget-object v2, p0, Lk6/i;->c:Ljava/lang/String;

    iget-object p1, p1, Lk6/i;->c:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2d

    return v0

    :cond_2d
    :goto_2d
    return v1
.end method

.method public final hashCode()I
    .registers 4

    iget v0, p0, Lk6/i;->d:I

    if-nez v0, :cond_1b

    iget-wide v0, p0, Lk6/i;->a:J

    long-to-int v1, v0

    const/16 v0, 0x20f

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lk6/i;->b:J

    long-to-int v2, v1

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lk6/i;->c:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    iput v1, p0, Lk6/i;->d:I

    :cond_1b
    iget v0, p0, Lk6/i;->d:I

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RangedUri(referenceUri="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lk6/i;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", start="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lk6/i;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", length="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lk6/i;->b:J

    const-string v3, ")"

    invoke-static {v0, v1, v2, v3}, La0/g;->d(Ljava/lang/StringBuilder;JLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
