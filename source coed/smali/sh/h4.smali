###### Class sh.h4 (sh.h4)
.class public final Lsh/h4;
.super Lsh/d;


# instance fields
.field public final e:Z

.field public final f:Ldh/i;


# direct methods
.method public constructor <init>(ZLdh/i;)V
    .registers 4

    const/16 v0, 0x8

    invoke-direct {p0, v0}, Lsh/d;-><init>(I)V

    iput-boolean p1, p0, Lsh/h4;->e:Z

    iput-object p2, p0, Lsh/h4;->f:Ldh/i;

    return-void
.end method


# virtual methods
.method public final b()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final h()I
    .registers 2

    iget-boolean v0, p0, Lsh/h4;->e:Z

    if-eqz v0, :cond_8

    const v0, 0x7f0d0024

    return v0

    :cond_8
    const v0, 0x7f0d0022

    return v0
.end method

.method public final k()I
    .registers 2

    sget-boolean v0, Lvh/m1;->a:Z

    const/4 v0, 0x0

    invoke-static {v0}, Lvh/m1;->y(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_d

    const v0, 0x7f0a04ec

    return v0

    :cond_d
    const v0, 0x7f0a05a1

    return v0
.end method

.method public final m(Landroid/app/Activity;)V
    .registers 2

    invoke-super {p0, p1}, Lsh/d;->m(Landroid/app/Activity;)V

    iget-object p1, p0, Lsh/h4;->f:Ldh/i;

    invoke-virtual {p1}, Ldh/i;->invoke()Ljava/lang/Object;

    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_d

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    invoke-virtual {p1}, Lsh/w4;->show()V

    return-void
.end method

.method public final n()I
    .registers 2

    const v0, 0x7f0d0025

    return v0
.end method
