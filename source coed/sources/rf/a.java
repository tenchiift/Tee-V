package rf;

import android.content.Context;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public interface a {
    T create(Context context);

    List<Class<? extends a<?>>> dependencies();
}
