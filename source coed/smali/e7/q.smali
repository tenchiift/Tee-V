###### Class e7.q (e7.q)
.class public final Le7/q;
.super Ljava/lang/Object;


# static fields
.field public static final e:Le7/q;


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I

.field public final d:F


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Le7/q;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v1, v1}, Le7/q;-><init>(IFII)V

    sput-object v0, Le7/q;->e:Le7/q;

    return-void
.end method

.method public constructor <init>(IFII)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Le7/q;->a:I

    iput p3, p0, Le7/q;->b:I

    iput p4, p0, Le7/q;->c:I

    iput p2, p0, Le7/q;->d:F

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Le7/q;

    const/4 v2, 0x0

    if-eqz v1, :cond_26

    check-cast p1, Le7/q;

    iget v1, p0, Le7/q;->a:I

    iget v3, p1, Le7/q;->a:I

    if-ne v1, v3, :cond_26

    iget v1, p0, Le7/q;->b:I

    iget v3, p1, Le7/q;->b:I

    if-ne v1, v3, :cond_26

    iget v1, p0, Le7/q;->c:I

    iget v3, p1, Le7/q;->c:I

    if-ne v1, v3, :cond_26

    iget v1, p0, Le7/q;->d:F

    iget p1, p1, Le7/q;->d:F

    cmpl-float p1, v1, p1

    if-nez p1, :cond_26

    return v0

    :cond_26
    return v2
.end method

.method public final hashCode()I
    .registers 3

    const/16 v0, 0xd9

    iget v1, p0, Le7/q;->a:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Le7/q;->b:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Le7/q;->c:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Le7/q;->d:F

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method
