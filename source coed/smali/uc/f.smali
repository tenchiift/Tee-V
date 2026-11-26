###### Class uc.f (uc.f)
.class public final Luc/f;
.super Luc/d;


# static fields
.field public static final d:Luc/f;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Luc/f;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v1}, Luc/d;-><init>(III)V

    sput-object v0, Luc/f;->d:Luc/f;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x1

    const/16 v1, 0x8

    invoke-direct {p0, v0, v1, v0}, Luc/d;-><init>(III)V

    return-void
.end method


# virtual methods
.method public final a(I)Z
    .registers 3

    iget v0, p0, Luc/d;->a:I

    if-gt v0, p1, :cond_a

    iget v0, p0, Luc/d;->b:I

    if-gt p1, v0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    instance-of v0, p1, Luc/f;

    if-eqz v0, :cond_23

    invoke-virtual {p0}, Luc/f;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    move-object v0, p1

    check-cast v0, Luc/f;

    invoke-virtual {v0}, Luc/f;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_21

    :cond_13
    check-cast p1, Luc/f;

    iget v0, p1, Luc/d;->a:I

    iget v1, p0, Luc/d;->a:I

    if-ne v1, v0, :cond_23

    iget v0, p0, Luc/d;->b:I

    iget p1, p1, Luc/d;->b:I

    if-ne v0, p1, :cond_23

    :cond_21
    const/4 p1, 0x1

    return p1

    :cond_23
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 3

    invoke-virtual {p0}, Luc/f;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, -0x1

    return v0

    :cond_8
    iget v0, p0, Luc/d;->a:I

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Luc/d;->b:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final isEmpty()Z
    .registers 3

    iget v0, p0, Luc/d;->a:I

    iget v1, p0, Luc/d;->b:I

    if-le v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Luc/d;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ".."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Luc/d;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
