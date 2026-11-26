###### Class nh.f (nh.f)
.class public final Lnh/f;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lag/z;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lag/z<",
            "Ljava/lang/String;",
            "Lnh/f$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lag/z;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lag/z;-><init>(I)V

    iput-object v0, p0, Lnh/f;->a:Lag/z;

    return-void
.end method


# virtual methods
.method public final a(Lng/e;)Z
    .registers 10

    iget-object v0, p0, Lnh/f;->a:Lag/z;

    iget-object p1, p1, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnh/f$a;

    if-nez p1, :cond_d

    goto :goto_33

    :cond_d
    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-wide v0, p1, Lnh/f$a;->b:J

    sget-object v2, Lkg/g3;->N:Lkg/g3;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lkg/g3;->t(Z)J

    move-result-wide v4

    long-to-int v2, v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v4

    add-long/2addr v4, v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v0, v6

    cmp-long v2, v4, v0

    if-gez v2, :cond_2e

    goto :goto_33

    :cond_2e
    iget p1, p1, Lnh/f$a;->a:I

    if-lt p1, v3, :cond_33

    return v3

    :cond_33
    :goto_33
    const/4 p1, 0x0

    return p1
.end method

###### Class nh.f.a (nh.f$a)
.class public final Lnh/f$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:I

.field public b:J


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lnh/f$a;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput p1, p0, Lnh/f$a;->a:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lnh/f$a;->b:J

    return-void
.end method
