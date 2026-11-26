###### Class sh.o1 (sh.o1)
.class public final Lsh/o1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/o1;->a:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    move-object v2, p1

    check-cast v2, Lng/h;

    move-object v3, p2

    check-cast v3, Lng/e;

    iget-object p1, p0, Lsh/o1;->a:Landroid/app/Activity;

    move-object v0, p1

    check-cast v0, Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->O:I

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    iget-object p1, v3, Lng/e;->f:Lng/c;

    new-instance v4, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz p1, :cond_1a

    iget-object p1, p1, Lng/c;->c:Ljava/lang/String;

    goto :goto_20

    :cond_1a
    if-eqz p1, :cond_1f

    iget-object p1, p1, Lng/c;->c:Ljava/lang/String;

    goto :goto_20

    :cond_1f
    const/4 p1, 0x0

    :goto_20
    iget-object p2, v3, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v4, p1, p2}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v8, 0x0

    const/16 v9, 0x70

    const/4 v1, 0x1

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    invoke-static/range {v0 .. v9}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
