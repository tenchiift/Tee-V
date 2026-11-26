###### Class g5.a (g5.a)
.class public final Lg5/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lg5/a;->a:I

    iput p2, p0, Lg5/a;->b:I

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_3

    goto :goto_16

    :cond_3
    instance-of v0, p1, Lg5/a;

    if-nez v0, :cond_8

    goto :goto_18

    :cond_8
    check-cast p1, Lg5/a;

    iget v0, p0, Lg5/a;->a:I

    iget v1, p1, Lg5/a;->a:I

    if-ne v0, v1, :cond_18

    iget v0, p0, Lg5/a;->b:I

    iget p1, p1, Lg5/a;->b:I

    if-ne v0, p1, :cond_18

    :goto_16
    const/4 p1, 0x1

    return p1

    :cond_18
    :goto_18
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 3

    const/16 v0, 0x3fd1

    iget v1, p0, Lg5/a;->a:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lg5/a;->b:I

    add-int/2addr v0, v1

    return v0
.end method
