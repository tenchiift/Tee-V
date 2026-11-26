###### Class fe.h (fe.h)
.class public final Lfe/h;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic a:I


# direct methods
.method public constructor <init>(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lfe/h;->a:I

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 6

    check-cast p1, [B

    check-cast p2, [B

    iget v0, p0, Lfe/h;->a:I

    :goto_6
    array-length v1, p1

    if-ge v0, v1, :cond_1b

    array-length v1, p2

    if-ge v0, v1, :cond_1b

    aget-byte v1, p1, v0

    aget-byte v2, p2, v0

    if-eq v1, v2, :cond_18

    and-int/lit16 p1, v1, 0xff

    and-int/lit16 p2, v2, 0xff

    :goto_16
    sub-int/2addr p1, p2

    return p1

    :cond_18
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_1b
    array-length p1, p1

    array-length p2, p2

    goto :goto_16
.end method
