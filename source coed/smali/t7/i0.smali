###### Class t7.i0 (t7.i0)
.class public final Lt7/i0;
.super Lt7/y;


# instance fields
.field public final synthetic g:Lt7/a;


# direct methods
.method public constructor <init>(Lt7/a;I)V
    .registers 4

    iput-object p1, p0, Lt7/i0;->g:Lt7/a;

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lt7/y;-><init>(Lt7/a;ILandroid/os/Bundle;)V

    return-void
.end method


# virtual methods
.method public final d(Lcom/google/android/gms/common/ConnectionResult;)V
    .registers 4

    iget-object v0, p0, Lt7/i0;->g:Lt7/a;

    iget-object v1, v0, Lt7/a;->j:Lt7/a$c;

    invoke-interface {v1, p1}, Lt7/a$c;->a(Lcom/google/android/gms/common/ConnectionResult;)V

    invoke-virtual {v0, p1}, Lt7/a;->z(Lcom/google/android/gms/common/ConnectionResult;)V

    return-void
.end method

.method public final e()Z
    .registers 3

    iget-object v0, p0, Lt7/i0;->g:Lt7/a;

    iget-object v0, v0, Lt7/a;->j:Lt7/a$c;

    sget-object v1, Lcom/google/android/gms/common/ConnectionResult;->e:Lcom/google/android/gms/common/ConnectionResult;

    invoke-interface {v0, v1}, Lt7/a$c;->a(Lcom/google/android/gms/common/ConnectionResult;)V

    const/4 v0, 0x1

    return v0
.end method
