###### Class k2.c (k2.c)
.class public final Lk2/c;
.super Ljava/lang/Object;


# static fields
.field public static final i:Lk2/c;


# instance fields
.field public a:Lk2/l;

.field public b:Z

.field public c:Z

.field public d:Z

.field public e:Z

.field public f:J

.field public g:J

.field public h:Lk2/d;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lk2/d;

    invoke-direct {v0}, Lk2/d;-><init>()V

    new-instance v1, Lk2/c;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sget-object v2, Lk2/l;->a:Lk2/l;

    iput-object v2, v1, Lk2/c;->a:Lk2/l;

    const-wide/16 v3, -0x1

    iput-wide v3, v1, Lk2/c;->f:J

    iput-wide v3, v1, Lk2/c;->g:J

    new-instance v5, Lk2/d;

    invoke-direct {v5}, Lk2/d;-><init>()V

    iput-object v5, v1, Lk2/c;->h:Lk2/d;

    const/4 v5, 0x0

    iput-boolean v5, v1, Lk2/c;->b:Z

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    iput-boolean v5, v1, Lk2/c;->c:Z

    iput-object v2, v1, Lk2/c;->a:Lk2/l;

    iput-boolean v5, v1, Lk2/c;->d:Z

    iput-boolean v5, v1, Lk2/c;->e:Z

    const/16 v2, 0x18

    if-lt v6, v2, :cond_32

    iput-object v0, v1, Lk2/c;->h:Lk2/d;

    iput-wide v3, v1, Lk2/c;->f:J

    iput-wide v3, v1, Lk2/c;->g:J

    :cond_32
    sput-object v1, Lk2/c;->i:Lk2/c;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lk2/l;->a:Lk2/l;

    iput-object v0, p0, Lk2/c;->a:Lk2/l;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lk2/c;->f:J

    iput-wide v0, p0, Lk2/c;->g:J

    new-instance v0, Lk2/d;

    invoke-direct {v0}, Lk2/d;-><init>()V

    iput-object v0, p0, Lk2/c;->h:Lk2/d;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 8

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    const/4 v0, 0x0

    if-eqz p1, :cond_50

    const-class v1, Lk2/c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-eq v1, v2, :cond_10

    goto :goto_50

    :cond_10
    check-cast p1, Lk2/c;

    iget-boolean v1, p0, Lk2/c;->b:Z

    iget-boolean v2, p1, Lk2/c;->b:Z

    if-eq v1, v2, :cond_19

    return v0

    :cond_19
    iget-boolean v1, p0, Lk2/c;->c:Z

    iget-boolean v2, p1, Lk2/c;->c:Z

    if-eq v1, v2, :cond_20

    return v0

    :cond_20
    iget-boolean v1, p0, Lk2/c;->d:Z

    iget-boolean v2, p1, Lk2/c;->d:Z

    if-eq v1, v2, :cond_27

    return v0

    :cond_27
    iget-boolean v1, p0, Lk2/c;->e:Z

    iget-boolean v2, p1, Lk2/c;->e:Z

    if-eq v1, v2, :cond_2e

    return v0

    :cond_2e
    iget-wide v1, p0, Lk2/c;->f:J

    iget-wide v3, p1, Lk2/c;->f:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_37

    return v0

    :cond_37
    iget-wide v1, p0, Lk2/c;->g:J

    iget-wide v3, p1, Lk2/c;->g:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_40

    return v0

    :cond_40
    iget-object v1, p0, Lk2/c;->a:Lk2/l;

    iget-object v2, p1, Lk2/c;->a:Lk2/l;

    if-eq v1, v2, :cond_47

    return v0

    :cond_47
    iget-object v0, p0, Lk2/c;->h:Lk2/d;

    iget-object p1, p1, Lk2/c;->h:Lk2/d;

    invoke-virtual {v0, p1}, Lk2/d;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_50
    :goto_50
    return v0
.end method

.method public final hashCode()I
    .registers 7

    iget-object v0, p0, Lk2/c;->a:Lk2/l;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lk2/c;->b:Z

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lk2/c;->c:Z

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lk2/c;->d:Z

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lk2/c;->e:Z

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lk2/c;->f:J

    const/16 v3, 0x20

    ushr-long v4, v1, v3

    xor-long/2addr v1, v4

    long-to-int v2, v1

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lk2/c;->g:J

    ushr-long v3, v1, v3

    xor-long/2addr v1, v3

    long-to-int v2, v1

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lk2/c;->h:Lk2/d;

    iget-object v1, v1, Lk2/d;->a:Ljava/util/HashSet;

    invoke-interface {v1}, Ljava/util/Set;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method
