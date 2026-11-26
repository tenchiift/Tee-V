package d2;

import android.content.ContentValues;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public ContentValues f21298a;

    static {
        String[] strArr = {com.huawei.openalliance.ad.ppskit.db.bean.a.ID, "description", "display_name", "display_number", "input_id", "internal_provider_data", "network_affiliation", "original_network_id", "package_name", "searchable", "service_id", "service_type", "transport_stream_id", "type", "video_format", "browsable", "locked"};
        String[] strArr2 = {"app_link_color", "app_link_icon_uri", "app_link_intent_uri", "app_link_poster_art_uri", "app_link_text", "internal_provider_flag1", "internal_provider_flag2", "internal_provider_flag3", "internal_provider_flag4"};
        String[] strArr3 = {"internal_provider_id", "transient", "system_approved", "configuration_display_order", "system_channel_key"};
        int i10 = Build.VERSION.SDK_INT;
        if (i10 >= 30) {
        } else if (i10 >= 26) {
        } else if (i10 >= 23) {
        }
    }

    public static c a(Cursor cursor) {
        int columnIndex;
        ContentValues contentValues = new ContentValues();
        int columnIndex2 = cursor.getColumnIndex(com.huawei.openalliance.ad.ppskit.db.bean.a.ID);
        if (columnIndex2 >= 0 && !cursor.isNull(columnIndex2)) {
            contentValues.put(com.huawei.openalliance.ad.ppskit.db.bean.a.ID, Long.valueOf(cursor.getLong(columnIndex2)));
        }
        int columnIndex3 = cursor.getColumnIndex("description");
        if (columnIndex3 >= 0 && !cursor.isNull(columnIndex3)) {
            contentValues.put("description", cursor.getString(columnIndex3));
        }
        int columnIndex4 = cursor.getColumnIndex("display_name");
        if (columnIndex4 >= 0 && !cursor.isNull(columnIndex4)) {
            contentValues.put("display_name", cursor.getString(columnIndex4));
        }
        int columnIndex5 = cursor.getColumnIndex("display_number");
        if (columnIndex5 >= 0 && !cursor.isNull(columnIndex5)) {
            contentValues.put("display_number", cursor.getString(columnIndex5));
        }
        int columnIndex6 = cursor.getColumnIndex("input_id");
        if (columnIndex6 >= 0 && !cursor.isNull(columnIndex6)) {
            contentValues.put("input_id", cursor.getString(columnIndex6));
        }
        int columnIndex7 = cursor.getColumnIndex("internal_provider_data");
        if (columnIndex7 >= 0 && !cursor.isNull(columnIndex7)) {
            contentValues.put("internal_provider_data", cursor.getBlob(columnIndex7));
        }
        int columnIndex8 = cursor.getColumnIndex("network_affiliation");
        if (columnIndex8 >= 0 && !cursor.isNull(columnIndex8)) {
            contentValues.put("network_affiliation", cursor.getString(columnIndex8));
        }
        int columnIndex9 = cursor.getColumnIndex("original_network_id");
        if (columnIndex9 >= 0 && !cursor.isNull(columnIndex9)) {
            contentValues.put("original_network_id", Integer.valueOf(cursor.getInt(columnIndex9)));
        }
        int columnIndex10 = cursor.getColumnIndex("package_name");
        if (columnIndex10 >= 0 && !cursor.isNull(columnIndex10)) {
            contentValues.put("package_name", cursor.getString(columnIndex10));
        }
        int columnIndex11 = cursor.getColumnIndex("searchable");
        if (columnIndex11 >= 0 && !cursor.isNull(columnIndex11)) {
            contentValues.put("searchable", Integer.valueOf(cursor.getInt(columnIndex11) == 1 ? 1 : 0));
        }
        int columnIndex12 = cursor.getColumnIndex("service_id");
        if (columnIndex12 >= 0 && !cursor.isNull(columnIndex12)) {
            contentValues.put("service_id", Integer.valueOf(cursor.getInt(columnIndex12)));
        }
        int columnIndex13 = cursor.getColumnIndex("service_type");
        if (columnIndex13 >= 0 && !cursor.isNull(columnIndex13)) {
            contentValues.put("service_type", cursor.getString(columnIndex13));
        }
        int columnIndex14 = cursor.getColumnIndex("transport_stream_id");
        if (columnIndex14 >= 0 && !cursor.isNull(columnIndex14)) {
            contentValues.put("transport_stream_id", Integer.valueOf(cursor.getInt(columnIndex14)));
        }
        int columnIndex15 = cursor.getColumnIndex("type");
        if (columnIndex15 >= 0 && !cursor.isNull(columnIndex15)) {
            contentValues.put("type", cursor.getString(columnIndex15));
        }
        int columnIndex16 = cursor.getColumnIndex("video_format");
        if (columnIndex16 >= 0 && !cursor.isNull(columnIndex16)) {
            contentValues.put("video_format", cursor.getString(columnIndex16));
        }
        int columnIndex17 = cursor.getColumnIndex("browsable");
        if (columnIndex17 >= 0 && !cursor.isNull(columnIndex17)) {
            contentValues.put("browsable", Integer.valueOf(cursor.getInt(columnIndex17) == 1 ? 1 : 0));
        }
        int columnIndex18 = cursor.getColumnIndex("locked");
        if (columnIndex18 >= 0 && !cursor.isNull(columnIndex18)) {
            contentValues.put("locked", Integer.valueOf(cursor.getInt(columnIndex18) == 1 ? 1 : 0));
        }
        int i10 = Build.VERSION.SDK_INT;
        if (i10 >= 23) {
            int columnIndex19 = cursor.getColumnIndex("app_link_color");
            if (columnIndex19 >= 0 && !cursor.isNull(columnIndex19)) {
                contentValues.put("app_link_color", Integer.valueOf(cursor.getInt(columnIndex19)));
            }
            int columnIndex20 = cursor.getColumnIndex("app_link_icon_uri");
            if (columnIndex20 >= 0 && !cursor.isNull(columnIndex20)) {
                Uri uri = Uri.parse(cursor.getString(columnIndex20));
                contentValues.put("app_link_icon_uri", uri == null ? null : uri.toString());
            }
            int columnIndex21 = cursor.getColumnIndex("app_link_intent_uri");
            if (columnIndex21 >= 0 && !cursor.isNull(columnIndex21)) {
                Uri uri2 = Uri.parse(cursor.getString(columnIndex21));
                contentValues.put("app_link_intent_uri", uri2 == null ? null : uri2.toString());
            }
            int columnIndex22 = cursor.getColumnIndex("app_link_poster_art_uri");
            if (columnIndex22 >= 0 && !cursor.isNull(columnIndex22)) {
                Uri uri3 = Uri.parse(cursor.getString(columnIndex22));
                contentValues.put("app_link_poster_art_uri", uri3 != null ? uri3.toString() : null);
            }
            int columnIndex23 = cursor.getColumnIndex("app_link_text");
            if (columnIndex23 >= 0 && !cursor.isNull(columnIndex23)) {
                contentValues.put("app_link_text", cursor.getString(columnIndex23));
            }
            int columnIndex24 = cursor.getColumnIndex("internal_provider_flag1");
            if (columnIndex24 >= 0 && !cursor.isNull(columnIndex24)) {
                contentValues.put("internal_provider_flag1", Long.valueOf(cursor.getLong(columnIndex24)));
            }
            int columnIndex25 = cursor.getColumnIndex("internal_provider_flag2");
            if (columnIndex25 >= 0 && !cursor.isNull(columnIndex25)) {
                contentValues.put("internal_provider_flag2", Long.valueOf(cursor.getLong(columnIndex25)));
            }
            int columnIndex26 = cursor.getColumnIndex("internal_provider_flag3");
            if (columnIndex26 >= 0 && !cursor.isNull(columnIndex26)) {
                contentValues.put("internal_provider_flag3", Long.valueOf(cursor.getLong(columnIndex26)));
            }
            int columnIndex27 = cursor.getColumnIndex("internal_provider_flag4");
            if (columnIndex27 >= 0 && !cursor.isNull(columnIndex27)) {
                contentValues.put("internal_provider_flag4", Long.valueOf(cursor.getLong(columnIndex27)));
            }
        }
        if (i10 >= 26) {
            int columnIndex28 = cursor.getColumnIndex("internal_provider_id");
            if (columnIndex28 >= 0 && !cursor.isNull(columnIndex28)) {
                contentValues.put("internal_provider_id", cursor.getString(columnIndex28));
            }
            int columnIndex29 = cursor.getColumnIndex("transient");
            if (columnIndex29 >= 0 && !cursor.isNull(columnIndex29)) {
                contentValues.put("transient", Integer.valueOf(cursor.getInt(columnIndex29) == 1 ? 1 : 0));
            }
            int columnIndex30 = cursor.getColumnIndex("system_approved");
            if (columnIndex30 >= 0 && !cursor.isNull(columnIndex30)) {
                contentValues.put("system_approved", Integer.valueOf(cursor.getInt(columnIndex30) == 1 ? 1 : 0));
            }
            int columnIndex31 = cursor.getColumnIndex("configuration_display_order");
            if (columnIndex31 >= 0 && !cursor.isNull(columnIndex31)) {
                contentValues.put("configuration_display_order", Integer.valueOf(cursor.getInt(columnIndex31)));
            }
            int columnIndex32 = cursor.getColumnIndex("system_channel_key");
            if (columnIndex32 >= 0 && !cursor.isNull(columnIndex32)) {
                contentValues.put("system_channel_key", cursor.getString(columnIndex32));
            }
        }
        if (i10 >= 30 && (columnIndex = cursor.getColumnIndex("global_content_id")) >= 0 && !cursor.isNull(columnIndex)) {
            contentValues.put("global_content_id", cursor.getString(columnIndex));
        }
        c cVar = new c();
        cVar.f21298a = contentValues;
        return cVar;
    }

    public final ContentValues b() {
        ContentValues contentValues = new ContentValues(this.f21298a);
        int i10 = Build.VERSION.SDK_INT;
        if (i10 < 23) {
            contentValues.remove("app_link_color");
            contentValues.remove("app_link_text");
            contentValues.remove("app_link_icon_uri");
            contentValues.remove("app_link_poster_art_uri");
            contentValues.remove("app_link_intent_uri");
            contentValues.remove("internal_provider_flag1");
            contentValues.remove("internal_provider_flag2");
            contentValues.remove("internal_provider_flag3");
            contentValues.remove("internal_provider_flag4");
        }
        if (i10 < 26) {
            contentValues.remove("internal_provider_id");
            contentValues.remove("transient");
            contentValues.remove("configuration_display_order");
            contentValues.remove("system_channel_key");
        }
        if (i10 < 30) {
            contentValues.remove("global_content_id");
        }
        contentValues.remove("browsable");
        contentValues.remove("locked");
        contentValues.remove("system_approved");
        return contentValues;
    }

    public final boolean equals(Object obj) {
        if (obj instanceof c) {
            return this.f21298a.equals(((c) obj).f21298a);
        }
        return false;
    }

    public final int hashCode() {
        return this.f21298a.hashCode();
    }

    public final String toString() {
        return "Channel{" + this.f21298a.toString() + "}";
    }
}
