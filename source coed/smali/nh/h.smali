###### Class nh.h (nh.h)
.class public final Lnh/h;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lfg/c;

.field public b:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Lfg/c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/h;->a:Lfg/c;

    return-void
.end method

###### Class nh.h.a (nh.h$a)
.class public final Lnh/h$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static final a(Lnh/h;Lfg/c;Lnh/u;)V
    .registers 9

    iget p0, p0, Lnh/h;->b:I

    const/4 v0, 0x1

    if-ge p0, v0, :cond_6

    goto :goto_2f

    :cond_6
    iget p0, p2, Lnh/u;->c:I

    const/4 v1, 0x0

    if-nez p0, :cond_18

    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    iget-wide v4, p1, Lfg/c;->g:J

    sub-long/2addr v2, v4

    goto :goto_27

    :cond_18
    iget-wide v2, p2, Lnh/u;->f:J

    iget-object p0, p2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz p0, :cond_21

    goto :goto_22

    :cond_21
    move-object p0, v1

    :goto_22
    invoke-virtual {p0}, Log/i0;->f()J

    move-result-wide v4

    add-long/2addr v2, v4

    :goto_27
    iget p0, p2, Lnh/u;->c:I

    const-wide/16 v4, 0x3e8

    if-eqz p0, :cond_3b

    if-eq p0, v0, :cond_30

    :goto_2f
    return-void

    :cond_30
    div-long/2addr v2, v4

    long-to-int p0, v2

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 p2, 0x5

    invoke-static {v1, p1, v1, p0, p2}, Lah/k5;->d(Ljh/j;Lfg/c;Lng/h;Ljava/lang/Integer;I)V

    return-void

    :cond_3b
    new-instance p0, Lng/h;

    invoke-direct {p0, p1}, Lng/h;-><init>(Lfg/c;)V

    div-long/2addr v2, v4

    long-to-int p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x3

    invoke-static {v1, v1, p0, p1, p2}, Lah/k5;->d(Ljh/j;Lfg/c;Lng/h;Ljava/lang/Integer;I)V

    return-void
.end method
