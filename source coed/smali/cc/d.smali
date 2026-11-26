###### Class cc.d (cc.d)
.class public final Lcc/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Comparable;


# static fields
.field public static final b:Lcc/d;


# instance fields
.field public final a:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcc/d;

    invoke-direct {v0}, Lcc/d;-><init>()V

    sput-object v0, Lcc/d;->b:Lcc/d;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x20200

    iput v0, p0, Lcc/d;->a:I

    return-void
.end method


# virtual methods
.method public final compareTo(Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lcc/d;

    iget v0, p0, Lcc/d;->a:I

    iget p1, p1, Lcc/d;->a:I

    sub-int/2addr v0, p1

    return v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcc/d;

    if-eqz v1, :cond_b

    check-cast p1, Lcc/d;

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    const/4 v1, 0x0

    if-nez p1, :cond_10

    return v1

    :cond_10
    iget v2, p0, Lcc/d;->a:I

    iget p1, p1, Lcc/d;->a:I

    if-ne v2, p1, :cond_17

    return v0

    :cond_17
    return v1
.end method

.method public final hashCode()I
    .registers 2

    iget v0, p0, Lcc/d;->a:I

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "2.2.0"

    return-object v0
.end method
