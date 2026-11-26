###### Class b7.g (b7.g)
.class public final Lb7/g;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:[Lb7/f;

.field public c:I


# direct methods
.method public varargs constructor <init>([Lb7/f;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb7/g;->b:[Lb7/f;

    array-length p1, p1

    iput p1, p0, Lb7/g;->a:I

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    if-eqz p1, :cond_1a

    const-class v0, Lb7/g;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eq v0, v1, :cond_f

    goto :goto_1a

    :cond_f
    check-cast p1, Lb7/g;

    iget-object v0, p0, Lb7/g;->b:[Lb7/f;

    iget-object p1, p1, Lb7/g;->b:[Lb7/f;

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_1a
    :goto_1a
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 3

    iget v0, p0, Lb7/g;->c:I

    if-nez v0, :cond_f

    iget-object v0, p0, Lb7/g;->b:[Lb7/f;

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    const/16 v1, 0x20f

    add-int/2addr v1, v0

    iput v1, p0, Lb7/g;->c:I

    :cond_f
    iget v0, p0, Lb7/g;->c:I

    return v0
.end method
