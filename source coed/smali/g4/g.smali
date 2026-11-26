###### Class g4.g (g4.g)
.class public final Lg4/g;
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
    iput-object p1, p0, Lg4/g;->c:Ljava/lang/String;

    iput-wide p2, p0, Lg4/g;->a:J

    iput-wide p4, p0, Lg4/g;->b:J

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_2d

    const-class v2, Lg4/g;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_10

    goto :goto_2d

    :cond_10
    check-cast p1, Lg4/g;

    iget-wide v2, p0, Lg4/g;->a:J

    iget-wide v4, p1, Lg4/g;->a:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_2d

    iget-wide v2, p0, Lg4/g;->b:J

    iget-wide v4, p1, Lg4/g;->b:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_2d

    iget-object v2, p0, Lg4/g;->c:Ljava/lang/String;

    iget-object p1, p1, Lg4/g;->c:Ljava/lang/String;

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

    iget v0, p0, Lg4/g;->d:I

    if-nez v0, :cond_1b

    iget-wide v0, p0, Lg4/g;->a:J

    long-to-int v1, v0

    const/16 v0, 0x20f

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lg4/g;->b:J

    long-to-int v2, v1

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lg4/g;->c:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    iput v1, p0, Lg4/g;->d:I

    :cond_1b
    iget v0, p0, Lg4/g;->d:I

    return v0
.end method
