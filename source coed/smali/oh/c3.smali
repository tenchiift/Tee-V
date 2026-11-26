###### Class oh.c3 (oh.c3)
.class public final synthetic Loh/c3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/q;


# instance fields
.field public final synthetic a:Lkotlin/jvm/internal/w;

.field public final synthetic b:Loh/h3;

.field public final synthetic c:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/w;Loh/h3;Landroid/app/Activity;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/c3;->a:Lkotlin/jvm/internal/w;

    iput-object p2, p0, Loh/c3;->b:Loh/h3;

    iput-object p3, p0, Loh/c3;->c:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Landroid/view/View;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    check-cast p3, Landroid/view/KeyEvent;

    iget-object p2, p0, Loh/c3;->a:Lkotlin/jvm/internal/w;

    iget-object v0, p0, Loh/c3;->b:Loh/h3;

    iget-object v1, p0, Loh/c3;->c:Landroid/app/Activity;

    invoke-static {p2, v0, v1, p1, p3}, Loh/h3;->q(Lkotlin/jvm/internal/w;Loh/h3;Landroid/app/Activity;ILandroid/view/KeyEvent;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
