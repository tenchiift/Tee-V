###### Class e1.h (e1.h)
.class public final Le1/h;
.super Ljava/lang/Object;


# static fields
.field public static final d:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lf1/a;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final a:I

.field public final b:Landroidx/emoji2/text/h;

.field public volatile c:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Le1/h;->d:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>(Landroidx/emoji2/text/h;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Le1/h;->c:I

    iput-object p1, p0, Le1/h;->b:Landroidx/emoji2/text/h;

    iput p2, p0, Le1/h;->a:I

    return-void
.end method


# virtual methods
.method public final a(I)I
    .registers 5

    invoke-virtual {p0}, Le1/h;->b()Lf1/a;

    move-result-object v0

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Lf1/c;->a(I)I

    move-result v1

    if-eqz v1, :cond_20

    iget-object v2, v0, Lf1/c;->b:Ljava/nio/ByteBuffer;

    iget v0, v0, Lf1/c;->a:I

    add-int/2addr v1, v0

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x4

    mul-int/lit8 p1, p1, 0x4

    add-int/2addr p1, v0

    invoke-virtual {v2, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    return p1

    :cond_20
    const/4 p1, 0x0

    return p1
.end method

.method public final b()Lf1/a;
    .registers 5

    sget-object v0, Le1/h;->d:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf1/a;

    if-nez v1, :cond_12

    new-instance v1, Lf1/a;

    invoke-direct {v1}, Lf1/a;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_12
    iget-object v0, p0, Le1/h;->b:Landroidx/emoji2/text/h;

    iget-object v0, v0, Landroidx/emoji2/text/h;->a:Lf1/b;

    const/4 v2, 0x6

    invoke-virtual {v0, v2}, Lf1/c;->a(I)I

    move-result v2

    if-eqz v2, :cond_54

    iget v3, v0, Lf1/c;->a:I

    add-int/2addr v2, v3

    iget-object v3, v0, Lf1/c;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v3

    add-int/2addr v3, v2

    add-int/lit8 v3, v3, 0x4

    iget v2, p0, Le1/h;->a:I

    mul-int/lit8 v2, v2, 0x4

    add-int/2addr v2, v3

    iget-object v3, v0, Lf1/c;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v3

    add-int/2addr v3, v2

    iget-object v0, v0, Lf1/c;->b:Ljava/nio/ByteBuffer;

    iput-object v0, v1, Lf1/c;->b:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_4d

    iput v3, v1, Lf1/c;->a:I

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    sub-int/2addr v3, v0

    iput v3, v1, Lf1/c;->c:I

    iget-object v0, v1, Lf1/c;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v0

    iput v0, v1, Lf1/c;->d:I

    return-object v1

    :cond_4d
    const/4 v0, 0x0

    iput v0, v1, Lf1/c;->a:I

    iput v0, v1, Lf1/c;->c:I

    iput v0, v1, Lf1/c;->d:I

    :cond_54
    return-object v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", id:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Le1/h;->b()Lf1/a;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lf1/c;->a(I)I

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_27

    iget-object v4, v1, Lf1/c;->b:Ljava/nio/ByteBuffer;

    iget v1, v1, Lf1/c;->a:I

    add-int/2addr v2, v1

    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    goto :goto_28

    :cond_27
    const/4 v1, 0x0

    :goto_28
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", codepoints:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Le1/h;->b()Lf1/a;

    move-result-object v1

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Lf1/c;->a(I)I

    move-result v2

    if-eqz v2, :cond_51

    iget v4, v1, Lf1/c;->a:I

    add-int/2addr v2, v4

    iget-object v4, v1, Lf1/c;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v4

    add-int/2addr v4, v2

    iget-object v1, v1, Lf1/c;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    goto :goto_52

    :cond_51
    const/4 v1, 0x0

    :goto_52
    if-ge v3, v1, :cond_67

    invoke-virtual {p0, v3}, Le1/h;->a(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_52

    :cond_67
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
