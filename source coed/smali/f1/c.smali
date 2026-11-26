###### Class f1.c (f1.c)
.class public Lf1/c;
.super Ljava/lang/Object;


# instance fields
.field public a:I

.field public b:Ljava/nio/ByteBuffer;

.field public c:I

.field public d:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Ld7/j;->a:Ld7/j;

    if-nez v0, :cond_e

    new-instance v0, Ld7/j;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ld7/j;->a:Ld7/j;

    :cond_e
    return-void
.end method


# virtual methods
.method public final a(I)I
    .registers 4

    iget v0, p0, Lf1/c;->d:I

    if-ge p1, v0, :cond_e

    iget-object v0, p0, Lf1/c;->b:Ljava/nio/ByteBuffer;

    iget v1, p0, Lf1/c;->c:I

    add-int/2addr v1, p1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result p1

    return p1

    :cond_e
    const/4 p1, 0x0

    return p1
.end method
