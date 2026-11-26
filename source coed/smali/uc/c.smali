###### Class uc.c (uc.c)
.class public final Luc/c;
.super Luc/a;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Luc/c;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Luc/a;-><init>(CC)V

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    instance-of v0, p1, Luc/c;

    if-eqz v0, :cond_28

    iget-char v0, p0, Luc/a;->a:C

    iget-char v1, p0, Luc/a;->b:C

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v2

    if-lez v2, :cond_1c

    move-object v2, p1

    check-cast v2, Luc/c;

    iget-char v3, v2, Luc/a;->a:C

    iget-char v2, v2, Luc/a;->b:C

    invoke-static {v3, v2}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v2

    if-lez v2, :cond_1c

    goto :goto_26

    :cond_1c
    check-cast p1, Luc/c;

    iget-char v2, p1, Luc/a;->a:C

    if-ne v0, v2, :cond_28

    iget-char p1, p1, Luc/a;->b:C

    if-ne v1, p1, :cond_28

    :goto_26
    const/4 p1, 0x1

    return p1

    :cond_28
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 4

    iget-char v0, p0, Luc/a;->a:C

    iget-char v1, p0, Luc/a;->b:C

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v2

    if-lez v2, :cond_c

    const/4 v0, -0x1

    return v0

    :cond_c
    mul-int/lit8 v0, v0, 0x1f

    add-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-char v1, p0, Luc/a;->a:C

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ".."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-char v1, p0, Luc/a;->b:C

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
