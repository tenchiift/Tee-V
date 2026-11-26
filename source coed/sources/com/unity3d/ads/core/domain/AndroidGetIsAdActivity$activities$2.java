package com.unity3d.ads.core.domain;

import com.google.protobuf.ByteString;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import kotlin.jvm.internal.m;
import vd.h;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidGetIsAdActivity$activities$2 extends m implements pc.a<List<? extends h>> {
    final /* synthetic */ AndroidGetIsAdActivity this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AndroidGetIsAdActivity$activities$2(AndroidGetIsAdActivity androidGetIsAdActivity) {
        super(0);
        this.this$0 = androidGetIsAdActivity;
    }

    @Override // pc.a
    public final List<h> invoke() {
        List<ByteString> observableAndroidActivitiesList = this.this$0.sessionRepository.getNativeConfiguration().getObservableAndroidActivitiesList();
        ArrayList arrayList = new ArrayList(dc.m.O(observableAndroidActivitiesList));
        Iterator<T> it = observableAndroidActivitiesList.iterator();
        while (it.hasNext()) {
            byte[] byteArray = ((ByteString) it.next()).toByteArray();
            byte[] bArrCopyOf = Arrays.copyOf(byteArray, byteArray.length);
            arrayList.add(new h(Arrays.copyOf(bArrCopyOf, bArrCopyOf.length)));
        }
        return arrayList;
    }
}
