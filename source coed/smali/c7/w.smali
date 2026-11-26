###### Class c7.w (c7.w)
.class public interface abstract Lc7/w;
.super Ljava/lang/Object;

###### Class c7.w.a (c7.w$a)
.class public final Lc7/w$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I

.field public final d:I


# direct methods
.method public constructor <init>(IIII)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lc7/w$a;->a:I

    iput p2, p0, Lc7/w$a;->b:I

    iput p3, p0, Lc7/w$a;->c:I

    iput p4, p0, Lc7/w$a;->d:I

    return-void
.end method


# virtual methods
.method public final a(I)Z
    .registers 4

    const/4 v0, 0x1

    if-ne p1, v0, :cond_b

    iget p1, p0, Lc7/w$a;->a:I

    iget v1, p0, Lc7/w$a;->b:I

    sub-int/2addr p1, v1

    if-le p1, v0, :cond_13

    goto :goto_12

    :cond_b
    iget p1, p0, Lc7/w$a;->c:I

    iget v1, p0, Lc7/w$a;->d:I

    sub-int/2addr p1, v1

    if-le p1, v0, :cond_13

    :goto_12
    return v0

    :cond_13
    const/4 p1, 0x0

    return p1
.end method

###### Class c7.w.b (c7.w$b)
.class public final Lc7/w$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:I

.field public final b:J


# direct methods
.method public constructor <init>(IJ)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-ltz v2, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    invoke-static {v0}, Ld7/a;->b(Z)V

    iput p1, p0, Lc7/w$b;->a:I

    iput-wide p2, p0, Lc7/w$b;->b:J

    return-void
.end method

###### Class c7.w.c (c7.w$c)
.class public final Lc7/w$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:Ljava/io/IOException;

.field public final b:I


# direct methods
.method public constructor <init>(ILjava/io/IOException;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lc7/w$c;->a:Ljava/io/IOException;

    iput p1, p0, Lc7/w$c;->b:I

    return-void
.end method
