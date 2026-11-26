###### Class s3.a (s3.a)
.class public final Ls3/a;
.super Ls3/f;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/Integer;

.field public final c:Ls3/e;

.field public final d:J

.field public final e:J

.field public final f:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Integer;Ls3/e;JJLjava/util/HashMap;)V
    .registers 9

    invoke-direct {p0}, Ls3/f;-><init>()V

    iput-object p1, p0, Ls3/a;->a:Ljava/lang/String;

    iput-object p2, p0, Ls3/a;->b:Ljava/lang/Integer;

    iput-object p3, p0, Ls3/a;->c:Ls3/e;

    iput-wide p4, p0, Ls3/a;->d:J

    iput-wide p6, p0, Ls3/a;->e:J

    iput-object p8, p0, Ls3/a;->f:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final b()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Ls3/a;->f:Ljava/util/Map;

    return-object v0
.end method

.method public final c()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Ls3/a;->b:Ljava/lang/Integer;

    return-object v0
.end method

.method public final d()Ls3/e;
    .registers 2

    iget-object v0, p0, Ls3/a;->c:Ls3/e;

    return-object v0
.end method

.method public final e()J
    .registers 3

    iget-wide v0, p0, Ls3/a;->d:J

    return-wide v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 7

    if-ne p1, p0, :cond_3

    goto :goto_56

    :cond_3
    instance-of v0, p1, Ls3/f;

    if-eqz v0, :cond_58

    check-cast p1, Ls3/f;

    iget-object v0, p0, Ls3/a;->a:Ljava/lang/String;

    invoke-virtual {p1}, Ls3/f;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    iget-object v0, p0, Ls3/a;->b:Ljava/lang/Integer;

    if-nez v0, :cond_20

    invoke-virtual {p1}, Ls3/f;->c()Ljava/lang/Integer;

    move-result-object v0

    if-nez v0, :cond_58

    goto :goto_2a

    :cond_20
    invoke-virtual {p1}, Ls3/f;->c()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    :goto_2a
    iget-object v0, p0, Ls3/a;->c:Ls3/e;

    invoke-virtual {p1}, Ls3/f;->d()Ls3/e;

    move-result-object v1

    invoke-virtual {v0, v1}, Ls3/e;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    iget-wide v0, p0, Ls3/a;->d:J

    invoke-virtual {p1}, Ls3/f;->e()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_58

    iget-wide v0, p0, Ls3/a;->e:J

    invoke-virtual {p1}, Ls3/f;->h()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_58

    iget-object v0, p0, Ls3/a;->f:Ljava/util/Map;

    invoke-virtual {p1}, Ls3/f;->b()Ljava/util/Map;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_58

    :goto_56
    const/4 p1, 0x1

    return p1

    :cond_58
    const/4 p1, 0x0

    return p1
.end method

.method public final g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ls3/a;->a:Ljava/lang/String;

    return-object v0
.end method

.method public final h()J
    .registers 3

    iget-wide v0, p0, Ls3/a;->e:J

    return-wide v0
.end method

.method public final hashCode()I
    .registers 8

    iget-object v0, p0, Ls3/a;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int v0, v0, v1

    iget-object v2, p0, Ls3/a;->b:Ljava/lang/Integer;

    if-nez v2, :cond_12

    const/4 v2, 0x0

    goto :goto_16

    :cond_12
    invoke-virtual {v2}, Ljava/lang/Integer;->hashCode()I

    move-result v2

    :goto_16
    xor-int/2addr v0, v2

    mul-int v0, v0, v1

    iget-object v2, p0, Ls3/a;->c:Ls3/e;

    invoke-virtual {v2}, Ls3/e;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int v0, v0, v1

    iget-wide v2, p0, Ls3/a;->d:J

    const/16 v4, 0x20

    ushr-long v5, v2, v4

    xor-long/2addr v2, v5

    long-to-int v3, v2

    xor-int/2addr v0, v3

    mul-int v0, v0, v1

    iget-wide v2, p0, Ls3/a;->e:J

    ushr-long v4, v2, v4

    xor-long/2addr v2, v4

    long-to-int v3, v2

    xor-int/2addr v0, v3

    mul-int v0, v0, v1

    iget-object v1, p0, Ls3/a;->f:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "EventInternal{transportName="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Ls3/a;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", code="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ls3/a;->b:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", encodedPayload="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ls3/a;->c:Ls3/e;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", eventMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ls3/a;->d:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", uptimeMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ls3/a;->e:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", autoMetadata="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ls3/a;->f:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class s3.a.C0335a (s3.a$a)
.class public final Ls3/a$a;
.super Ls3/f$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/Integer;

.field public c:Ls3/e;

.field public d:Ljava/lang/Long;

.field public e:Ljava/lang/Long;

.field public f:Ljava/util/HashMap;


# virtual methods
.method public final b()Ls3/a;
    .registers 12

    iget-object v0, p0, Ls3/a$a;->a:Ljava/lang/String;

    if-nez v0, :cond_7

    const-string v0, " transportName"

    goto :goto_9

    :cond_7
    const-string v0, ""

    :goto_9
    iget-object v1, p0, Ls3/a$a;->c:Ls3/e;

    if-nez v1, :cond_13

    const-string v1, " encodedPayload"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_13
    iget-object v1, p0, Ls3/a$a;->d:Ljava/lang/Long;

    if-nez v1, :cond_1d

    const-string v1, " eventMillis"

    invoke-static {v0, v1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_1d
    iget-object v1, p0, Ls3/a$a;->e:Ljava/lang/Long;

    if-nez v1, :cond_27

    const-string v1, " uptimeMillis"

    invoke-static {v0, v1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_27
    iget-object v1, p0, Ls3/a$a;->f:Ljava/util/HashMap;

    if-nez v1, :cond_31

    const-string v1, " autoMetadata"

    invoke-static {v0, v1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_31
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_51

    new-instance v2, Ls3/a;

    iget-object v3, p0, Ls3/a$a;->a:Ljava/lang/String;

    iget-object v4, p0, Ls3/a$a;->b:Ljava/lang/Integer;

    iget-object v5, p0, Ls3/a$a;->c:Ls3/e;

    iget-object v0, p0, Ls3/a$a;->d:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    iget-object v0, p0, Ls3/a$a;->e:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    iget-object v10, p0, Ls3/a$a;->f:Ljava/util/HashMap;

    invoke-direct/range {v2 .. v10}, Ls3/a;-><init>(Ljava/lang/String;Ljava/lang/Integer;Ls3/e;JJLjava/util/HashMap;)V

    return-object v2

    :cond_51
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Missing required properties:"

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
