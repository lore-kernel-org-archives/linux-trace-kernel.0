Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659900;
	b=R5Ju2LxKxLWZ6ztuQGcnB+OEjmanuoEIM58GTZ8SQbyPbZ35edzpZfweQcgdOI031vxZ
	 CECCSAqw0WaKHDIIP+u0xvlrF0xFGzjdaq98lV+JdlMD8QHTkkIJoKcwzjoCKapN+LIHz
	 DbNe19AM59eoojvSyKhUL0hm66kpFOBbQEpewjEboPMYarRlgeS+junTedhoP0yfHu6++
	 Xzs4w6Hj6ZyZzexYAX4nU8qAzgmfdImuIljC4lJDppm14fZgPKwnp/bFrRfbIGQ04W+X8
	 aMJm1fusACQTgAfl7VY0fumvhpeArNs/W83pSLlrK7wnQVfSwHIfc6KBBz842EZZbMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659900;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=diygyHWGTMzZljshZiCz1qgCw9bvV9IKOEk++7H6heQ=;
	b=ePug8nmHNNt9DipPIshnmth8nD953aXQXxyeWJ0OIAaRYQn6EGMmsdCiJsmQ46Uq6mnm
	 epxVFnfgg4npCUk+fno8ZSdzHUhCcRso9JBbgg4L7H6bFM33fOvYKQWB7R6XaMP+pCLRx
	 r6mPykNhApM/w4BGCIM5BZmXprIufoU61uvFgpUQrOvF+cHBpC5Z/rICmVaetUQu5fPVs
	 LlUtYJftGzb8MDZp2s4C0C2yfbsWa89FsODnuupYnFaWCAQJjdW4vz/GaLlNW2Es7EV17
	 RYaLfWadvDJBoPcueDZGWReEQ/oZOBgtrlGB5aQwxibmKUyw5+owz+nwouL0M/2Qakg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=H6oLTsUH;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ULa5qExB;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9014606B6A4;
	Mon,  7 Dec 2026 16:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9014606B6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=H6oLTsUH;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ULa5qExB
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659897;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=diygyHWGTMzZljshZiCz1qgCw9bvV9IKOEk++7H6heQ=;
	b=H6oLTsUHe3kqmzCMIyQMXLvrm/QQCc2U+HbvkQxpqXBhIl2Mz64BR97WD5bkQQQpsEI1GC
	2U0XV3KR0U8KAl3T3BmoYIM9HAblYkdLza+6fSQ8/m/QQPheT3ue0hm7t51In83E4IQvtk
	p4masWKGU12MK+wZrE3LSSYSMz9srB2RFXKQQvlOIMAnpFIwddcwfsFFv0/T9srYBe6G8T
	SKzWcXJcYTRjLU0incVzeXM/KQ+1Irwi9xr1brWrSKcpHOzfFrtZJtsNUl4E5MBbovwn8s
	Qz0DzeAC78fm1mg/UUTLnER86bEsj4HOvjJpcwdgyweTIGii7ZLTrY+Zspo76g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659897;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=diygyHWGTMzZljshZiCz1qgCw9bvV9IKOEk++7H6heQ=;
	b=ULa5qExBCXaxPMlh6dPKAEL7Gze1Cs4zKKllMXPk4WMFpGF8AhgioFv5FzSJbj5AyuOyy/
	0YvLZBu0XGfAkbAw==
Date: Mon, 07 Dec 2026 17:10:24 +0100
Subject: [PATCH 23/40] tracing/timekeeping: Add a tracepoint for the
 deviation of auxiliary clocks
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261207-auxclock-nanosleep-v1-23-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
In-Reply-To: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
To: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
 Anna-Maria Behnsen <anna-maria@linutronix.de>, 
 Frederic Weisbecker <frederic@kernel.org>, Ingo Molnar <mingo@kernel.org>
Cc: Jan Kiszka <jan.kiszka@siemens.com>, 
 Kieran Bingham <kbingham@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=2537;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=Fd0QQS0mMeTr6E5gp1ps727XVJIbKXvZLYkTq8U+gtw=;
 b=Qe+Ck+guT3VNlsTcjWdBf7CTlfUz1KCs+SrDegSAP1/xKjHQqQ0Tvmwp0VW7uOC9yXVNQacmL
 ZRxSo0dn6DHBv2ULa+sfzZUi1fKYUohBo2CIrHgwiHn9YvRn49raqAj
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The conversion between auxiliary clocks and the monotonic clock
becomes more imprecise over time. The timekeeping logic adjusts
the conversion if it deviates too much.

Add a tracepoint for the deviation, so it can be validated.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 include/trace/events/timekeeping.h | 21 +++++++++++++++++++++
 kernel/time/timekeeping.c          |  7 +++++++
 2 files changed, 28 insertions(+)

diff --git a/include/trace/events/timekeeping.h b/include/trace/events/timekeeping.h
index e982bb179e61..e6fd73ff6741 100644
--- a/include/trace/events/timekeeping.h
+++ b/include/trace/events/timekeeping.h
@@ -6,6 +6,27 @@
 #define _TRACE_TIMEKEEPING_H
 
 #include <linux/tracepoint.h>
+#include <trace/misc/timekeeping.h>
+
+TRACE_EVENT(timekeeping_auxclock_deviation,
+
+	TP_PROTO(clockid_t clock, ktime_t deviation),
+
+	TP_ARGS(clock, deviation),
+
+	TP_STRUCT__entry(
+		__field( clockid_t,	clock		)
+		__field( ktime_t,	deviation	)
+	),
+
+	TP_fast_assign(
+		__entry->clock		= clock;
+		__entry->deviation	= deviation;
+	),
+
+	TP_printk("clock=%s deviation=%lldns",
+		  decode_clockid(__entry->clock), __entry->deviation)
+);
 
 #endif /*  _TRACE_TIMEKEEPING_H */
 
diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index ef73c7cfa6dd..2bccb7739cb4 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -74,6 +74,7 @@ static inline bool tk_get_aux_ts64(unsigned int tkid, struct timespec64 *ts)
 }
 
 static inline struct tk_data *aux_get_tk_data(clockid_t id);
+static inline clockid_t tkid_to_clockid(enum timekeeper_ids tk_id);
 
 /*
  * We need to convert between auxiliary and monotonic clock timestamps.
@@ -327,6 +328,7 @@ static void tk_aux_update_core_mono_conv(struct timekeeper *aux_tk, bool clock_w
 		 */
 		deviation = ktime_sub(ktime_mono_to_aux(mono_conv, mono_now), aux_now);
 		do_update = abs(deviation) >= TK_AUX_UPDATE_DEVIATION_THRESHOLD_NS;
+		trace_timekeeping_auxclock_deviation(tkid_to_clockid(aux_tk->id), deviation);
 	}
 
 	if (!do_update)
@@ -3610,6 +3612,11 @@ static inline unsigned int clockid_to_tkid(unsigned int id)
 	return TIMEKEEPER_AUX_FIRST + id - CLOCK_AUX;
 }
 
+static inline clockid_t tkid_to_clockid(enum timekeeper_ids tk_id)
+{
+	return CLOCK_AUX + tk_id - TIMEKEEPER_AUX_FIRST;
+}
+
 static inline struct tk_data *aux_get_tk_data(clockid_t id)
 {
 	if (!clockid_is_aux_clock(id))

-- 
2.56.1

