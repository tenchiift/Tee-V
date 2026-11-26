###### Class nh.a0 (nh.a0)
.class public final Lnh/a0;
.super Ljava/lang/Object;


# static fields
.field public static volatile a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lnh/a0$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lnh/a0;->a:Ljava/util/ArrayList;

    return-void
.end method

.method public static a(Lnh/a0$a;Lpc/a;)V
    .registers 8

    iget-object p0, p0, Lnh/a0$a;->a:Lfg/c;

    iget-object p0, p0, Lfg/c;->i:Ljava/lang/String;

    sget-object v0, Lnh/a0;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :cond_b
    :goto_b
    if-ge v2, v1, :cond_24

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lnh/a0$a;

    iget-object v4, v3, Lnh/a0$a;->a:Lfg/c;

    iget-object v4, v4, Lfg/c;->i:Ljava/lang/String;

    invoke-static {v4, p0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b

    const-wide/16 v4, 0x0

    iput-wide v4, v3, Lnh/a0$a;->c:J

    goto :goto_b

    :cond_24
    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    return-void
.end method

###### Class nh.a0.a (nh.a0$a)
.class public final Lnh/a0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Lfg/c;

.field public final b:J

.field public c:J


# direct methods
.method public constructor <init>(Lfg/c;J)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/a0$a;->a:Lfg/c;

    iput-wide p2, p0, Lnh/a0$a;->b:J

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    sget-wide v0, Lag/g0;->a:J

    add-long/2addr p1, v0

    iput-wide p1, p0, Lnh/a0$a;->c:J

    return-void
.end method
