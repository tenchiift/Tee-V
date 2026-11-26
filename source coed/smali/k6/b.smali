###### Class k6.b (k6.b)
.class public final Lk6/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:I

.field public final d:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;II)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk6/b;->a:Ljava/lang/String;

    iput-object p2, p0, Lk6/b;->b:Ljava/lang/String;

    iput p3, p0, Lk6/b;->c:I

    iput p4, p0, Lk6/b;->d:I

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lk6/b;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lk6/b;

    iget v1, p0, Lk6/b;->c:I

    iget v3, p1, Lk6/b;->c:I

    if-ne v1, v3, :cond_2d

    iget v1, p0, Lk6/b;->d:I

    iget v3, p1, Lk6/b;->d:I

    if-ne v1, v3, :cond_2d

    iget-object v1, p0, Lk6/b;->a:Ljava/lang/String;

    iget-object v3, p1, Lk6/b;->a:Ljava/lang/String;

    invoke-static {v1, v3}, Lp9/e;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2d

    iget-object v1, p0, Lk6/b;->b:Ljava/lang/String;

    iget-object p1, p1, Lk6/b;->b:Ljava/lang/String;

    invoke-static {v1, p1}, Lp9/e;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2d

    return v0

    :cond_2d
    return v2
.end method

.method public final hashCode()I
    .registers 6

    iget v0, p0, Lk6/b;->c:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lk6/b;->d:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lk6/b;->a:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    iget-object v4, p0, Lk6/b;->b:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x2

    aput-object v0, v2, v3

    const/4 v0, 0x3

    aput-object v1, v2, v0

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
