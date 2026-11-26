###### Class com.google.android.gms.common.internal.c (com.google.android.gms.common.internal.c)
.class public final Lcom/google/android/gms/common/internal/c;
.super Lg8/a;

# interfaces
.implements Lcom/google/android/gms/common/internal/b;


# virtual methods
.method public final a0()Landroid/accounts/Account;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x2

    invoke-virtual {p0}, Lg8/a;->e1()Landroid/os/Parcel;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lg8/a;->U0(Landroid/os/Parcel;I)Landroid/os/Parcel;

    move-result-object v0

    sget-object v1, Landroid/accounts/Account;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v0, v1}, Lg8/c;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/accounts/Account;

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object v1
.end method
