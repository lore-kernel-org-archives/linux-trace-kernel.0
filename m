Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659898;
	b=jHAW9BxxoCA22H/1otDZjvu9L/U4PF0KDws/z0UOEZQY83QN4aEW8YIMN2bLRlO5JkYC
	 AOHULYCnVzadL3c/oKa48QwXdWBDTTIXNq/GCf8PQR91nUtE+vERTtKnpuSrVB/gejzM7
	 vXS4ooiYk47EPWku9LnQC8myYq2Jg2Nu2E0FHUc+9ET4QdeywUGMQHOBxpNRnK4CnzlLv
	 m1ipRqNuK4JYFsgrYTLsidhpjlqmjrmMLMr/FNuwaLVTUHjnObcZ70ncZxWlpuOkMCDWC
	 uGbtvydE8e/5SapKh4QbajZN1XuN8W+/A/jLwm+3LvOMCVP7EfCehLg1/UcXOviJGNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659898;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=skisxMYkK2ezCwUZj7Wft2Nuh1AIwgZEfEwXwkmIfYs=;
	b=s1YXOMNKcaVBiSUXqZA3qYf9aZkN3VriU2Zj/MLPskpo1Avmpq8icW4a3xtqMHiwCAKc
	 XMNp7+xNMkh7aPSUeDX5S4bNd095ay0FBeteV0p4u3yyHOvGJCo5AdtDLQh3AfvmE8FAO
	 7VBi1eViiL794dJFd62GsKSte2TAdqAy4kWxEVOmoS4bEQAA0frOvcG8D9ACMz5uqKEz8
	 wyKVaBlT2GXElhNnNLCjznsDyV0AYzjHN9EVQFhJseuxssVecgX7k7s8OIx4/ghu73hAP
	 7VRmOIa7NY0CnCED+9ZZeyd1NX6+1XDTjR9n4JatxjhokYoqi6buApWRRQaCgeI41uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1RJD4+Y3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=odz0tBDA;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD08606B696;
	Mon,  7 Dec 2026 16:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD08606B696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1RJD4+Y3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=odz0tBDA
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659896;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=skisxMYkK2ezCwUZj7Wft2Nuh1AIwgZEfEwXwkmIfYs=;
	b=1RJD4+Y32CTSnE/TJzw9Xj38iW6SzuP4Sm0dsxF5/z7dllxaJX+lOAHciDXZ7fbeLziVd0
	Zc+WoOvKQldqv+OZDeuFYu+3bbs/TquC40+zmhnuTQ1wj63UzIBAzrY8XbKXV4GVJ7nT/z
	xS/hsf/3P+35Zu7onzWmuHT4ugAV5NIWZ1TWv717uu/idzAW6vrK5//GeBeSyayuSnuAwp
	iI9s5QoFXJhg513/xFLeZVQOdEMVH6ngc1NWDJ62DDEVqRMLj7z6TxlpOfAFrxyQcGV3I3
	P+OUbwg6eYCUHXPiYH7f2vmUgayBm11lNWR8B9GFumfUMKL4GGtCjjVgRcS+bg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659896;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=skisxMYkK2ezCwUZj7Wft2Nuh1AIwgZEfEwXwkmIfYs=;
	b=odz0tBDA1xXMkDa8VoTxhaZwcdC9G8AdENs2Kj4pGKTlXBiZJqx0zo2AdlNF0HJe0fBJiK
	qnz+VCcQZUwqqiCQ==
Date: Mon, 07 Dec 2026 17:10:23 +0100
Subject: [PATCH 22/40] tracing/timekeeping: Add tracepoint scaffolding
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
Message-Id: <20261207-auxclock-nanosleep-v1-22-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=1778;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=aqew4YKIe1TxXgL0GVAEIBJaj/SqMlGAxRNS40s1kao=;
 b=l440f+H8E+zh/FSj8LgHGou0KiVT0pg++Pt6m94df0x3f8CUtFuSQkuibV80omWOag2qQF8q4
 wATs11wKYOnBqwJMXPJIOFIINCPysKX6m8ORf2kw2LmRJVjDXRQEsYG
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

A tracepoint is about to be introduced.

Add the necessary scaffolding.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 MAINTAINERS                        |  1 +
 include/trace/events/timekeeping.h | 13 +++++++++++++
 kernel/time/timekeeping.c          |  3 +++
 3 files changed, 17 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 12b7d34b13b7..09919273bf69 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28198,6 +28198,7 @@ F:	include/linux/timekeeper_internal.h
 F:	include/linux/timekeeping.h
 F:	include/linux/timekeeping_types.h
 F:	include/linux/timex.h
+F:	include/trace/events/timekeeping.h
 F:	include/trace/misc/timekeeping.h
 F:	include/uapi/linux/time.h
 F:	include/uapi/linux/timex.h
diff --git a/include/trace/events/timekeeping.h b/include/trace/events/timekeeping.h
new file mode 100644
index 000000000000..e982bb179e61
--- /dev/null
+++ b/include/trace/events/timekeeping.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#undef TRACE_SYSTEM
+#define TRACE_SYSTEM timekeeping
+
+#if !defined(_TRACE_TIMEKEEPING_H) || defined(TRACE_HEADER_MULTI_READ)
+#define _TRACE_TIMEKEEPING_H
+
+#include <linux/tracepoint.h>
+
+#endif /*  _TRACE_TIMEKEEPING_H */
+
+/* This part must be outside protection */
+#include <trace/define_trace.h>
diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 5935ed69fe85..ef73c7cfa6dd 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -29,6 +29,9 @@
 #include "timekeeping_internal.h"
 #include "ntp_internal.h"
 
+#define CREATE_TRACE_POINTS
+#include <trace/events/timekeeping.h>
+
 #define TK_CLEAR_NTP		(1 << 0)
 #define TK_CLOCK_WAS_SET	(1 << 1)
 

-- 
2.56.1

