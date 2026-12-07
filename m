Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659897;
	b=DyirUYEyAbQPTIQaUHsb09yqkEnGJK9mlbupN8Wj47iWw//Zn0gNs4Vrb5uV1LTYF17g
	 v2Ux0cYP9G2kmqgezJHBCuAkbagyjX/jadd/6TYhthVaB//tSjTgcYOucXb0mAOOY2QAf
	 9KdgaFxtgk3SBcETDJEJUVoB4QCc8uy/c/pz1Lsr1hZg/GUrffjhdkzjgn+FNXg/H+97q
	 g0UT4Td5pIPbHmxqq+wutZWyLP3aw2JE0IE1UWMb/JgiwXP0CBy78g6qkSY373yIX/Unz
	 Gk5XdiwxvD/VJZdIfq+UqbFYxylVi6OmvIFeRL1RG78Uyus8FgrLgpd0x9ETMjoQAmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659897;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=7bAnQyzap9E98tKQ5E8Eyful9Np7Yubqhqm46zgT5To=;
	b=GGHHVM9spaUHE1x1VtYU2bcOf9zXz/4/ZE7WpyUHLMDksLumrUBxGFzvSbWKTZ+LV3Sj
	 ICtTdTj6IXknl6gTPdmXr6+45F2rtDzOsHpLDpk2QNKAfwxUMJ/AV/T7HpdpFRWx2bhFN
	 gFDLNOuD3y3TFW3hDY3OR/xpIE7GRS2icN9/vqtUsfNgWSo7Fry5YnXfem4zyuRLzqX0x
	 wWMaZAWWaAJdOcyE9MRVJ23JyL+eCECEUYV+1ZgOC10+rQV65Ocd7jQRiV7OgqDhLBHAM
	 rp9nQZRUJNmK8//HUtKNK4OSAgN2ng0wF29a8laXbIGavW/VXu5B+JDR8yj3yVTbolQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=D9On59P4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ipgduS7z;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C164D60739AF;
	Mon,  7 Dec 2026 16:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C164D60739AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=D9On59P4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ipgduS7z
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659894;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7bAnQyzap9E98tKQ5E8Eyful9Np7Yubqhqm46zgT5To=;
	b=D9On59P4LVJpCeLpNNNDxv1cKTdfo23NGf5YMKkNWzK2bU58vOaRsmXhlQyrVSiXrCkNvr
	lt8Zw7p61yXpWNFd1/mAJ+Cq2qNZ5Zf2jbj2Fdj7dzj3nAwuI12OgfyUJ7E4+Ywn1ZiAIl
	Eiy75L+8V3Gej8FIEb0kGBh0iFWajUd0vZoJNX9xntPuF/z1uYzdpBKqwsb4p1D6c2GD8M
	yQ7DhhZ7XLeW5tv1fge6nJAi8gQoIZA7athjVp8fNy774hmqns8Q1QXNlF18zodtBZ6Lqs
	G9EzGfCLtAtYPZtQcEiOeBpAqNwQT5IQisaYLohDvuPvP5GGBF3TlDNMFDF8nw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659894;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7bAnQyzap9E98tKQ5E8Eyful9Np7Yubqhqm46zgT5To=;
	b=ipgduS7zjUust3QHjSHZVkG3yHMDHkBF6cGPphgIfiGkPS4w5rcKvgpLjqw07WI9bAJ5gw
	TKCyPOw69SACNIBQ==
Date: Mon, 07 Dec 2026 17:10:21 +0100
Subject: [PATCH 20/40] tracing/timer: Split clock ID decoding into a new
 header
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
Message-Id: <20261207-auxclock-nanosleep-v1-20-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=2292;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=2gQHWiQUrkjcmRFUtwg099TSRfEgyT4YfcZJk7QDPuI=;
 b=Yp4TNjbmA2QMjBTZqAgA5BMgoZNuLCV+HmOB5LubUjj1lVfB40EfbCvfXV4s0go3lVWl15QPf
 g5BL2y9BG4ODzl+5Ypfzel5KkFgHD3Z2t9M9kUhDppOZBpMggfOBvus
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

This logic will be extended and reused in other places.

Split it into a new file.

While at it, reformat it slightly to make it easier to extend.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 MAINTAINERS                      |  1 +
 include/trace/events/timer.h     |  8 +-------
 include/trace/misc/timekeeping.h | 14 ++++++++++++++
 3 files changed, 16 insertions(+), 7 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index ef346ed490cf..12b7d34b13b7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28198,6 +28198,7 @@ F:	include/linux/timekeeper_internal.h
 F:	include/linux/timekeeping.h
 F:	include/linux/timekeeping_types.h
 F:	include/linux/timex.h
+F:	include/trace/misc/timekeeping.h
 F:	include/uapi/linux/time.h
 F:	include/uapi/linux/timex.h
 F:	kernel/time/.kunitconfig
diff --git a/include/trace/events/timer.h b/include/trace/events/timer.h
index 3aa0608c6361..3c05eae8cc37 100644
--- a/include/trace/events/timer.h
+++ b/include/trace/events/timer.h
@@ -8,6 +8,7 @@
 #include <linux/tracepoint.h>
 #include <linux/hrtimer.h>
 #include <linux/timer.h>
+#include <trace/misc/timekeeping.h>
 
 DECLARE_EVENT_CLASS(timer_class,
 
@@ -162,13 +163,6 @@ TRACE_EVENT(timer_base_idle,
 		  __entry->is_idle, __entry->cpu)
 );
 
-#define decode_clockid(type)						\
-	__print_symbolic(type,						\
-		{ CLOCK_REALTIME,	"CLOCK_REALTIME"	},	\
-		{ CLOCK_MONOTONIC,	"CLOCK_MONOTONIC"	},	\
-		{ CLOCK_BOOTTIME,	"CLOCK_BOOTTIME"	},	\
-		{ CLOCK_TAI,		"CLOCK_TAI"		})
-
 #define decode_hrtimer_mode(mode)					\
 	__print_symbolic(mode,						\
 		{ HRTIMER_MODE_ABS,		"ABS"		},	\
diff --git a/include/trace/misc/timekeeping.h b/include/trace/misc/timekeeping.h
new file mode 100644
index 000000000000..28b23a23d385
--- /dev/null
+++ b/include/trace/misc/timekeeping.h
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Display helpers for timekeeping structures
+ */
+
+#include <uapi/linux/time.h>
+
+#define decode_clockid(type)						\
+	__print_symbolic(type,						\
+		{ CLOCK_REALTIME,	"CLOCK_REALTIME"	},	\
+		{ CLOCK_MONOTONIC,	"CLOCK_MONOTONIC"	},	\
+		{ CLOCK_BOOTTIME,	"CLOCK_BOOTTIME"	},	\
+		{ CLOCK_TAI,		"CLOCK_TAI"		},	\
+	)

-- 
2.56.1

