package com.google.android.gms.common.internal;

import android.accounts.Account;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public final class c extends g8.a implements b {
    @Override // com.google.android.gms.common.internal.b
    public final Account a0() throws RemoteException {
        Parcel parcelU0 = U0(e1(), 2);
        Account account = (Account) g8.c.a(parcelU0, Account.CREATOR);
        parcelU0.recycle();
        return account;
    }
}
