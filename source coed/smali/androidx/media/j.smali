###### Class androidx.media.j (androidx.media.j)
.class public final Landroidx/media/j;
.super Ljava/lang/Object;


# instance fields
.field public a:Landroidx/media/m;


# direct methods
.method public constructor <init>(Ljava/lang/String;II)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_2c

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_24

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_1c

    new-instance v0, Landroidx/media/l;

    invoke-direct {v0, p1, p2, p3}, Landroidx/media/m;-><init>(Ljava/lang/String;II)V

    invoke-static {p2, p3, p1}, Landroidx/media/k;->a(IILjava/lang/String;)V

    iput-object v0, p0, Landroidx/media/j;->a:Landroidx/media/m;

    return-void

    :cond_1c
    new-instance v0, Landroidx/media/m;

    invoke-direct {v0, p1, p2, p3}, Landroidx/media/m;-><init>(Ljava/lang/String;II)V

    iput-object v0, p0, Landroidx/media/j;->a:Landroidx/media/m;

    return-void

    :cond_24
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "packageName should be nonempty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2c
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "package shouldn\'t be null"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    instance-of v0, p1, Landroidx/media/j;

    if-nez v0, :cond_a

    const/4 p1, 0x0

    return p1

    :cond_a
    iget-object v0, p0, Landroidx/media/j;->a:Landroidx/media/m;

    check-cast p1, Landroidx/media/j;

    iget-object p1, p1, Landroidx/media/j;->a:Landroidx/media/m;

    invoke-virtual {v0, p1}, Landroidx/media/m;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Landroidx/media/j;->a:Landroidx/media/m;

    invoke-virtual {v0}, Landroidx/media/m;->hashCode()I

    move-result v0

    return v0
.end method
