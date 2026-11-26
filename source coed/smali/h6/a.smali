###### Class h6.a (h6.a)
.class public final Lh6/a;
.super Ljava/lang/Object;


# static fields
.field public static final c:Lh6/a;

.field public static final d:Lh6/a$a;


# instance fields
.field public final a:I

.field public final b:[Lh6/a$a;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lh6/a;

    const/4 v1, 0x0

    new-array v2, v1, [Lh6/a$a;

    invoke-direct {v0, v2}, Lh6/a;-><init>([Lh6/a$a;)V

    sput-object v0, Lh6/a;->c:Lh6/a;

    new-array v0, v1, [I

    new-array v2, v1, [Landroid/net/Uri;

    new-array v3, v1, [J

    invoke-static {v1, v1}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v0, v4}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    invoke-static {v0, v1, v4, v1}, Ljava/util/Arrays;->fill([IIII)V

    invoke-static {v1, v1}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v3

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    invoke-static {v3, v1, v4, v5, v6}, Ljava/util/Arrays;->fill([JIIJ)V

    invoke-static {v2, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/net/Uri;

    new-instance v4, Lh6/a$a;

    invoke-direct {v4, v1, v0, v2, v3}, Lh6/a$a;-><init>(I[I[Landroid/net/Uri;[J)V

    sput-object v4, Lh6/a;->d:Lh6/a$a;

    return-void
.end method

.method public constructor <init>([Lh6/a$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    array-length v0, p1

    iput v0, p0, Lh6/a;->a:I

    iput-object p1, p0, Lh6/a;->b:[Lh6/a$a;

    return-void
.end method


# virtual methods
.method public final a(I)Lh6/a$a;
    .registers 3

    if-gez p1, :cond_5

    sget-object p1, Lh6/a;->d:Lh6/a$a;

    return-object p1

    :cond_5
    iget-object v0, p0, Lh6/a;->b:[Lh6/a$a;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_3

    goto :goto_22

    :cond_3
    if-eqz p1, :cond_24

    const-class v0, Lh6/a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eq v0, v1, :cond_e

    goto :goto_24

    :cond_e
    check-cast p1, Lh6/a;

    sget v0, Ld7/j0;->a:I

    iget v0, p0, Lh6/a;->a:I

    iget v1, p1, Lh6/a;->a:I

    if-ne v0, v1, :cond_24

    iget-object v0, p0, Lh6/a;->b:[Lh6/a$a;

    iget-object p1, p1, Lh6/a;->b:[Lh6/a$a;

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_24

    :goto_22
    const/4 p1, 0x1

    return p1

    :cond_24
    :goto_24
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 4

    iget v0, p0, Lh6/a;->a:I

    mul-int/lit16 v0, v0, 0x3c1

    const-wide/16 v1, 0x0

    long-to-int v2, v1

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    long-to-int v2, v1

    add-int/2addr v0, v2

    mul-int/lit16 v0, v0, 0x3c1

    iget-object v1, p0, Lh6/a;->b:[Lh6/a$a;

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 12

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AdPlaybackState(adsId=null, adResumePositionUs=0, adGroups=["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_9
    iget-object v3, p0, Lh6/a;->b:[Lh6/a$a;

    array-length v4, v3

    const-string v5, "])"

    if-ge v2, v4, :cond_8f

    const-string v4, "adGroup(timeUs=0, ads=["

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v3, v2

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v4, 0x0

    :goto_1b
    aget-object v6, v3, v2

    iget-object v6, v6, Lh6/a$a;->c:[I

    array-length v6, v6

    const-string v7, ", "

    const/4 v8, 0x1

    if-ge v4, v6, :cond_81

    const-string v6, "ad(state="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v3, v2

    iget-object v6, v6, Lh6/a$a;->c:[I

    aget v6, v6, v4

    if-eqz v6, :cond_5b

    if-eq v6, v8, :cond_55

    const/4 v9, 0x2

    if-eq v6, v9, :cond_4f

    const/4 v9, 0x3

    if-eq v6, v9, :cond_49

    const/4 v9, 0x4

    if-eq v6, v9, :cond_43

    const/16 v6, 0x3f

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_60

    :cond_43
    const/16 v6, 0x21

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_60

    :cond_49
    const/16 v6, 0x50

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_60

    :cond_4f
    const/16 v6, 0x53

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_60

    :cond_55
    const/16 v6, 0x52

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_60

    :cond_5b
    const/16 v6, 0x5f

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_60
    const-string v6, ", durationUs="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v3, v2

    iget-object v6, v6, Lh6/a$a;->d:[J

    aget-wide v9, v6, v4

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v6, 0x29

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    aget-object v6, v3, v2

    iget-object v6, v6, Lh6/a$a;->c:[I

    array-length v6, v6

    sub-int/2addr v6, v8

    if-ge v4, v6, :cond_7e

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7e
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    :cond_81
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v3, v3

    sub-int/2addr v3, v8

    if-ge v2, v3, :cond_8b

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_8b
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_9

    :cond_8f
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class h6.a.C0240a (h6.a$a)
.class public final Lh6/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:I

.field public final b:[Landroid/net/Uri;

.field public final c:[I

.field public final d:[J


# direct methods
.method public constructor <init>(I[I[Landroid/net/Uri;[J)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    array-length v0, p2

    array-length v1, p3

    if-ne v0, v1, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    invoke-static {v0}, Ld7/a;->b(Z)V

    iput p1, p0, Lh6/a$a;->a:I

    iput-object p2, p0, Lh6/a$a;->c:[I

    iput-object p3, p0, Lh6/a$a;->b:[Landroid/net/Uri;

    iput-object p4, p0, Lh6/a$a;->d:[J

    return-void
.end method


# virtual methods
.method public final a(I)I
    .registers 5

    const/4 v0, 0x1

    add-int/2addr p1, v0

    :goto_2
    iget-object v1, p0, Lh6/a$a;->c:[I

    array-length v2, v1

    if-ge p1, v2, :cond_11

    aget v1, v1, p1

    if-eqz v1, :cond_11

    if-ne v1, v0, :cond_e

    goto :goto_11

    :cond_e
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_11
    :goto_11
    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    if-eqz p1, :cond_36

    const-class v1, Lh6/a$a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-eq v1, v2, :cond_f

    goto :goto_36

    :cond_f
    check-cast p1, Lh6/a$a;

    iget v1, p0, Lh6/a$a;->a:I

    iget v2, p1, Lh6/a$a;->a:I

    if-ne v1, v2, :cond_36

    iget-object v1, p0, Lh6/a$a;->b:[Landroid/net/Uri;

    iget-object v2, p1, Lh6/a$a;->b:[Landroid/net/Uri;

    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_36

    iget-object v1, p0, Lh6/a$a;->c:[I

    iget-object v2, p1, Lh6/a$a;->c:[I

    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v1

    if-eqz v1, :cond_36

    iget-object v1, p0, Lh6/a$a;->d:[J

    iget-object p1, p1, Lh6/a$a;->d:[J

    invoke-static {v1, p1}, Ljava/util/Arrays;->equals([J[J)Z

    move-result p1

    if-eqz p1, :cond_36

    return v0

    :cond_36
    :goto_36
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 4

    iget v0, p0, Lh6/a$a;->a:I

    mul-int/lit8 v0, v0, 0x1f

    const-wide/16 v1, 0x0

    long-to-int v2, v1

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lh6/a$a;->b:[Landroid/net/Uri;

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lh6/a$a;->c:[I

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([I)I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lh6/a$a;->d:[J

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([J)I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    return v0
.end method
