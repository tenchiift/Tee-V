###### Class l5.w (l5.w)
.class public interface abstract Ll5/w;
.super Ljava/lang/Object;


# virtual methods
.method public abstract a(ILd7/x;)V
.end method

.method public abstract b(Lcom/google/android/exoplayer2/Format;)V
.end method

.method public abstract c(ILd7/x;)V
.end method

.method public abstract d(JIIILl5/w$a;)V
.end method

.method public abstract e(Lc7/g;IZ)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class l5.w.a (l5.w$a)
.class public final Ll5/w$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:I

.field public final b:[B

.field public final c:I

.field public final d:I


# direct methods
.method public constructor <init>(II[BI)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ll5/w$a;->a:I

    iput-object p3, p0, Ll5/w$a;->b:[B

    iput p2, p0, Ll5/w$a;->c:I

    iput p4, p0, Ll5/w$a;->d:I

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_2f

    const-class v2, Ll5/w$a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_10

    goto :goto_2f

    :cond_10
    check-cast p1, Ll5/w$a;

    iget v2, p0, Ll5/w$a;->a:I

    iget v3, p1, Ll5/w$a;->a:I

    if-ne v2, v3, :cond_2f

    iget v2, p0, Ll5/w$a;->c:I

    iget v3, p1, Ll5/w$a;->c:I

    if-ne v2, v3, :cond_2f

    iget v2, p0, Ll5/w$a;->d:I

    iget v3, p1, Ll5/w$a;->d:I

    if-ne v2, v3, :cond_2f

    iget-object v2, p0, Ll5/w$a;->b:[B

    iget-object p1, p1, Ll5/w$a;->b:[B

    invoke-static {v2, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-eqz p1, :cond_2f

    return v0

    :cond_2f
    :goto_2f
    return v1
.end method

.method public final hashCode()I
    .registers 3

    iget v0, p0, Ll5/w$a;->a:I

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Ll5/w$a;->b:[B

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget v0, p0, Ll5/w$a;->c:I

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget v0, p0, Ll5/w$a;->d:I

    add-int/2addr v1, v0

    return v1
.end method
