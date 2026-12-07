Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659915;
	b=bO5b0Qo1J2lskQT5MenWLF5bTxm2RhvGsPS4gCbXNOqojRCv/aC/eegnIe/UrEKct5Zn
	 TPjYknljuf6qPACjfneAZIVzFcK4uW4Bl5TbyaQ7MlNZ/iyXyuk/BdsroMrTxfkGgPyEC
	 HNTM3UY8TCDC5QcpKKRavqQMsV1sQWwmU0/DhfogkmHNaRkU8Fnj/3Bhu4BA0SkYjDCce
	 SHHrfi7aAicwzpOsytCSpKnpoOusbd4cTZqa/7SrrRDJAzTl6hrNan2D4i6wUBBxCjbDl
	 yvEur41KR0fyV6ONmJClhK9pkj82Rn4StTJWwziNPyUrRcEwyspDFG2733vgvpsSu2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659915;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=C8ovtBqMCRwUruxXgHetlWlmfRmZSraLNqXcdzezGjE=;
	b=MQtWFJKDGP72qUF+21CyPOy6G/iqwEfgOCOr3a10EPT9kNbwNlKUV4R/tXuZqiZqGnEG
	 FR6BOEgce0qF5I5KBxrIG/ALjij7fmMzNevxymOwSj6WoLC6JiEYnabTY5HtWOmzUwst6
	 tb7N0LoF+TgS581ycQIAW3T6ntyatPUn1YIafTYjslepwTWqlJPqiOnPeiCrcpIfyYqVd
	 Z62SZbx7UT4eDSdsG95YUIt1AvJU0klTK32F4hpIAaHVLzdaAveXEoE4NzdaMTa53lmb3
	 NfF6wZZbnFeb+EvLIVX80wRkEtID5AdsqJ9Ujvb3rbIfGvINfk8Aa1cG1UJCQBR3TYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JMAlkpe1;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=v9+n4ByS;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D87606FC47;
	Mon,  7 Dec 2026 16:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37D87606FC47
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JMAlkpe1;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=v9+n4ByS
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659913;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=C8ovtBqMCRwUruxXgHetlWlmfRmZSraLNqXcdzezGjE=;
	b=JMAlkpe1rRaQPMcMAO/+VlMhaUtV/55rSZBqTC/y6hVDUemmhk/N0ZGksrYlhA34w+jxeR
	4vKHiEv80uiWaMf0/Qa2XB8sg8Zq/jwmvuIachwg3KzZH2FW62IJDi4MPT8IrQKV5+1OCv
	Vkj4s3fF+pWVpg1Sh8Jouxq5LEw4b97BVly3d0J06SUdfknekV/rscRNmzq/OiBrT/jwFy
	uOiptnnU6tAdpBNcOQURAVfCAxWLp2/WeKGcNdnf4o2KS9mgmwl895fQV0jLe66Ttgn9Fp
	VrXkIFobp044KDk+GInGhJkuoPgrn6pa8GZ4qqKeXuSmd1iWLYefo/QbxVEkZQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659913;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=C8ovtBqMCRwUruxXgHetlWlmfRmZSraLNqXcdzezGjE=;
	b=v9+n4BySwZQPJi4PirJ54C06pk8rR62mfajt2RN883KCpDJbJU3bz1xrDEJm7+ReRe6HL8
	+Gq2yyDcrnnsqZAQ==
Date: Mon, 07 Dec 2026 17:10:41 +0100
Subject: [PATCH 40/40] timekeeping: Copy only valid auxiliary clock
 conversion parameters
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
Message-Id: <20261207-auxclock-nanosleep-v1-40-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=3069;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=acx863nAKvbF4/o/+mbp5JaToL7G2aRHx8PbOM/SZCk=;
 b=A3layuDn1+i9/ErXlSdRvTC+zHBG8oJWhyifLdhCZAUXbMikCXBFCyOLX3/WvO+Td94ZJJUU+
 clkZzdJQOQyBOg8Idun+bA9ZupY4dQkZCCRWlYq8rBycjGQJzAqzEuu
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The auxiliary clock conversion parameters take the most space in
'struct tk_clock_offsets'. As that struct is copied to remote CPUs,
the amount of copied data should be minimal.

Only copy the conversion parameters for the valid clocks. Invalid
conversion parameters can not be used anyways.

Align the conv_aux fields to touch as few cachelines as possible.
While the size of the structure will increase, its number of cachelines
will not and the alignment hole will not be copied anyways.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 include/linux/timekeeping_types.h | 11 ++++++++++-
 kernel/time/timekeeping.c         | 14 +++++++++++++-
 2 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/include/linux/timekeeping_types.h b/include/linux/timekeeping_types.h
index 790eef8eeff1..2626a664787c 100644
--- a/include/linux/timekeeping_types.h
+++ b/include/linux/timekeeping_types.h
@@ -2,6 +2,10 @@
 #ifndef _LINUX_TIMEKEEPING_TYPES_H
 #define _LINUX_TIMEKEEPING_TYPES_H
 
+#include <linux/align.h>
+#include <linux/build_bug.h>
+#include <linux/cache.h>
+#include <linux/compiler_attributes.h>
 #include <linux/types.h>
 #include <uapi/linux/time.h>
 
@@ -51,7 +55,12 @@ struct tk_clock_offsets {
 	ktime_t			offs_boot;
 	ktime_t			offs_tai;
 	DECLARE_BITMAP(conv_aux_valid, __TK_POSSIBLE_AUX_CLOCKS);
-	struct tk_aux_mono_conv	conv_aux[__TK_POSSIBLE_AUX_CLOCKS];
+	struct tk_aux_mono_conv	conv_aux[__TK_POSSIBLE_AUX_CLOCKS]
+		__aligned(IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS) ? SMP_CACHE_BYTES : 1);
 };
 
+/* Avoid unnecessarily impacted cachelines. */
+static_assert(IS_ALIGNED(SMP_CACHE_BYTES, sizeof(struct tk_aux_mono_conv)) ||
+	      IS_ALIGNED(sizeof(struct tk_aux_mono_conv), SMP_CACHE_BYTES));
+
 #endif /* _LINUX_TIMEKEEPING_TYPES_H */
diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index e1760df5332a..0824c8629411 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -3326,6 +3326,18 @@ void do_timer(unsigned long ticks)
 	calc_global_load();
 }
 
+static void tk_copy_clock_offsets(struct tk_clock_offsets *dst, const struct tk_clock_offsets *src)
+{
+	unsigned int id;
+
+	/* Always copy system clocks and auxiliary clock validity flags. */
+	memcpy(dst, src, offsetofend(typeof(*src), conv_aux_valid));
+
+	/* Auxiliary clock conversion parameters are only copied as needed. */
+	for_each_set_bit(id, src->conv_aux_valid, ARRAY_SIZE(src->conv_aux))
+		dst->conv_aux[id] = src->conv_aux[id];
+}
+
 /**
  * ktime_get_update_offsets_now - hrtimer helper
  * @tko:	Pointer to a timekeeper offset struct to store the offsets
@@ -3352,7 +3364,7 @@ ktime_t ktime_get_update_offsets_now(struct tk_clock_offsets *tko)
 		base = ktime_add_ns(base, nsecs);
 
 		if (clock_seq != tk_offsets.clock_seq)
-			*tko = tk_offsets;
+			tk_copy_clock_offsets(tko, &tk_offsets);
 
 		/* Handle leapsecond insertion adjustments */
 		if (unlikely(base >= tk->next_leap_ktime))

-- 
2.56.1

