###### Class dg.a (dg.a)
.class public final Ldg/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public b:Ljava/lang/String;

.field public c:Z

.field public d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public final f:Z


# direct methods
.method public constructor <init>(ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ldg/a;->a:I

    iput-object p2, p0, Ldg/a;->b:Ljava/lang/String;

    iput-boolean p3, p0, Ldg/a;->c:Z

    iput-object p4, p0, Ldg/a;->d:Ljava/lang/String;

    iput-object p5, p0, Ldg/a;->e:Ljava/lang/String;

    if-nez p1, :cond_11

    const/4 p1, 0x1

    goto :goto_12

    :cond_11
    const/4 p1, 0x0

    :goto_12
    iput-boolean p1, p0, Ldg/a;->f:Z

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;IIZ)V
    .registers 11

    and-int/lit8 p3, p3, 0x4

    if-eqz p3, :cond_7

    const/4 p4, 0x0

    const/4 v3, 0x0

    goto :goto_8

    :cond_7
    move v3, p4

    :goto_8
    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v2, p1

    move v1, p2

    invoke-direct/range {v0 .. v5}, Ldg/a;-><init>(ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
