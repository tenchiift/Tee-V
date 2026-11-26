###### Class j$.util.c0 (j$.util.c0)
.class public final Lj$/util/c0;
.super Ljava/lang/Object;


# static fields
.field public static final c:Lj$/util/c0;


# instance fields
.field public final a:Z

.field public final b:D


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lj$/util/c0;

    invoke-direct {v0}, Lj$/util/c0;-><init>()V

    sput-object v0, Lj$/util/c0;->c:Lj$/util/c0;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lj$/util/c0;->a:Z

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    iput-wide v0, p0, Lj$/util/c0;->b:D

    return-void
.end method

.method public constructor <init>(D)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lj$/util/c0;->a:Z

    iput-wide p1, p0, Lj$/util/c0;->b:D

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    if-ne p0, p1, :cond_3

    goto :goto_1f

    :cond_3
    instance-of v0, p1, Lj$/util/c0;

    if-nez v0, :cond_8

    goto :goto_21

    :cond_8
    check-cast p1, Lj$/util/c0;

    iget-boolean v0, p1, Lj$/util/c0;->a:Z

    iget-boolean v1, p0, Lj$/util/c0;->a:Z

    if-eqz v1, :cond_1d

    if-eqz v0, :cond_1d

    iget-wide v0, p0, Lj$/util/c0;->b:D

    iget-wide v2, p1, Lj$/util/c0;->b:D

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Double;->compare(DD)I

    move-result p1

    if-nez p1, :cond_21

    goto :goto_1f

    :cond_1d
    if-ne v1, v0, :cond_21

    :goto_1f
    const/4 p1, 0x1

    return p1

    :cond_21
    :goto_21
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 5

    iget-boolean v0, p0, Lj$/util/c0;->a:Z

    if-eqz v0, :cond_11

    iget-wide v0, p0, Lj$/util/c0;->b:D

    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    const/16 v2, 0x20

    ushr-long v2, v0, v2

    xor-long/2addr v0, v2

    long-to-int v1, v0

    return v1

    :cond_11
    const/4 v0, 0x0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    iget-boolean v0, p0, Lj$/util/c0;->a:Z

    if-eqz v0, :cond_1a

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OptionalDouble["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lj$/util/c0;->b:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1a
    const-string v0, "OptionalDouble.empty"

    return-object v0
.end method
