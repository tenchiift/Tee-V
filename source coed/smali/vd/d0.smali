###### Class vd.d0 (vd.d0)
.class public final Lvd/d0;
.super Ljava/lang/Object;


# instance fields
.field public final a:[B

.field public b:I

.field public c:I

.field public d:Z

.field public final e:Z

.field public f:Lvd/d0;

.field public g:Lvd/d0;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x2000

    new-array v0, v0, [B

    iput-object v0, p0, Lvd/d0;->a:[B

    const/4 v0, 0x1

    iput-boolean v0, p0, Lvd/d0;->e:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lvd/d0;->d:Z

    return-void
.end method

.method public constructor <init>([BIIZZ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvd/d0;->a:[B

    iput p2, p0, Lvd/d0;->b:I

    iput p3, p0, Lvd/d0;->c:I

    iput-boolean p4, p0, Lvd/d0;->d:Z

    iput-boolean p5, p0, Lvd/d0;->e:Z

    return-void
.end method


# virtual methods
.method public final a()Lvd/d0;
    .registers 5

    iget-object v0, p0, Lvd/d0;->f:Lvd/d0;

    const/4 v1, 0x0

    if-eq v0, p0, :cond_7

    move-object v2, v0

    goto :goto_8

    :cond_7
    move-object v2, v1

    :goto_8
    iget-object v3, p0, Lvd/d0;->g:Lvd/d0;

    iput-object v0, v3, Lvd/d0;->f:Lvd/d0;

    iget-object v0, p0, Lvd/d0;->f:Lvd/d0;

    iput-object v3, v0, Lvd/d0;->g:Lvd/d0;

    iput-object v1, p0, Lvd/d0;->f:Lvd/d0;

    iput-object v1, p0, Lvd/d0;->g:Lvd/d0;

    return-object v2
.end method

.method public final b(Lvd/d0;)V
    .registers 3

    iput-object p0, p1, Lvd/d0;->g:Lvd/d0;

    iget-object v0, p0, Lvd/d0;->f:Lvd/d0;

    iput-object v0, p1, Lvd/d0;->f:Lvd/d0;

    iget-object v0, p0, Lvd/d0;->f:Lvd/d0;

    iput-object p1, v0, Lvd/d0;->g:Lvd/d0;

    iput-object p1, p0, Lvd/d0;->f:Lvd/d0;

    return-void
.end method

.method public final c()Lvd/d0;
    .registers 8

    const/4 v0, 0x1

    iput-boolean v0, p0, Lvd/d0;->d:Z

    new-instance v1, Lvd/d0;

    iget v3, p0, Lvd/d0;->b:I

    iget v4, p0, Lvd/d0;->c:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    iget-object v2, p0, Lvd/d0;->a:[B

    invoke-direct/range {v1 .. v6}, Lvd/d0;-><init>([BIIZZ)V

    return-object v1
.end method

.method public final d(Lvd/d0;I)V
    .registers 8

    iget-boolean v0, p1, Lvd/d0;->e:Z

    iget-object v1, p1, Lvd/d0;->a:[B

    if-eqz v0, :cond_47

    iget v0, p1, Lvd/d0;->c:I

    add-int v2, v0, p2

    const/16 v3, 0x2000

    if-le v2, v3, :cond_31

    iget-boolean v4, p1, Lvd/d0;->d:Z

    if-nez v4, :cond_2b

    iget v4, p1, Lvd/d0;->b:I

    sub-int/2addr v2, v4

    if-gt v2, v3, :cond_25

    invoke-static {v1, v4, v1, v0}, La8/d;->e([BI[BI)V

    iget v0, p1, Lvd/d0;->c:I

    iget v2, p1, Lvd/d0;->b:I

    sub-int/2addr v0, v2

    iput v0, p1, Lvd/d0;->c:I

    const/4 v0, 0x0

    iput v0, p1, Lvd/d0;->b:I

    goto :goto_31

    :cond_25
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    :cond_2b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    :cond_31
    :goto_31
    iget v0, p1, Lvd/d0;->c:I

    iget v2, p0, Lvd/d0;->b:I

    add-int v3, v2, p2

    iget-object v4, p0, Lvd/d0;->a:[B

    invoke-static {v4, v0, v2, v1, v3}, La8/d;->c([BII[BI)V

    iget v0, p1, Lvd/d0;->c:I

    add-int/2addr v0, p2

    iput v0, p1, Lvd/d0;->c:I

    iget p1, p0, Lvd/d0;->b:I

    add-int/2addr p1, p2

    iput p1, p0, Lvd/d0;->b:I

    return-void

    :cond_47
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "only owner can write"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
