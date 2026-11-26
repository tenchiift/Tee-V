###### Class za.h (za.h)
.class public abstract Lza/h;
.super Ljava/lang/Object;


# static fields
.field public static final e:Lza/h$a;


# instance fields
.field public final a:Landroid/util/SparseIntArray;

.field public final b:Landroid/util/SparseIntArray;

.field public c:Z

.field public d:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lza/h$a;

    invoke-direct {v0}, Lza/h;-><init>()V

    sput-object v0, Lza/h;->e:Lza/h$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lza/h;->a:Landroid/util/SparseIntArray;

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lza/h;->b:Landroid/util/SparseIntArray;

    return-void
.end method


# virtual methods
.method public final a(II)I
    .registers 6

    iget-boolean v0, p0, Lza/h;->c:Z

    if-nez v0, :cond_9

    invoke-virtual {p0, p1, p2}, Lza/h;->c(II)I

    move-result p1

    return p1

    :cond_9
    iget-object v0, p0, Lza/h;->a:Landroid/util/SparseIntArray;

    const/4 v1, -0x1

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result v2

    if-eq v2, v1, :cond_13

    return v2

    :cond_13
    invoke-virtual {p0, p1, p2}, Lza/h;->c(II)I

    move-result p2

    invoke-virtual {v0, p1, p2}, Landroid/util/SparseIntArray;->put(II)V

    return p2
.end method

.method public abstract b(II)I
.end method

.method public abstract c(II)I
.end method

###### Class za.h.a (za.h$a)
.class public final Lza/h$a;
.super Lza/h;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# virtual methods
.method public final b(II)I
    .registers 3

    div-int/2addr p1, p2

    return p1
.end method

.method public final c(II)I
    .registers 3

    rem-int/2addr p1, p2

    return p1
.end method
