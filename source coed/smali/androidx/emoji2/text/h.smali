###### Class androidx.emoji2.text.h (androidx.emoji2.text.h)
.class public final Landroidx/emoji2/text/h;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lf1/b;

.field public final b:[C

.field public final c:Landroidx/emoji2/text/h$a;

.field public final d:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>(Landroid/graphics/Typeface;Lf1/b;)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/emoji2/text/h;->d:Landroid/graphics/Typeface;

    iput-object p2, p0, Landroidx/emoji2/text/h;->a:Lf1/b;

    new-instance p1, Landroidx/emoji2/text/h$a;

    const/16 v0, 0x400

    invoke-direct {p1, v0}, Landroidx/emoji2/text/h$a;-><init>(I)V

    iput-object p1, p0, Landroidx/emoji2/text/h;->c:Landroidx/emoji2/text/h$a;

    const/4 p1, 0x6

    invoke-virtual {p2, p1}, Lf1/c;->a(I)I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_29

    iget v2, p2, Lf1/c;->a:I

    add-int/2addr v0, v2

    iget-object v2, p2, Lf1/c;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    add-int/2addr v2, v0

    iget-object v0, p2, Lf1/c;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    goto :goto_2a

    :cond_29
    const/4 v0, 0x0

    :goto_2a
    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [C

    iput-object v0, p0, Landroidx/emoji2/text/h;->b:[C

    invoke-virtual {p2, p1}, Lf1/c;->a(I)I

    move-result p1

    if-eqz p1, :cond_47

    iget v0, p2, Lf1/c;->a:I

    add-int/2addr p1, v0

    iget-object v0, p2, Lf1/c;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    add-int/2addr v0, p1

    iget-object p1, p2, Lf1/c;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    goto :goto_48

    :cond_47
    const/4 p1, 0x0

    :goto_48
    const/4 p2, 0x0

    :goto_49
    if-ge p2, p1, :cond_bb

    new-instance v0, Le1/h;

    invoke-direct {v0, p0, p2}, Le1/h;-><init>(Landroidx/emoji2/text/h;I)V

    invoke-virtual {v0}, Le1/h;->b()Lf1/a;

    move-result-object v2

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Lf1/c;->a(I)I

    move-result v3

    if-eqz v3, :cond_65

    iget-object v4, v2, Lf1/c;->b:Ljava/nio/ByteBuffer;

    iget v2, v2, Lf1/c;->a:I

    add-int/2addr v3, v2

    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    goto :goto_66

    :cond_65
    const/4 v2, 0x0

    :goto_66
    iget-object v3, p0, Landroidx/emoji2/text/h;->b:[C

    mul-int/lit8 v4, p2, 0x2

    invoke-static {v2, v3, v4}, Ljava/lang/Character;->toChars(I[CI)I

    invoke-virtual {v0}, Le1/h;->b()Lf1/a;

    move-result-object v2

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Lf1/c;->a(I)I

    move-result v4

    if-eqz v4, :cond_8a

    iget v5, v2, Lf1/c;->a:I

    add-int/2addr v4, v5

    iget-object v5, v2, Lf1/c;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v5, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v5

    add-int/2addr v5, v4

    iget-object v2, v2, Lf1/c;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    goto :goto_8b

    :cond_8a
    const/4 v2, 0x0

    :goto_8b
    const/4 v4, 0x1

    if-lez v2, :cond_90

    const/4 v2, 0x1

    goto :goto_91

    :cond_90
    const/4 v2, 0x0

    :goto_91
    const-string v5, "invalid metadata codepoint length"

    invoke-static {v5, v2}, Lcd/f;->f(Ljava/lang/String;Z)V

    iget-object v2, p0, Landroidx/emoji2/text/h;->c:Landroidx/emoji2/text/h$a;

    invoke-virtual {v0}, Le1/h;->b()Lf1/a;

    move-result-object v5

    invoke-virtual {v5, v3}, Lf1/c;->a(I)I

    move-result v3

    if-eqz v3, :cond_b3

    iget v6, v5, Lf1/c;->a:I

    add-int/2addr v3, v6

    iget-object v6, v5, Lf1/c;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v6, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v6

    add-int/2addr v6, v3

    iget-object v3, v5, Lf1/c;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, v6}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v3

    goto :goto_b4

    :cond_b3
    const/4 v3, 0x0

    :goto_b4
    sub-int/2addr v3, v4

    invoke-virtual {v2, v0, v1, v3}, Landroidx/emoji2/text/h$a;->a(Le1/h;II)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_49

    :cond_bb
    return-void
.end method

###### Class androidx.emoji2.text.h.a (androidx.emoji2.text.h$a)
.class public final Landroidx/emoji2/text/h$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroidx/emoji2/text/h$a;",
            ">;"
        }
    .end annotation
.end field

.field public b:Le1/h;


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroidx/emoji2/text/h$a;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0, p1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Landroidx/emoji2/text/h$a;->a:Landroid/util/SparseArray;

    return-void
.end method


# virtual methods
.method public final a(Le1/h;II)V
    .registers 7

    invoke-virtual {p1, p2}, Le1/h;->a(I)I

    move-result v0

    iget-object v1, p0, Landroidx/emoji2/text/h$a;->a:Landroid/util/SparseArray;

    if-nez v1, :cond_a

    const/4 v0, 0x0

    goto :goto_10

    :cond_a
    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/emoji2/text/h$a;

    :goto_10
    if-nez v0, :cond_1e

    new-instance v0, Landroidx/emoji2/text/h$a;

    invoke-direct {v0}, Landroidx/emoji2/text/h$a;-><init>()V

    invoke-virtual {p1, p2}, Le1/h;->a(I)I

    move-result v2

    invoke-virtual {v1, v2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_1e
    if-le p3, p2, :cond_26

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {v0, p1, p2, p3}, Landroidx/emoji2/text/h$a;->a(Le1/h;II)V

    return-void

    :cond_26
    iput-object p1, v0, Landroidx/emoji2/text/h$a;->b:Le1/h;

    return-void
.end method
