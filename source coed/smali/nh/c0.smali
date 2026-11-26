###### Class nh.c0 (nh.c0)
.class public final Lnh/c0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lnh/d0;

.field public final synthetic b:Lng/e;

.field public final synthetic c:Lng/h;

.field public final synthetic d:Lstudio/scillarium/ottnavigator/ui/Bread;

.field public final synthetic e:J


# direct methods
.method public constructor <init>(Lnh/d0;Lng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;J)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/c0;->a:Lnh/d0;

    iput-object p2, p0, Lnh/c0;->b:Lng/e;

    iput-object p3, p0, Lnh/c0;->c:Lng/h;

    iput-object p4, p0, Lnh/c0;->d:Lstudio/scillarium/ottnavigator/ui/Bread;

    iput-wide p5, p0, Lnh/c0;->e:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    :try_start_0
    iget-object v0, p0, Lnh/c0;->a:Lnh/d0;

    iget-object v0, v0, Lnh/d0;->a:Lnh/u;

    iget-object v1, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v2, p0, Lnh/c0;->b:Lng/e;

    iget-object v3, p0, Lnh/c0;->c:Lng/h;

    iget-object v4, p0, Lnh/c0;->d:Lstudio/scillarium/ottnavigator/ui/Bread;

    iget-wide v5, p0, Lnh/c0;->e:J

    const/4 v7, 0x1

    invoke-virtual/range {v1 .. v7}, Lstudio/scillarium/ottnavigator/PlayerActivity;->C(Lng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JZ)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_12} :catch_13

    return-void

    :catch_13
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
