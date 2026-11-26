###### Class j$.util.concurrent.p (j$.util.concurrent.p)
.class public Lj$/util/concurrent/p;
.super Ljava/lang/Object;


# instance fields
.field public a:[Lj$/util/concurrent/l;

.field public b:Lj$/util/concurrent/l;

.field public c:Lj$/util/concurrent/o;

.field public d:Lj$/util/concurrent/o;

.field public e:I

.field public f:I

.field public g:I

.field public final h:I


# direct methods
.method public constructor <init>([Lj$/util/concurrent/l;III)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/util/concurrent/p;->a:[Lj$/util/concurrent/l;

    iput p2, p0, Lj$/util/concurrent/p;->h:I

    iput p3, p0, Lj$/util/concurrent/p;->e:I

    iput p3, p0, Lj$/util/concurrent/p;->f:I

    iput p4, p0, Lj$/util/concurrent/p;->g:I

    const/4 p1, 0x0

    iput-object p1, p0, Lj$/util/concurrent/p;->b:Lj$/util/concurrent/l;

    return-void
.end method


# virtual methods
.method public final a()Lj$/util/concurrent/l;
    .registers 7

    iget-object v0, p0, Lj$/util/concurrent/p;->b:Lj$/util/concurrent/l;

    if-eqz v0, :cond_6

    iget-object v0, v0, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    :cond_6
    :goto_6
    if-eqz v0, :cond_b

    iput-object v0, p0, Lj$/util/concurrent/p;->b:Lj$/util/concurrent/l;

    return-object v0

    :cond_b
    iget v0, p0, Lj$/util/concurrent/p;->f:I

    iget v1, p0, Lj$/util/concurrent/p;->g:I

    const/4 v2, 0x0

    if-ge v0, v1, :cond_a8

    iget-object v0, p0, Lj$/util/concurrent/p;->a:[Lj$/util/concurrent/l;

    if-eqz v0, :cond_a8

    array-length v1, v0

    iget v3, p0, Lj$/util/concurrent/p;->e:I

    if-le v1, v3, :cond_a8

    if-gez v3, :cond_1f

    goto/16 :goto_a8

    :cond_1f
    invoke-static {v0, v3}, Lj$/util/concurrent/ConcurrentHashMap;->k([Lj$/util/concurrent/l;I)Lj$/util/concurrent/l;

    move-result-object v4

    if-eqz v4, :cond_5a

    iget v5, v4, Lj$/util/concurrent/l;->a:I

    if-gez v5, :cond_5a

    instance-of v5, v4, Lj$/util/concurrent/g;

    if-eqz v5, :cond_4f

    check-cast v4, Lj$/util/concurrent/g;

    iget-object v4, v4, Lj$/util/concurrent/g;->e:[Lj$/util/concurrent/l;

    iput-object v4, p0, Lj$/util/concurrent/p;->a:[Lj$/util/concurrent/l;

    iget-object v4, p0, Lj$/util/concurrent/p;->d:Lj$/util/concurrent/o;

    if-eqz v4, :cond_3c

    iget-object v5, v4, Lj$/util/concurrent/o;->d:Lj$/util/concurrent/o;

    iput-object v5, p0, Lj$/util/concurrent/p;->d:Lj$/util/concurrent/o;

    goto :goto_41

    :cond_3c
    new-instance v4, Lj$/util/concurrent/o;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    :goto_41
    iput-object v0, v4, Lj$/util/concurrent/o;->c:[Lj$/util/concurrent/l;

    iput v1, v4, Lj$/util/concurrent/o;->a:I

    iput v3, v4, Lj$/util/concurrent/o;->b:I

    iget-object v0, p0, Lj$/util/concurrent/p;->c:Lj$/util/concurrent/o;

    iput-object v0, v4, Lj$/util/concurrent/o;->d:Lj$/util/concurrent/o;

    iput-object v4, p0, Lj$/util/concurrent/p;->c:Lj$/util/concurrent/o;

    move-object v0, v2

    goto :goto_6

    :cond_4f
    instance-of v0, v4, Lj$/util/concurrent/q;

    if-eqz v0, :cond_58

    check-cast v4, Lj$/util/concurrent/q;

    iget-object v0, v4, Lj$/util/concurrent/q;->f:Lj$/util/concurrent/r;

    goto :goto_5b

    :cond_58
    move-object v0, v2

    goto :goto_5b

    :cond_5a
    move-object v0, v4

    :goto_5b
    iget-object v4, p0, Lj$/util/concurrent/p;->c:Lj$/util/concurrent/o;

    if-eqz v4, :cond_97

    :goto_5f
    iget-object v3, p0, Lj$/util/concurrent/p;->c:Lj$/util/concurrent/o;

    if-eqz v3, :cond_82

    iget v4, p0, Lj$/util/concurrent/p;->e:I

    iget v5, v3, Lj$/util/concurrent/o;->a:I

    add-int/2addr v4, v5

    iput v4, p0, Lj$/util/concurrent/p;->e:I

    if-lt v4, v1, :cond_82

    iget v1, v3, Lj$/util/concurrent/o;->b:I

    iput v1, p0, Lj$/util/concurrent/p;->e:I

    iget-object v1, v3, Lj$/util/concurrent/o;->c:[Lj$/util/concurrent/l;

    iput-object v1, p0, Lj$/util/concurrent/p;->a:[Lj$/util/concurrent/l;

    iput-object v2, v3, Lj$/util/concurrent/o;->c:[Lj$/util/concurrent/l;

    iget-object v1, v3, Lj$/util/concurrent/o;->d:Lj$/util/concurrent/o;

    iget-object v4, p0, Lj$/util/concurrent/p;->d:Lj$/util/concurrent/o;

    iput-object v4, v3, Lj$/util/concurrent/o;->d:Lj$/util/concurrent/o;

    iput-object v1, p0, Lj$/util/concurrent/p;->c:Lj$/util/concurrent/o;

    iput-object v3, p0, Lj$/util/concurrent/p;->d:Lj$/util/concurrent/o;

    move v1, v5

    goto :goto_5f

    :cond_82
    if-nez v3, :cond_6

    iget v2, p0, Lj$/util/concurrent/p;->e:I

    iget v3, p0, Lj$/util/concurrent/p;->h:I

    add-int/2addr v2, v3

    iput v2, p0, Lj$/util/concurrent/p;->e:I

    if-lt v2, v1, :cond_6

    iget v1, p0, Lj$/util/concurrent/p;->f:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lj$/util/concurrent/p;->f:I

    iput v1, p0, Lj$/util/concurrent/p;->e:I

    goto/16 :goto_6

    :cond_97
    iget v2, p0, Lj$/util/concurrent/p;->h:I

    add-int/2addr v3, v2

    iput v3, p0, Lj$/util/concurrent/p;->e:I

    if-lt v3, v1, :cond_6

    iget v1, p0, Lj$/util/concurrent/p;->f:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lj$/util/concurrent/p;->f:I

    iput v1, p0, Lj$/util/concurrent/p;->e:I

    goto/16 :goto_6

    :cond_a8
    :goto_a8
    iput-object v2, p0, Lj$/util/concurrent/p;->b:Lj$/util/concurrent/l;

    return-object v2
.end method
