###### Class a7.d (a7.d)
.class public final La7/d;
.super Ljava/lang/Object;


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public f:I

.field public g:Z

.field public h:I

.field public i:Z

.field public final j:I

.field public k:I

.field public l:I

.field public m:I

.field public n:I

.field public o:F

.field public p:I

.field public q:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, La7/d;->a:Ljava/lang/String;

    iput-object v0, p0, La7/d;->b:Ljava/lang/String;

    sget-object v1, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    iput-object v1, p0, La7/d;->c:Ljava/util/Set;

    iput-object v0, p0, La7/d;->d:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p0, La7/d;->e:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, La7/d;->g:Z

    iput-boolean v0, p0, La7/d;->i:Z

    const/4 v1, -0x1

    iput v1, p0, La7/d;->j:I

    iput v1, p0, La7/d;->k:I

    iput v1, p0, La7/d;->l:I

    iput v1, p0, La7/d;->m:I

    iput v1, p0, La7/d;->n:I

    iput v1, p0, La7/d;->p:I

    iput-boolean v0, p0, La7/d;->q:Z

    return-void
.end method

.method public static a(ILjava/lang/String;ILjava/lang/String;)I
    .registers 5

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    const/4 v0, -0x1

    if-ne p0, v0, :cond_a

    goto :goto_13

    :cond_a
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    add-int/2addr p0, p2

    return p0

    :cond_12
    return v0

    :cond_13
    :goto_13
    return p0
.end method
