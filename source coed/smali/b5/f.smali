###### Class b5.f (b5.f)
.class public final Lb5/f;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I

.field public final d:I

.field public final e:I

.field public final f:J


# direct methods
.method public constructor <init>([B)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lb5/l;

    array-length v1, p1

    invoke-direct {v0, p1, v1}, Lb5/l;-><init>([BI)V

    const/16 p1, 0x88

    invoke-virtual {v0, p1}, Lb5/l;->i(I)V

    const/16 p1, 0x10

    invoke-virtual {v0, p1}, Lb5/l;->f(I)I

    move-result v1

    iput v1, p0, Lb5/f;->a:I

    invoke-virtual {v0, p1}, Lb5/l;->f(I)I

    move-result p1

    iput p1, p0, Lb5/f;->b:I

    const/16 p1, 0x18

    invoke-virtual {v0, p1}, Lb5/l;->f(I)I

    invoke-virtual {v0, p1}, Lb5/l;->f(I)I

    const/16 p1, 0x14

    invoke-virtual {v0, p1}, Lb5/l;->f(I)I

    move-result p1

    iput p1, p0, Lb5/f;->c:I

    const/4 p1, 0x3

    invoke-virtual {v0, p1}, Lb5/l;->f(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lb5/f;->d:I

    const/4 p1, 0x5

    invoke-virtual {v0, p1}, Lb5/l;->f(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lb5/f;->e:I

    const/16 p1, 0x24

    invoke-virtual {v0, p1}, Lb5/l;->f(I)I

    move-result p1

    int-to-long v0, p1

    iput-wide v0, p0, Lb5/f;->f:J

    return-void
.end method
