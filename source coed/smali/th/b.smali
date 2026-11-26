###### Class th.b (th.b)
.class public final Lth/b;
.super Lth/c;


# instance fields
.field public final i:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lah/w0;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lth/c;-><init>(Landroid/app/Activity;Lpc/a;)V

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const p2, 0x7f1300c0

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lth/b;->i:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final i()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lth/b;->i:Ljava/lang/String;

    return-object v0
.end method

.method public final r(Ljava/util/ArrayList;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-static {p1}, Lth/c;->n(Ljava/util/ArrayList;)V

    return-void
.end method
