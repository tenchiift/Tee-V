###### Class mg.o (mg.o)
.class public final Lmg/o;
.super Ljava/lang/Object;


# instance fields
.field public final a:Z

.field public final b:Z

.field public final c:Z

.field public final d:Z

.field public e:Ljava/lang/String;


# direct methods
.method public constructor <init>(I)V
    .registers 7

    and-int/lit8 v0, p1, 0x1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    goto :goto_9

    :cond_8
    const/4 v0, 0x1

    :goto_9
    and-int/lit8 v3, p1, 0x2

    if-eqz v3, :cond_f

    const/4 v3, 0x0

    goto :goto_10

    :cond_f
    const/4 v3, 0x1

    :goto_10
    and-int/lit8 v4, p1, 0x4

    if-eqz v4, :cond_16

    const/4 v4, 0x0

    goto :goto_17

    :cond_16
    const/4 v4, 0x1

    :goto_17
    and-int/lit8 p1, p1, 0x8

    if-eqz p1, :cond_1c

    const/4 v1, 0x0

    :cond_1c
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean v0, p0, Lmg/o;->a:Z

    iput-boolean v3, p0, Lmg/o;->b:Z

    iput-boolean v4, p0, Lmg/o;->c:Z

    iput-boolean v1, p0, Lmg/o;->d:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lmg/o;->e:Ljava/lang/String;

    return-void
.end method
