###### Class m7.d (m7.d)
.class public final Lm7/d;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lm7/b;


# direct methods
.method public constructor <init>(Lm7/b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm7/d;->a:Lm7/b;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    check-cast p1, Landroid/widget/ImageView;

    iget-object p1, p0, Lm7/d;->a:Lm7/b;

    invoke-virtual {p1}, Lm7/b;->p()Lk7/d;

    move-result-object p1

    if-eqz p1, :cond_13

    invoke-virtual {p1}, Lk7/d;->j()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {p1}, Lk7/d;->t()V

    :cond_13
    return-void
.end method
