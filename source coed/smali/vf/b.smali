###### Class vf.b (vf.b)
.class public final Lvf/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lcc/n;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/b;)V
    .registers 5

    const-wide/16 v0, 0x0

    sget-object v2, Lxa/b;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide v0, 0x400000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lvf/b;->a:Ljava/lang/String;

    new-instance v0, Lah/u1;

    const/16 v1, 0xd

    invoke-direct {v0, p1, v1}, Lah/u1;-><init>(Ljava/lang/Object;I)V

    new-instance p1, Lcc/n;

    invoke-direct {p1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p1, p0, Lvf/b;->b:Lcc/n;

    return-void
.end method
