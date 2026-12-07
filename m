Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659893;
	b=5YFATpAyhcvd6iCA/kd+UbKJv8mwkcZLpfsHZQHR/prr5pSc3EYiLJCkUeHCf9eEiWq7
	 TP2qu3acSwgHLR2FprZxfk2n+BG13oHnlvSgxujZF0xm/xfdR9SSe4Pg/2BiFzjBZQSPp
	 mRj0/aPDkauqIXIEfiDtVe+ijZpPG1c5TCvG7zNaTKtj9Ha4PIEEGmu/8sxIZBL89htSe
	 HFqjtTO78Y8T2j3eTbq/ScLlqy9ddwsvPqSNJQUlwl/ogt1WSEqtlzwB+nDzKwPGl5tss
	 Cc9O0i9YL0I3rD2+DVz9ZnECNnYSqv6NBuQT7BYJPAbGkgsHw4mU/ej5pNN/zR+C+Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659893;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=huMhAxBGNj5Tr6zoooJj2jSiDUVjW0W1qCpgWeiccHQ=;
	b=Bn1ZEJd40ie/ExW2Buk/gt0ESaHK3n9luXXwCFqV2kAIutJL6Fn8qBpcFk+P1E9/fMwz
	 4LQLgN4U2GYck9vTSR9jnkiWCWUaIT4ZMdTzdxuMDUh3AWfPNhPvyXaOzH64qDtjdu+Rj
	 CNK2J+o8LBMRlEG1Kcn7suJURla52tcj8NMLvusQs7DT+6x42YWy2vFNvidMEaSZFooJx
	 Jlm3PUTgxqfUbgO2F4ubNDIQsn0vzt6zW5bAdnhRDH956oAV8CRby9dcQFeMsWt6U8qzl
	 h84jyk/nvr34cGLy9W5q8S39pNrji15I6OCgiOppcxNICUzWGOGSW1cVemGang2VaEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZRnl2cKf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="pud/Hsdt";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A233E60A6F50;
	Mon,  7 Dec 2026 16:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A233E60A6F50
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZRnl2cKf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=pud/Hsdt
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=huMhAxBGNj5Tr6zoooJj2jSiDUVjW0W1qCpgWeiccHQ=;
	b=ZRnl2cKf2tR1dO8i0aHNPe9FWdQXPhfbP1fq70ugzhPuMgzFmR+XnPblWahQezN3edwj2H
	w73e5fhpYUAMIo5MBib6RgNp+6Nov11LBBOOeSa7todynFKTkDH686rXTZWYBtWMJRMIeX
	RbGu7iWucq1r8Civ1uxqzYccXL368lE+UeE9kTIR81D7MvyOlhGrduDAc2MfbtvmHshbvf
	Kq4PyBHCg4owqlxinEoXFt3JfDz9I7ywf0Z6OZXKTdiPu5nqo6CyFRDTtE9J8X3fhJckFH
	675JIzkD4/spL1DDQ0ZB5Cz78eqC2dUZP+CWbuWnlApDBttGRdprB3gVkcnd5g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=huMhAxBGNj5Tr6zoooJj2jSiDUVjW0W1qCpgWeiccHQ=;
	b=pud/HsdtkkthzbKRiGgLQcsVyeVkzTyopGRDtDK4F3pBlzPiylmjb43dhicQHjWNFEaA8P
	/dITc+lcaMzbHQBw==
Date: Mon, 07 Dec 2026 17:10:16 +0100
Subject: [PATCH 15/40] timekeeping: Add a test for auxiliary to monotonic
 clock conversions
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
Message-Id: <20261207-auxclock-nanosleep-v1-15-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=9976;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=DI91GMRjhMNN7wHXc2F1lfu2FLWj5Rf0Sxj3pn5fDRk=;
 b=2ZivUykgAx9oBjcRmftSw91K7oqs3BjXjUNzjty8RI5e8tvujMKNd8YPBWuvz/jJGE79EaUhj
 rr9h+TvitdBDa+Sy+glOSDzQe4T05LrZju4VhIc9Jazduw9VejyLseU
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

Make sure that the conversion library between timestamps of auxiliary
clocks and the monotonic clock works.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 kernel/time/.kunitconfig     |   1 +
 kernel/time/Makefile         |   4 +-
 kernel/time/aux_clock_test.c | 191 +++++++++++++++++++++++++++++++++++++++++++
 kernel/time/timekeeping.c    |   5 ++
 kernel/time/timekeeping.h    |  12 +++
 5 files changed, 212 insertions(+), 1 deletion(-)

diff --git a/kernel/time/.kunitconfig b/kernel/time/.kunitconfig
index d60a611b2853..214d9a6d02e9 100644
--- a/kernel/time/.kunitconfig
+++ b/kernel/time/.kunitconfig
@@ -1,2 +1,3 @@
 CONFIG_KUNIT=y
 CONFIG_TIME_KUNIT_TEST=y
+CONFIG_POSIX_AUX_CLOCKS=y
diff --git a/kernel/time/Makefile b/kernel/time/Makefile
index eaf290c972f9..0e7331a8e1ad 100644
--- a/kernel/time/Makefile
+++ b/kernel/time/Makefile
@@ -32,4 +32,6 @@ obj-$(CONFIG_TEST_UDELAY)			+= test_udelay.o
 obj-$(CONFIG_TIME_NS)				+= namespace.o
 obj-$(CONFIG_TIME_NS_VDSO)			+= namespace_vdso.o
 obj-$(CONFIG_TEST_CLOCKSOURCE_WATCHDOG)		+= clocksource-wdtest.o
-obj-$(CONFIG_TIME_KUNIT_TEST)			+= time_test.o
+obj-$(CONFIG_TIME_KUNIT_TEST)			+= time_tests.o
+time_tests-y					:= time_test.o
+time_tests-$(CONFIG_POSIX_AUX_CLOCKS)		+= aux_clock_test.o
diff --git a/kernel/time/aux_clock_test.c b/kernel/time/aux_clock_test.c
new file mode 100644
index 000000000000..93666c9d2507
--- /dev/null
+++ b/kernel/time/aux_clock_test.c
@@ -0,0 +1,191 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <linux/clocksource.h>
+#include <linux/types.h>
+
+#include <kunit/test.h>
+
+#include "timekeeping.h"
+
+/* See kernel/time/timekeeping.c */
+#define TK_AUX_MONO_CONV_MAX_DELTA_NS		(180LL * NSEC_PER_SEC)
+
+static ktime_t tk_aux_mono_conv_error(ktime_t kt)
+{
+	/* For TK_AUX_MONO_CONV_SHIFT = 26 */
+	return  div_u64(kt * 2, 100000000);
+}
+
+struct mono_conv_test_case {
+	ktime_t	mono_base;
+	ktime_t	aux_base;
+	s8	speed_difference_percentage;
+	struct {
+		ktime_t mono, aux;
+	}	timestamps[8];
+};
+
+static const struct mono_conv_test_case mono_conv_test_cases[] = {
+	/* Identical clocks */
+	{
+		.mono_base			= 0,
+		.aux_base			= 0,
+		.speed_difference_percentage	= 0,
+		.timestamps			= {
+			{ .mono = 50,		.aux = 50 },
+			{ .mono = 100,		.aux = 100 },
+			{ .mono = 110,		.aux = 110 },
+			{ .mono = 120,		.aux = 120 },
+			{ .mono = 130,		.aux = 130 },
+			{ .mono = 1000000000,	.aux = 1000000000 },
+			{ .mono = 20000000000,	.aux = 20000000000 },
+			{ .mono = 300000000000,	.aux = 300000000000 },
+		},
+	},
+	/* Different bases */
+	{
+		.mono_base			= 100,
+		.aux_base			= 150,
+		.speed_difference_percentage	= 0,
+		.timestamps			= {
+			{ .mono = 50,		.aux = 100 },
+			{ .mono = 100,		.aux = 150 },
+			{ .mono = 110,		.aux = 160 },
+			{ .mono = 120,		.aux = 170 },
+			{ .mono = 130,		.aux = 180 },
+			{ .mono = 1000000000,	.aux = 1000000050 },
+			{ .mono = 20000000000,	.aux = 20000000050 },
+			{ .mono = 300000000000,	.aux = 300000000050 },
+		},
+	},
+	/* Aux clock runs faster */
+	{
+		.mono_base			= 100,
+		.aux_base			= 150,
+		.speed_difference_percentage	= 10,
+		.timestamps			= {
+			{ .mono = 50,		.aux = 95 },
+			{ .mono = 100,		.aux = 150 },
+			{ .mono = 110,		.aux = 161 },
+			{ .mono = 120,		.aux = 172 },
+			{ .mono = 130,		.aux = 183 },
+			{ .mono = 1000000000,	.aux = 1100000040 },
+			{ .mono = 20000000000,	.aux = 22000000040 },
+			{ .mono = 300000000000,	.aux = 330000000040 },
+		},
+	},
+	/* Aux clock runs slower */
+	{
+		.mono_base			= 100,
+		.aux_base			= 150,
+		.speed_difference_percentage	= -10,
+		.timestamps			= {
+			{ .mono = 50,		.aux = 105 },
+			{ .mono = 100,		.aux = 150 },
+			{ .mono = 110,		.aux = 159 },
+			{ .mono = 120,		.aux = 168 },
+			{ .mono = 130,		.aux = 177 },
+			{ .mono = 1000000000,	.aux = 900000060 },
+			{ .mono = 20000000000,	.aux = 18000000060 },
+			{ .mono = 300000000000,	.aux = 270000000060 },
+		},
+	},
+};
+
+static void mono_conv_test_desc(const struct mono_conv_test_case *params, char *desc)
+{
+	snprintf(desc, KUNIT_PARAM_DESC_SIZE,
+		 "mono_base=%4lld aux_base=%4lld speed_difference=%3d%%",
+		 params->mono_base, params->aux_base, params->speed_difference_percentage);
+}
+
+KUNIT_ARRAY_PARAM(mono_conv, mono_conv_test_cases, mono_conv_test_desc);
+
+static void setup_aux_mono_conv(struct tk_aux_mono_conv *conv, s8 speed_difference_percentage,
+				ktime_t mono_base, ktime_t aux_base)
+{
+	u32 mono_mult, aux_mult, shift;
+
+	clocks_calc_mult_shift(&mono_mult, &shift, 1, 1, 200);
+	aux_mult = div_u64((u64)mono_mult * (100 + speed_difference_percentage), 100);
+
+	tk_aux_capture_mono_conv(conv, mono_base, mono_mult, aux_base, aux_mult);
+}
+
+#define AUX_MONO_CONV_EXPECT_CLOSE(_test, _actual, _expected)			\
+({										\
+	ktime_t actual, expected, lower_bound, upper_bound, error;		\
+										\
+	actual = (_actual);							\
+	expected = (_expected);							\
+	error = tk_aux_mono_conv_error(expected);				\
+	lower_bound = expected - error - 1;					\
+	upper_bound = expected + error;						\
+										\
+	KUNIT_EXPECT_TRUE_MSG((_test),						\
+			      actual >= lower_bound && actual <= upper_bound,	\
+			      "where\n"						\
+				"\tlower_bound = %lld\n"			\
+				"\tactual      = %lld\n"			\
+				"\tupper_bound = %lld",				\
+				lower_bound, actual, upper_bound);		\
+})
+
+static void mono_conv(struct kunit *test)
+{
+	const struct mono_conv_test_case *params = test->param_value;
+	struct tk_aux_mono_conv conv;
+
+	setup_aux_mono_conv(&conv, params->speed_difference_percentage,
+			    params->mono_base, params->aux_base);
+
+	for (size_t i = 0; i < ARRAY_SIZE(params->timestamps); i++) {
+		ktime_t mono, aux, expected_mono, expected_aux, converted_mono, converted_aux;
+
+		mono = params->timestamps[i].mono;
+		aux = params->timestamps[i].aux;
+		kunit_info(test, "timestamp mono=%lld aux=%lld\n", mono, aux);
+
+		/* Sanity check against explicit divisions. */
+		expected_aux = mono - conv.mono_base;
+		expected_aux *= 100 + params->speed_difference_percentage;
+		expected_aux = div_s64(expected_aux, 100);
+		expected_aux += conv.aux_base;
+
+		KUNIT_ASSERT_EQ(test, aux, expected_aux);
+
+		if (abs(mono - conv.mono_base) <= TK_AUX_MONO_CONV_MAX_DELTA_NS) {
+			converted_aux = ktime_mono_to_aux(&conv, mono);
+			AUX_MONO_CONV_EXPECT_CLOSE(test, converted_aux, aux);
+		} else {
+			/* Larger values are illegal to pass. */
+		}
+
+		converted_mono = ktime_aux_to_mono(&conv, aux);
+		if (abs(aux - conv.aux_base) <= TK_AUX_MONO_CONV_MAX_DELTA_NS) {
+			AUX_MONO_CONV_EXPECT_CLOSE(test, converted_mono, mono);
+		} else {
+			/* Large values are clamped. */
+			expected_mono = TK_AUX_MONO_CONV_MAX_DELTA_NS;
+			expected_mono *= 100;
+			expected_mono = div_s64(expected_mono,
+						100 + params->speed_difference_percentage);
+			expected_mono += conv.mono_base;
+
+			AUX_MONO_CONV_EXPECT_CLOSE(test, converted_mono, expected_mono);
+		}
+	}
+
+}
+
+static struct kunit_case auxclock_test_cases[] = {
+	KUNIT_CASE_PARAM(mono_conv, mono_conv_gen_params),
+	{}
+};
+
+static struct kunit_suite auxclock_test_suite = {
+	.name		= "auxclock",
+	.test_cases	= auxclock_test_cases,
+};
+
+kunit_test_suite(auxclock_test_suite);
diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 328b3f17a768..47c5877e2a30 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -157,7 +157,9 @@ static inline u32 tk_aux_calc_conv_mult(u32 this_mult, u32 other_mult)
 	return div_u64(((u64)1 << TK_AUX_MONO_CONV_SHIFT) * other_mult, this_mult);
 }
 
+#if !IS_ENABLED(CONFIG_TIME_KUNIT_TEST)
 static inline
+#endif
 void tk_aux_capture_mono_conv(struct tk_aux_mono_conv *conv,
 			      ktime_t mono_now, u32 mono_mult,
 			      ktime_t aux_now, u32 aux_mult)
@@ -173,6 +175,7 @@ void tk_aux_capture_mono_conv(struct tk_aux_mono_conv *conv,
 		conv->aux_mult = aux_mult;
 	}
 }
+EXPORT_SYMBOL_FOR_TIME_TEST(tk_aux_capture_mono_conv);
 
 static __always_inline
 u64 tk_aux_mono_conv_mul_shr_ns(u64 delta, u32 conv_mult)
@@ -220,6 +223,7 @@ ktime_t ktime_mono_to_aux(const struct tk_aux_mono_conv *c, ktime_t mono)
 
 	return ktime_add(c->aux_base, aux_delta);
 }
+EXPORT_SYMBOL_FOR_TIME_TEST(ktime_mono_to_aux);
 
 /**
  * ktime_aux_to_mono() - Convert an auxiliary clock timestamp to a monotonic clock one.
@@ -256,6 +260,7 @@ ktime_t ktime_aux_to_mono(const struct tk_aux_mono_conv *c, ktime_t aux)
 
 	return ktime_add(c->mono_base, mono_delta);
 }
+EXPORT_SYMBOL_FOR_TIME_TEST(ktime_aux_to_mono);
 
 #else
 static inline bool tk_get_aux_ts64(unsigned int tkid, struct timespec64 *ts)
diff --git a/kernel/time/timekeeping.h b/kernel/time/timekeeping.h
index 936e189fd1dd..0fd9ac7cb463 100644
--- a/kernel/time/timekeeping.h
+++ b/kernel/time/timekeeping.h
@@ -14,6 +14,12 @@ bool ktime_expiry_to_cycles(enum clocksource_ids id, ktime_t expires_ns, u64 *cy
 ktime_t ktime_mono_to_aux(const struct tk_aux_mono_conv *c, ktime_t mono);
 ktime_t ktime_aux_to_mono(const struct tk_aux_mono_conv *c, ktime_t aux);
 
+#if IS_ENABLED(CONFIG_TIME_KUNIT_TEST)
+void tk_aux_capture_mono_conv(struct tk_aux_mono_conv *conv,
+			      ktime_t mono_now, u32 mono_mult,
+			      ktime_t aux_now, u32 aux_mult);
+#endif
+
 extern int timekeeping_valid_for_hres(void);
 extern u64 timekeeping_max_deferment(void);
 extern void timekeeping_warp_clock(void);
@@ -36,4 +42,10 @@ extern seqcount_raw_spinlock_t jiffies_seq;
 
 #define CS_NAME_LEN	32
 
+#if IS_MODULE(CONFIG_TIME_KUNIT_TEST)
+#define EXPORT_SYMBOL_FOR_TIME_TEST(_symbol)	EXPORT_SYMBOL_FOR_MODULES(_symbol, "time_tests")
+#else
+#define EXPORT_SYMBOL_FOR_TIME_TEST(_symbol)
+#endif
+
 #endif

-- 
2.56.1

