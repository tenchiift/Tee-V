package i5;

import androidx.appcompat.view.menu.r;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class l {
    public static String a(int i10) {
        if (i10 == 0) {
            return "Success.";
        }
        if (i10 == 2100) {
            return "The in-progress request failed.";
        }
        if (i10 == 2103) {
            return "The request's progress is no longer being tracked because another request of the same type has been made before the first request completed.";
        }
        if (i10 == 7) {
            return "Network I/O error.";
        }
        if (i10 == 8) {
            return "An internal error has occurred.";
        }
        if (i10 == 2200) {
            return "The Cast Remote Display service could not be created.";
        }
        if (i10 == 2201) {
            return "The Cast Remote Display service was disconnected.";
        }
        switch (i10) {
            case 13:
                return "An unknown, unexpected error has occurred.";
            case 14:
                return "A blocking call was interrupted while waiting and did not run to completion.";
            case 15:
                return "An operation has timed out.";
            default:
                switch (i10) {
                    case 2000:
                        return "Authentication failure.";
                    case 2001:
                        return "An invalid request was made.";
                    case 2002:
                        return "An in-progress request has been canceled, most likely because another action has preempted it.";
                    case 2003:
                        return "The request was disallowed and could not be completed.";
                    case 2004:
                        return "A requested application could not be found.";
                    case 2005:
                        return "A requested application is not currently running.";
                    case 2006:
                        return "A message could not be sent because it is too large.";
                    case 2007:
                        return "A message could not be sent because there is not enough room in the send buffer at this time.";
                    default:
                        if (i10 >= -999 && i10 <= 999) {
                            if (i10 == 0) {
                                return "SUCCESS";
                            }
                            if (i10 == 7) {
                                return "NETWORK_ERROR";
                            }
                            if (i10 != 14) {
                                return i10 != 15 ? cd.f.n(i10) : "TIMEOUT";
                            }
                            return "INTERRUPTED";
                        }
                        if (i10 >= 2000 && i10 <= 2099) {
                            if (i10 == 2015) {
                                return "TCP_PROBER_FAIL_TO_VERIFY_DEVICE";
                            }
                            switch (i10) {
                                case 2000:
                                    return "AUTHENTICATION_FAILED";
                                case 2001:
                                    return "INVALID_REQUEST";
                                case 2002:
                                    return "CANCELED";
                                case 2003:
                                    return "NOT_ALLOWED";
                                case 2004:
                                    return "APPLICATION_NOT_FOUND";
                                case 2005:
                                    return "APPLICATION_NOT_RUNNING";
                                case 2006:
                                    return "MESSAGE_TOO_LARGE";
                                case 2007:
                                    return "MESSAGE_SEND_BUFFER_TOO_FULL";
                                default:
                                    Locale locale = Locale.ROOT;
                                    return r.f(i10, "Common cast status code ");
                            }
                        }
                        if (i10 >= 2100 && i10 <= 2109) {
                            Locale locale2 = Locale.ROOT;
                            return r.f(i10, "Media control channel status code ");
                        }
                        if (i10 >= 2105 && i10 <= 2169) {
                            Locale locale3 = Locale.ROOT;
                            return r.f(i10, "Cast session status code ");
                        }
                        if (i10 >= 2200 && i10 <= 2219) {
                            Locale locale4 = Locale.ROOT;
                            return r.f(i10, "Cast remote display status code ");
                        }
                        if (i10 >= 2250 && i10 <= 2289) {
                            Locale locale5 = Locale.ROOT;
                            return r.f(i10, "Cast socket status code ");
                        }
                        if (i10 >= 2300 && i10 <= 2309) {
                            Locale locale6 = Locale.ROOT;
                            return r.f(i10, "Cast service status code ");
                        }
                        if (i10 >= 2310 && i10 <= 2319) {
                            Locale locale7 = Locale.ROOT;
                            return r.f(i10, "Endpoint switch status code ");
                        }
                        if (i10 >= 2350 && i10 <= 2359) {
                            Locale locale8 = Locale.ROOT;
                            return r.f(i10, "Cast multizone device status code ");
                        }
                        if (i10 >= 2400 && i10 <= 2419) {
                            Locale locale9 = Locale.ROOT;
                            return r.f(i10, "Cast relay casting status code ");
                        }
                        if (i10 >= 2450 && i10 <= 2469) {
                            Locale locale10 = Locale.ROOT;
                            return r.f(i10, "Cast nearby casting status code ");
                        }
                        if (i10 >= 2470 && i10 <= 2479) {
                            Locale locale11 = Locale.ROOT;
                            return r.f(i10, "Cast application status code ");
                        }
                        if (i10 < 2490 || i10 > 2499) {
                            Locale locale12 = Locale.ROOT;
                            return r.f(i10, "Unknown cast status code ");
                        }
                        Locale locale13 = Locale.ROOT;
                        return r.f(i10, "Cast media loading status code ");
                }
        }
    }
}
