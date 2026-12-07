Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659888;
	b=pkXJPH6yiHpD1kRbKYZZlk4Tx8/7bsKbLy9jhdCF8WjgpLo2brxinmGr6fyU7jtPFUDQ
	 ooTdE1a3OnRjNjiZBsZstUu7MlqJDZ8f30oQuxH2/+KMyQqVqtZ6vtQ2krvHpifSSbtR+
	 pGgIf0MJHgjJ/ny6iI85Cl5SfA3tgAQNPuXdbMLSqY9ovHsFQXJRmbESB4/ms7oe4H/ho
	 YOx4i7sbbKtM8+3VjGZjA9ehCbgkByfEXRFlFpZ+UD8C8GCDMMafqtkPtoo9Oe1JA0u7A
	 kops1LD2SUp33GGt854SEUf+TyT2pNvxM7B5LKq06Ty9CEH+J0wBvefNB6xNwOSSarg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659888;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=WGFcqCTzNcuZ+WDkIUHy3Ynvl1ZmI9zYi8FwkP46MMs=;
	b=cZVpKu4Xi52pkSzGyJmeeVLGN7mx7KEmAEIl8rvCVRHBCcMYJm07dPYk4KaCqocWyAr9
	 J9UDC8LY/F3/1zFfoTGCfRxIEzQgMshwSfYYUmgRMiNwQCVFacDRZpCoOKHNR/quD8n3p
	 4a8o1+Tlvf+I+Jzuae0wIM0QAM/5reuUOSTVOzK36tfe60xwM7beu9PGF9o3EtBzNROek
	 VClA6kF9aDTLgXRMG2mKWW+8557adGGeGBgjQhUkqBYkMJh0nT16NuywNfPgDLMyoaCyj
	 gLEe9SQ6TrGXruY9Q9P6LsCbOKAiLeH3yZkVpe6YjzcMxABWqlXDZ5AT+Ic1xExFvPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=hf2QZoir;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qMEjTcF2;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FC160A380F;
	Mon,  7 Dec 2026 16:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6FC160A380F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=hf2QZoir;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qMEjTcF2
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659886;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WGFcqCTzNcuZ+WDkIUHy3Ynvl1ZmI9zYi8FwkP46MMs=;
	b=hf2QZoirNA4ZOcl/2ZnmDGNHdsMLZK504zdPH5hsJcSFcbQhgVPAsHO2rbx3W34pNIWnug
	tW7poY33o+fohJk1zwKUsCUyz/EWRBM+qJnWxMyhI0X2sq2bxyH1MQ/huIguAWp9XtDDst
	T7WGcUwAIStXgY2Ic/IoqjefihU/x1gX/cMkMTiuMgYfTLsJvhiFCdCNFE9EaYootWaGJw
	2K77qYIOXsDbn8M6lcx/sv4/UvMgcCnQLa5Nxhh4uOM0fPXZizP62gS9arlV4kesx9byLd
	jbVimxCnDaLuzFjE68uuldWxaN8AWqkigLgo7KFe6+H8PJDPSxf9Lzd2p0gopw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659886;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WGFcqCTzNcuZ+WDkIUHy3Ynvl1ZmI9zYi8FwkP46MMs=;
	b=qMEjTcF2FjSFV2xoiilHC8UFT/8ps+tJTVrQE4qCZ/zcuI8iXgGTX1YfQ74+6obi1rijqQ
	gyEb8cgToUahvIBA==
Date: Mon, 07 Dec 2026 17:10:10 +0100
Subject: [PATCH 09/40] hrtimer: Move the clock base offset storage to
 hrtimer_cpu_base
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
Message-Id: <20261207-auxclock-nanosleep-v1-9-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=4864;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=ux4RZ9rktiARBA00br/jYbwDYy+Xg4Ma1m/t5MWMJjc=;
 b=Z7b1WBcsowsgInPGzCnJHZ+9IXHAAmd6Zfibk7BH9aMSUa8lyvcKMA1xKV3cvRtJ/iDBXACDA
 Ok1SI7fHAraDkmt5dAiVZN9SynKV5LFZ1AX+oKNbSz3l6gtJrMT5X+T
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

Doing so will simplify the synchronization of the offsets with the
timekeeper core, as both subsystems are now using
'struct tk_clock_offsets'.

Use if-else over a switch block in hrtimer_clock_base_offset(),
as that will reduce churn when support for auxiliary clocks is going
to be added.

Add an always 0 dummy offset for CLOCK_MONOTONIC to the cpu base.
There is no point in storing it in tk_offsets and copying it around.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 include/linux/hrtimer_bases.h |  7 +++++--
 kernel/time/hrtimer.c         | 40 +++++++++++++++++++++-------------------
 2 files changed, 26 insertions(+), 21 deletions(-)

diff --git a/include/linux/hrtimer_bases.h b/include/linux/hrtimer_bases.h
index 72a447ae78cb..1c8db68ebd7e 100644
--- a/include/linux/hrtimer_bases.h
+++ b/include/linux/hrtimer_bases.h
@@ -4,6 +4,7 @@
 
 #include <linux/hrtimer.h>
 #include <linux/ktime.h>
+#include <linux/timekeeping_types.h>
 #include <linux/timerqueue.h>
 #include <linux/seqlock.h>
 
@@ -24,7 +25,6 @@
  * @running:		pointer to the currently running hrtimer
  * @active:		red black tree root node for the active timers
  * @offset:		Pointer to the offset of this clock to the monotonic base.
- * @_offset:		offset of this clock to the monotonic base.
  */
 struct hrtimer_clock_base {
 	struct hrtimer_cpu_base		*cpu_base;
@@ -35,7 +35,6 @@ struct hrtimer_clock_base {
 	struct hrtimer			*running;
 	struct timerqueue_linked_head	active;
 	const ktime_t			*offset;
-	ktime_t				_offset;
 } __hrtimer_clock_base_align;
 
 enum hrtimer_base_type {
@@ -76,6 +75,8 @@ enum hrtimer_base_type {
  * @softirq_expires_next:	Time to check, if soft queues needs also to be expired
  * @softirq_next_timer:		Pointer to the first expiring softirq based timer
  * @deferred_expires_next:	Cached expires next value for deferred rearm
+ * @offs_none:			Always zero for CLOCK_MONOTONIC hrtimer_clock_base::offset.
+ * @tk_offsets:			Timekeeping clock offsets to CLOCK_MONOTONIC
  * @clock_base:			Array of clock bases for this cpu
  *
  * Note: next_timer is just an optimization for __remove_hrtimer().
@@ -108,6 +109,8 @@ struct hrtimer_cpu_base {
 	ktime_t				softirq_expires_next;
 	struct hrtimer			*softirq_next_timer;
 	ktime_t				deferred_expires_next;
+	const ktime_t			offs_none;
+	struct tk_clock_offsets		tk_offsets;
 	struct hrtimer_clock_base	clock_base[HRTIMER_MAX_CLOCK_BASES];
 	call_single_data_t		csd;
 } ____cacheline_aligned;
diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
index d1a7e3cfeb99..a0777155587e 100644
--- a/kernel/time/hrtimer.c
+++ b/kernel/time/hrtimer.c
@@ -684,24 +684,7 @@ static inline ktime_t hrtimer_update_base(struct hrtimer_cpu_base *base)
 {
 	lockdep_assert_held(&base->lock);
 
-	struct tk_clock_offsets offsets = {
-		.offs_real = base->clock_base[HRTIMER_BASE_REALTIME]._offset,
-		.offs_boot = base->clock_base[HRTIMER_BASE_BOOTTIME]._offset,
-		.offs_tai = base->clock_base[HRTIMER_BASE_TAI]._offset,
-	};
-
-	ktime_t now = ktime_get_update_offsets_now(&base->clock_was_set_seq, &offsets);
-
-	base->clock_base[HRTIMER_BASE_REALTIME]._offset = offsets.offs_real;
-	base->clock_base[HRTIMER_BASE_REALTIME_SOFT]._offset = offsets.offs_real;
-
-	base->clock_base[HRTIMER_BASE_BOOTTIME]._offset = offsets.offs_boot;
-	base->clock_base[HRTIMER_BASE_BOOTTIME_SOFT]._offset = offsets.offs_boot;
-
-	base->clock_base[HRTIMER_BASE_TAI]._offset = offsets.offs_tai;
-	base->clock_base[HRTIMER_BASE_TAI_SOFT]._offset = offsets.offs_tai;
-
-	return now;
+	return ktime_get_update_offsets_now(&base->clock_was_set_seq, &base->tk_offsets);
 }
 
 /*
@@ -2560,6 +2543,25 @@ SYSCALL_DEFINE2(nanosleep_time32, struct old_timespec32 __user *, rqtp,
 }
 #endif
 
+static void hrtimer_clock_base_setup_offset(const struct hrtimer_cpu_base *cpu_base,
+					    struct hrtimer_clock_base *base)
+{
+	if (base->clockid == CLOCK_MONOTONIC)
+		base->offset = &cpu_base->offs_none;
+
+	else if (base->clockid == CLOCK_REALTIME)
+		base->offset = &cpu_base->tk_offsets.offs_real;
+
+	else if (base->clockid == CLOCK_BOOTTIME)
+		base->offset = &cpu_base->tk_offsets.offs_boot;
+
+	else if (base->clockid == CLOCK_TAI)
+		base->offset = &cpu_base->tk_offsets.offs_tai;
+
+	else
+		WARN_ON(1);
+}
+
 /*
  * Functions related to boot-time initialization:
  */
@@ -2571,7 +2573,7 @@ int hrtimers_prepare_cpu(unsigned int cpu)
 		struct hrtimer_clock_base *clock_b = &cpu_base->clock_base[i];
 
 		clock_b->cpu_base = cpu_base;
-		clock_b->offset = &clock_b->_offset;
+		hrtimer_clock_base_setup_offset(cpu_base, clock_b);
 		seqcount_raw_spinlock_init(&clock_b->seq, &cpu_base->lock);
 		timerqueue_linked_init_head(&clock_b->active);
 	}

-- 
2.56.1

