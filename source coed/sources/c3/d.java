package c3;

import ah.v2;
import android.content.ContentResolver;
import android.content.res.AssetFileDescriptor;
import android.graphics.Point;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import com.unity3d.ads.core.data.datasource.AndroidDynamicDeviceInfoDataSource;
import com.unity3d.services.core.device.MimeTypes;
import java.io.FileNotFoundException;
import java.io.InputStream;
import java.util.List;
import vd.c0;
import vd.v;
import z2.t;

/* JADX INFO: loaded from: classes.dex */
public final class d implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Uri f4713a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h3.l f4714b;

    public static final class a implements h.a<Uri> {
        @Override // c3.h.a
        public final h a(Object obj, h3.l lVar) {
            Uri uri = (Uri) obj;
            if (kotlin.jvm.internal.l.a(uri.getScheme(), "content")) {
                return new d(uri, lVar);
            }
            return null;
        }
    }

    public d(Uri uri, h3.l lVar) {
        this.f4713a = uri;
        this.f4714b = lVar;
    }

    /* JADX WARN: Code duplicated, block: B:35:0x00ba  */
    @Override // c3.h
    public final Object a(gc.d<? super g> dVar) throws FileNotFoundException {
        InputStream inputStreamOpenInputStream;
        List<String> pathSegments;
        int size;
        Bundle bundle;
        h3.l lVar = this.f4714b;
        ContentResolver contentResolver = lVar.f23786a.getContentResolver();
        Uri uri = this.f4713a;
        if (kotlin.jvm.internal.l.a(uri.getAuthority(), "com.android.contacts") && kotlin.jvm.internal.l.a(uri.getLastPathSegment(), "display_photo")) {
            AssetFileDescriptor assetFileDescriptorOpenAssetFileDescriptor = contentResolver.openAssetFileDescriptor(uri, AndroidDynamicDeviceInfoDataSource.DIRECTORY_MODE_READ);
            inputStreamOpenInputStream = assetFileDescriptorOpenAssetFileDescriptor != null ? assetFileDescriptorOpenAssetFileDescriptor.createInputStream() : null;
            if (inputStreamOpenInputStream == null) {
                throw new IllegalStateException(("Unable to find a contact photo associated with '" + uri + "'.").toString());
            }
        } else if (Build.VERSION.SDK_INT >= 29 && kotlin.jvm.internal.l.a(uri.getAuthority(), "media") && (size = (pathSegments = uri.getPathSegments()).size()) >= 3 && kotlin.jvm.internal.l.a(pathSegments.get(size - 3), MimeTypes.BASE_TYPE_AUDIO) && kotlin.jvm.internal.l.a(pathSegments.get(size - 2), "albums")) {
            i3.g gVar = lVar.f23789d;
            i3.a aVar = gVar.f24198a;
            i3.a.C0245a c0245a = aVar instanceof i3.a.C0245a ? (i3.a.C0245a) aVar : null;
            if (c0245a != null) {
                int i10 = c0245a.f24187a;
                i3.a aVar2 = gVar.f24199b;
                i3.a.C0245a c0245a2 = aVar2 instanceof i3.a.C0245a ? (i3.a.C0245a) aVar2 : null;
                if (c0245a2 != null) {
                    int i11 = c0245a2.f24187a;
                    bundle = new Bundle(1);
                    bundle.putParcelable("android.content.extra.SIZE", new Point(i10, i11));
                } else {
                    bundle = null;
                }
            } else {
                bundle = null;
            }
            AssetFileDescriptor assetFileDescriptorOpenTypedAssetFile = contentResolver.openTypedAssetFile(uri, "image/*", bundle, null);
            inputStreamOpenInputStream = assetFileDescriptorOpenTypedAssetFile != null ? assetFileDescriptorOpenTypedAssetFile.createInputStream() : null;
            if (inputStreamOpenInputStream == null) {
                throw new IllegalStateException(("Unable to find a music thumbnail associated with '" + uri + "'.").toString());
            }
        } else {
            inputStreamOpenInputStream = contentResolver.openInputStream(uri);
            if (inputStreamOpenInputStream == null) {
                throw new IllegalStateException(("Unable to open '" + uri + "'.").toString());
            }
        }
        return new m(new t(new c0(v.b(inputStreamOpenInputStream)), new v2(lVar.f23786a, 17), new z2.c(uri)), contentResolver.getType(uri), z2.d.f37282c);
    }
}
