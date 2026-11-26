###### Class b5.g (b5.g)
.class public final Lb5/g;
.super Ljava/lang/Object;


# instance fields
.field public a:I

.field public b:[J


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x20

    new-array v0, v0, [J

    iput-object v0, p0, Lb5/g;->b:[J

    return-void
.end method


# virtual methods
.method public final a(I)J
    .registers 5

    if-ltz p1, :cond_b

    iget v0, p0, Lb5/g;->a:I

    if-ge p1, v0, :cond_b

    iget-object v0, p0, Lb5/g;->b:[J

    aget-wide v1, v0, p1

    return-wide v1

    :cond_b
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    const-string v1, "Invalid size "

    const-string v2, ", size is "

    invoke-static {p1, v1, v2}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v1, p0, Lb5/g;->a:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
