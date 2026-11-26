###### Class mg.n (mg.n)
.class public final Lmg/n;
.super Ljava/lang/Object;


# instance fields
.field public final a:Z

.field public final b:Z

.field public final c:Z

.field public final d:Z

.field public e:Ljava/lang/String;

.field public final f:Z


# direct methods
.method public constructor <init>(ZZZZZI)V
    .registers 9

    and-int/lit8 v0, p6, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    const/4 p1, 0x0

    :cond_6
    and-int/lit8 v0, p6, 0x2

    if-eqz v0, :cond_b

    const/4 p2, 0x0

    :cond_b
    and-int/lit8 v0, p6, 0x4

    if-eqz v0, :cond_10

    const/4 p3, 0x0

    :cond_10
    and-int/lit8 v0, p6, 0x8

    if-eqz v0, :cond_15

    const/4 p4, 0x0

    :cond_15
    and-int/lit8 p6, p6, 0x20

    if-eqz p6, :cond_1a

    const/4 p5, 0x0

    :cond_1a
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lmg/n;->a:Z

    iput-boolean p2, p0, Lmg/n;->b:Z

    iput-boolean p3, p0, Lmg/n;->c:Z

    iput-boolean p4, p0, Lmg/n;->d:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lmg/n;->e:Ljava/lang/String;

    iput-boolean p5, p0, Lmg/n;->f:Z

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 2

    iget-boolean v0, p0, Lmg/n;->a:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lmg/n;->c:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lmg/n;->d:Z

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method
