package com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime;

import java.io.Serializable;
import java.util.Calendar;

/* JADX INFO: loaded from: classes.dex */
public interface IDateTimeValueType extends Serializable {
    IDateTimeValueType add(ITimeDurationValueType iTimeDurationValueType);

    int compare(IDateTimeValueType iDateTimeValueType);

    BigDateTimeValueType getBigValue();

    IDateTimeValueType normalize();

    Calendar toCalendar();
}
