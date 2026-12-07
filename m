Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659900;
	b=nOIhqyFouMKiV9SNPpHtW7rDE/M5m33LudwMMM20uSGZOHKAINg+TVvRxoh5PQG6CU4n
	 DfKxCWvtoIE52jStwVfMoVe3YnCf3SV8RTxidugR8sSdf7i2FfYLVbwQNCzJVBoUG5Ezf
	 Uz7bbOGCy07zI/nKNJmlZaHuNgYSyH1zyY4OyBmDU+IpuPyxPZp5p+3k+m9Fg2yHxPfYj
	 d7BYnAxYzJVGT3GXNMKiUJb43mCuOl3jI3vQaFRmFjE3V5qR9vTDDJXjBeSfknpZFHhgT
	 Tst2fypCTJ0NhHBqRa0DdoRQPTaNn5AEMquRtVfc+OMTbSw4hOl6/ozv1BKyOkaBEUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659900;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=eswoe+toB5tvrrmBfICmbDT96bQw0uBgL2MCrXDCWPY=;
	b=1f375EVZsKFJ0XdUXrNRzq2q9J8uLYmlFXqYQniv0InVWKo5GiLq4Uw3q3GeA0MWtiTP
	 AQaK4gjbD6Go6GFH84LriFCkg77EvvWE2SwkcA55cuQ4fmV4z6kd/2k3ygVi067vi04NC
	 ANhfGR93xGNv+Dt5SKwX1avczdMFwlL8rxqqTsL94BcKHnI9gN/C2BlYtSZ9QvVCyyCgZ
	 H3/4O2fLknEgi4nOlbck12vRmoCTDaJSMijm6JLwQIHwsaCLouT9P/YtbHVRbdgUV9Ml/
	 is7Y5cIe0XDYDOuGnpNXE2A7aO6scEO8/MZ6YwBHGMT3HtVn7FpRGmqfLhZhGXj68RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=f0MSvVOX;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=t8cZ8+Km;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1A6606B6B5;
	Mon,  7 Dec 2026 16:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B1A6606B6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=f0MSvVOX;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=t8cZ8+Km
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659898;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eswoe+toB5tvrrmBfICmbDT96bQw0uBgL2MCrXDCWPY=;
	b=f0MSvVOXTovK9oz09DPwzBaJDK6OL3cyY+bA1fv/k4APfBXc6g3v+As1EcEhGSBtrW1Zmm
	T4PDsn3bLAfHiFPm9sTGCSV++3/HEHPc3BaKOOWyexsOX7DvOquIUajwu/qWMwUkWOlfqY
	gLh88PeP5jEQ9/CPzUSDz/jEvo6wUkkIuOJ9+BPMSMVqIitpxub3/kyeLSG0QObeXWFVgU
	ZbLDikhKokCKZYRYxUuScZvlG2OZzXfOB3EMmwY6SKlGAcNxFk4iqTXUIoXMFZNiXuIo2u
	gzcrT1h3hZFLeMCzUOF0oc+RxknbnWXorlk9K8z/BvL0xKkgEJp2WgE+NjnX0w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659898;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eswoe+toB5tvrrmBfICmbDT96bQw0uBgL2MCrXDCWPY=;
	b=t8cZ8+Kmz1o4n5CY28OL3f1dbRPRIwhpwVnkV2kUDNlCrmoGUTKsha/862xx2+P4d8nGp9
	IvOCaeivoUcuMuBA==
Date: Mon, 07 Dec 2026 17:10:25 +0100
Subject: [PATCH 24/40] tracing/timekeeping: Add a tracepoint for auxiliary
 clock conversion updates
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
Message-Id: <20261207-auxclock-nanosleep-v1-24-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=2291;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=+76TRaLY3ZhcUAdh0CeGOcn6Kf2aIRjcuXcBlumFYRM=;
 b=cmA4CCkNfaNMY4Ygw9DqRHSL0AOWWqD4GNcPv6Um9Ut359LA5oI3GNXysgr4sgVlBM9dfiBuz
 NOJlxOl1GXuCykFfIupt52wk1b/UlbF5wAfoGwDLWYs6Qu21+QoSysc
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The timekeeping core updates the conversion parameters due to multiple
different circumstances.

Add a tracepoint for the update, so the update can be validated.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 include/trace/events/timekeeping.h | 24 ++++++++++++++++++++++++
 kernel/time/timekeeping.c          |  3 +++
 2 files changed, 27 insertions(+)

diff --git a/include/trace/events/timekeeping.h b/include/trace/events/timekeeping.h
index e6fd73ff6741..6e82043b2711 100644
--- a/include/trace/events/timekeeping.h
+++ b/include/trace/events/timekeeping.h
@@ -6,6 +6,7 @@
 #define _TRACE_TIMEKEEPING_H
 
 #include <linux/tracepoint.h>
+#include <linux/timekeeping_types.h>
 #include <trace/misc/timekeeping.h>
 
 TRACE_EVENT(timekeeping_auxclock_deviation,
@@ -28,6 +29,29 @@ TRACE_EVENT(timekeeping_auxclock_deviation,
 		  decode_clockid(__entry->clock), __entry->deviation)
 );
 
+TRACE_EVENT(timekeeping_auxclock_conversion_update,
+
+	TP_PROTO(clockid_t clock, bool clock_valid, const struct tk_aux_mono_conv *conv),
+
+	TP_ARGS(clock, clock_valid, conv),
+
+	TP_STRUCT__entry(
+		__field(	clockid_t,			clock		)
+		__field(	bool,				clock_valid	)
+		__field_struct(	struct tk_aux_mono_conv,	conv		)
+	),
+
+	TP_fast_assign(
+		__entry->clock		= clock;
+		__entry->clock_valid	= clock_valid;
+		__entry->conv		= *conv;
+	),
+
+	TP_printk("clock=%s valid=%d mono_base=%lld aux_base=%lld mono_mult=%u aux_mult=%u",
+		  decode_clockid(__entry->clock), __entry->clock_valid, __entry->conv.mono_base,
+		  __entry->conv.aux_base, __entry->conv.mono_mult, __entry->conv.aux_mult)
+);
+
 #endif /*  _TRACE_TIMEKEEPING_H */
 
 /* This part must be outside protection */
diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 2bccb7739cb4..035e211008ff 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -349,6 +349,9 @@ static void tk_aux_update_core_mono_conv(struct timekeeper *aux_tk, bool clock_w
 	if (clock_valid)
 		*mono_conv = updated_mono_conv;
 	write_seqcount_end(&tk_core.seq);
+
+	trace_timekeeping_auxclock_conversion_update(tkid_to_clockid(aux_tk->id), clock_valid,
+						     mono_conv);
 }
 
 #else

-- 
2.56.1

