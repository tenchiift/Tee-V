###### Class sh.n1 (sh.n1)
.class public final Lsh/n1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Lfg/c;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lfg/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/n1;->a:Landroid/app/Activity;

    iput-object p2, p0, Lsh/n1;->b:Lfg/c;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    sget-object v0, Lsh/q1;->j:Lsh/q1$c;

    iget-object v0, p0, Lsh/n1;->a:Landroid/app/Activity;

    iget-object v1, p0, Lsh/n1;->b:Lfg/c;

    invoke-static {v0, v1}, Lsh/q1$a;->b(Landroid/app/Activity;Lfg/c;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
