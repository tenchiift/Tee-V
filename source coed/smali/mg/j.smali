###### Class mg.j (mg.j)
.class public final Lmg/j;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lmg/o;

.field public final synthetic b:Lmg/h;

.field public final synthetic c:Landroid/app/Activity;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lmg/h;Lmg/o;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p5, p0, Lmg/j;->a:Lmg/o;

    iput-object p4, p0, Lmg/j;->b:Lmg/h;

    iput-object p1, p0, Lmg/j;->c:Landroid/app/Activity;

    iput-object p2, p0, Lmg/j;->d:Ljava/lang/String;

    iput-object p3, p0, Lmg/j;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lmg/j;->a:Lmg/o;

    iput-object p1, v0, Lmg/o;->e:Ljava/lang/String;

    iget-object p1, p0, Lmg/j;->d:Ljava/lang/String;

    iget-object v1, p0, Lmg/j;->e:Ljava/lang/String;

    iget-object v2, p0, Lmg/j;->c:Landroid/app/Activity;

    iget-object v3, p0, Lmg/j;->b:Lmg/h;

    invoke-static {v2, p1, v1, v3, v0}, Lmg/h;->a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lmg/h;Lmg/o;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
