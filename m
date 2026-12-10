Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926283;
	b=JEn9cT6W83ByKZVPsxwcvP61pA8yPQioMQ+lH91l0so0s+00Tt39aOSI4F5GE32ZEIeP
	 zZfAGZvWjTlMKZjzNreHfh5/or00arIrxC3AsV8S2xRSmTeuTxJ0pPD4qM+/3PorFkZF6
	 dcKJyI4gNKGqLhfpuccX3uGI0Ty60//T0AfNXuWEr7+4mcO2i4grt0T6813+XZhf/mQFt
	 +mrRm/hMMwoPbBQfXj1KOGZ0gkVyWWKZBbnTZo0eysddT90MKOMWHmnVC8TBq5h/uehZB
	 PlcnWhwvJB0yWrg8L+frNk1FwEPVLj7ag+aSqBvZPqexWlIz0QPqQY7vdgWRcvZAjAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=H+82Nr0YOdmD2AWmTY7rbEnDCaTgFlvs50SVjJ63Gz4=;
	b=vOLeiHbjBIzzWDnoO7dI1se+UnLh2dWc0CgHm/52NUwo67qBS59qwn/TbX541eddEUwX
	 qQVN2guikyQGT6R6QcsEtBKeDTAXsxBI0EZeRXbj3uhd4+8Te5qegxcx+ZQNpU7CTFYeT
	 SLcaB6wHYZlBN2iZU4VP9W87peCowRbZ9UdGHEbXTmuGti9L/cTtJJVz09q4wYw7LH7z1
	 v8jFa3wl/OOLqjLxIOGPM+GaKTrW5IzTK1b93n5783ar37ADM8jNBPOoGEbb6q9rtMQsi
	 eHdkMF+99I7mVOhkS0yIkxLudQJ2mrMBP8YeSI4yXnkxbQmE0vVhKOUoy8DKQEIqT2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gcNlV9gM;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB77606A6A2
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB77606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gcNlV9gM
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-49953abe51fso711085e9.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796926279; x=1797531079; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H+82Nr0YOdmD2AWmTY7rbEnDCaTgFlvs50SVjJ63Gz4=;
        b=gcNlV9gMvSI0+zYRiKTmerQuKizZ0vEkYXAhKOJCPi6DupYlUrVcXf2acucxQbL660
         RRM6pNOz2vdMbbaFHZD5gWe42q4BfNghpgKPWA5qtT9YWLLg0JXjGGBNybbYb/AR5Obm
         36X2GmNvbvhrTI0gUestJ4IT3ycPGyuOXicuBas48cZ9yFBHaPifFkzNjS7Bm/ac6qtY
         P0qx1rZKIKJBlmvW8NwOFsHZYEVInN59FL1NJK59vDCbAAiDOMOeFfDyGPGzmxZDhVAL
         draXhPyosDX3t9kywSp3aIfdQ8qOzQO4LYG+3fEAcgsw3y35p/Jwo5W8AnzCmYukwSvB
         +XbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926279; x=1797531079;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H+82Nr0YOdmD2AWmTY7rbEnDCaTgFlvs50SVjJ63Gz4=;
        b=zpBDeisdrFYkv9+mRe1kvwge3LRzYh8X8Yta/JZbQIiWaecTwtHzUonPd/4Fa0Izqa
         ZG5/qWIEUVeXe8LDDl9yGFYwHe4JVCEtriqhQSHWe7k2xj9HSecY3zKFscrRVyzPzfwg
         yIOtjoG/fwXZEXzLyEkCckt60ORkGD91xr9x/g0JQx6V19kf2hw1SC65iBIvhqWSpaFE
         UYbHxiFiU//jmn26PZH8661Z6rsJ/qgm92ZDDv7BA1QuL5y15WBnLpr0TgD7b220Gx0d
         wCjcC9KU++xyWyQ+CZ9EsV6/pMlat+Ynb7+b6C2dRWjKq4KmT6uOKaCFWp94ODzVyxuf
         GvPg==
X-Forwarded-Encrypted: i=1; AL+hErGwQMC71GB/tZsP1cw0/gHhERtSBz//JuSu/6VuJP9gmPOQPi7UQl5bwBi+0PvaBu5Ox/Q2qFeXZ0jOPZRGkKkjeTM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DhPrODc0va31ktFr+1jsSMXMeNK/cMtOFvrVHrelK6hUSzn1n
	9xZKq+cR2f4PwWLA5UkSRx7OKjCM00I+bJTrGL8LdceRkFA55TSKj7W0zhxywhBOmjin0kjjR7h
	ALBVTsIDRGT5/uGsyBa3+xQ==
X-Received: from wmqo5.prod.google.com ([2002:a05:600c:4fc5:b0:4bb:5d5c:ab85])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a210:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bc27a54411mr1589095e9.35.1796926279132;
 Thu, 10 Dec 2026 10:11:19 -0800 (PST)
Date: Thu, 10 Dec 2026 18:05:41 +0000
In-Reply-To: <20261210180542.276431-1-vdonnefort@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210180542.276431-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210180542.276431-4-vdonnefort@google.com>
Subject: [PATCH v3 3/4] rv: Add rb_head tracing monitor
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a per-CPU hybrid automaton monitor under a new tracing container to
verify ring-buffer head page flag transitions in rb_handle_head_page().

Each transition of the model corresponds to a modification of a single
link of the ring buffer. Additionally, it tracks the nesting depth, the
number of update and head_update links. The stable state (head) must
have no update link, no head_update link and no nested writer.

To model accurately the transitions, the tracepoint must be called
alongside the link modification. If an NMI or nested tracing comes in
between, the tracking is reset.

Suggested-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 include/trace/events/ring_buffer.h            |  21 ++
 kernel/trace/ring_buffer.c                    |  57 ++++-
 kernel/trace/rv/Kconfig                       |   4 +
 kernel/trace/rv/Makefile                      |   4 +
 kernel/trace/rv/monitors/rb_head/Kconfig      |  16 ++
 kernel/trace/rv/monitors/rb_head/rb_head.c    | 226 ++++++++++++++++++
 kernel/trace/rv/monitors/rb_head/rb_head.h    | 111 +++++++++
 .../trace/rv/monitors/rb_head/rb_head_trace.h |  19 ++
 kernel/trace/rv/monitors/tracing/Kconfig      |  10 +
 kernel/trace/rv/monitors/tracing/tracing.c    |  34 +++
 kernel/trace/rv/monitors/tracing/tracing.h    |   3 +
 kernel/trace/rv/rv_trace.h                    |   1 +
 tools/verification/models/tracing/rb_head.dot |  15 ++
 13 files changed, 519 insertions(+), 2 deletions(-)
 create mode 100644 include/trace/events/ring_buffer.h
 create mode 100644 kernel/trace/rv/monitors/rb_head/Kconfig
 create mode 100644 kernel/trace/rv/monitors/rb_head/rb_head.c
 create mode 100644 kernel/trace/rv/monitors/rb_head/rb_head.h
 create mode 100644 kernel/trace/rv/monitors/rb_head/rb_head_trace.h
 create mode 100644 kernel/trace/rv/monitors/tracing/Kconfig
 create mode 100644 kernel/trace/rv/monitors/tracing/tracing.c
 create mode 100644 kernel/trace/rv/monitors/tracing/tracing.h
 create mode 100644 tools/verification/models/tracing/rb_head.dot

diff --git a/include/trace/events/ring_buffer.h b/include/trace/events/ring_buffer.h
new file mode 100644
index 000000000000..795ae724ec2f
--- /dev/null
+++ b/include/trace/events/ring_buffer.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#undef TRACE_SYSTEM
+#define TRACE_SYSTEM ring_buffer
+
+#if !defined(_TRACE_RING_BUFFER_H) || defined(TRACE_HEADER_MULTI_READ)
+#define _TRACE_RING_BUFFER_H
+
+#include <linux/tracepoint.h>
+
+struct ring_buffer_per_cpu;
+
+DECLARE_TRACE(rb_head_page_set,
+	      TP_PROTO(struct ring_buffer_per_cpu *cpu_buffer,
+		       int old_flag, int new_flag,
+		       unsigned long committing, bool reset),
+	      TP_ARGS(cpu_buffer, old_flag, new_flag, committing, reset));
+
+#endif /* _TRACE_RING_BUFFER_H */
+
+/* This part must be outside protection */
+#include <trace/define_trace.h>
diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index f2048267e2e8..e0cd2184dee5 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -39,6 +39,12 @@
 
 #include "trace.h"
 
+#ifdef CONFIG_RV_MON_RB_HEAD
+#define CREATE_TRACE_POINTS
+#include <trace/events/ring_buffer.h>
+#undef CREATE_TRACE_POINTS
+#endif
+
 /*
  * The "absolute" timestamp in the buffer is only 59 bits.
  * If a clock has the 5 MSBs set, it needs to be saved and
@@ -1415,6 +1421,15 @@ rb_head_page_deactivate(struct ring_buffer_per_cpu *cpu_buffer)
 		rb_list_head_clear(hd);
 }
 
+#ifdef CONFIG_RV_MON_RB_HEAD
+struct rb_head_page_set_tp_state {
+	local_t	active;
+	local_t	missed;
+};
+
+static DEFINE_PER_CPU(struct rb_head_page_set_tp_state, rb_head_page_set_tp_state);
+#endif
+
 static int rb_head_page_set(struct ring_buffer_per_cpu *cpu_buffer,
 			    struct buffer_page *head,
 			    struct buffer_page *prev,
@@ -1428,8 +1443,46 @@ static int rb_head_page_set(struct ring_buffer_per_cpu *cpu_buffer,
 
 	val &= ~RB_FLAG_MASK;
 
-	ret = cmpxchg((unsigned long *)&list->next,
-		      val | old_flag, val | new_flag);
+#ifdef CONFIG_RV_MON_RB_HEAD
+	if (__trace_rb_head_page_set_tp_enabled()) {
+		struct rb_head_page_set_tp_state *state;
+		unsigned long flags;
+		bool interrupted;
+
+		/*
+		 * The tracepoint must always be paired with the cmpxchg.
+		 * Disable interrupts and defer resets if the pairing breaks
+		 * (NMIs, recursive tracing or extended RCU quiescent states).
+		 */
+		raw_local_irq_save(flags);
+		state = this_cpu_ptr(&rb_head_page_set_tp_state);
+		interrupted = local_inc_return(&state->active) > 1;
+
+		ret = cmpxchg((unsigned long *)&list->next,
+			      val | old_flag, val | new_flag);
+
+		if (ret == (val | old_flag)) {
+			if (unlikely(interrupted || !rcu_is_watching())) {
+				local_set(&state->missed, 1);
+			} else {
+				/* Hide unannotated raw_local_irq_save() */
+				lockdep_off();
+				trace_call__rb_head_page_set_tp(cpu_buffer, old_flag, new_flag,
+								local_read(&cpu_buffer->committing),
+								local_xchg(&state->missed, 0));
+				lockdep_on();
+			}
+		}
+
+		barrier();
+		local_dec(&state->active);
+		raw_local_irq_restore(flags);
+	} else
+#endif
+	{
+		ret = cmpxchg((unsigned long *)&list->next,
+			      val | old_flag, val | new_flag);
+	}
 
 	/* check if the reader took the page */
 	if ((ret & ~RB_FLAG_MASK) != val)
diff --git a/kernel/trace/rv/Kconfig b/kernel/trace/rv/Kconfig
index 9bfd429ffdea..123d03b41ee3 100644
--- a/kernel/trace/rv/Kconfig
+++ b/kernel/trace/rv/Kconfig
@@ -84,6 +84,10 @@ source "kernel/trace/rv/monitors/deadline/Kconfig"
 source "kernel/trace/rv/monitors/nomiss/Kconfig"
 # Add new deadline monitors here
 
+source "kernel/trace/rv/monitors/tracing/Kconfig"
+source "kernel/trace/rv/monitors/rb_head/Kconfig"
+# Add new tracing monitors here
+
 # Add new monitors here
 
 config RV_REACTORS
diff --git a/kernel/trace/rv/Makefile b/kernel/trace/rv/Makefile
index c895d81dfdad..d0a825746fd7 100644
--- a/kernel/trace/rv/Makefile
+++ b/kernel/trace/rv/Makefile
@@ -1,6 +1,8 @@
 # SPDX-License-Identifier: GPL-2.0
 
 ccflags-y += -I $(src)		# needed for trace events
+ccflags-remove-$(CONFIG_FUNCTION_TRACER) += $(CC_FLAGS_FTRACE)
+KCSAN_SANITIZE := n
 
 obj-$(CONFIG_RV) += rv.o
 obj-$(CONFIG_RV_MON_WIP) += monitors/wip/wip.o
@@ -21,6 +23,8 @@ obj-$(CONFIG_RV_MON_STALL) += monitors/stall/stall.o
 obj-$(CONFIG_RV_MON_DEADLINE) += monitors/deadline/deadline.o
 obj-$(CONFIG_RV_MON_NOMISS) += monitors/nomiss/nomiss.o
 obj-$(CONFIG_RV_MON_WAKEUP) += monitors/wakeup/wakeup.o
+obj-$(CONFIG_RV_MON_TRACING) += monitors/tracing/tracing.o
+obj-$(CONFIG_RV_MON_RB_HEAD) += monitors/rb_head/rb_head.o
 # Add new monitors here
 obj-$(CONFIG_RV_REACTORS) += rv_reactors.o
 obj-$(CONFIG_RV_REACT_PRINTK) += reactor_printk.o
diff --git a/kernel/trace/rv/monitors/rb_head/Kconfig b/kernel/trace/rv/monitors/rb_head/Kconfig
new file mode 100644
index 000000000000..0b11dde9df2f
--- /dev/null
+++ b/kernel/trace/rv/monitors/rb_head/Kconfig
@@ -0,0 +1,16 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+config RV_MON_RB_HEAD
+	depends on RV
+	depends on RV_MON_TRACING
+	depends on RING_BUFFER
+	default y
+	select HA_MON_EVENTS_IMPLICIT
+	bool "rb_head monitor"
+	help
+	  Monitor to verify ring buffer head page transitions during
+	  rb_handle_head_page() updates.
+	  This monitor is part of the tracing monitors collection.
+
+	  For further information, see:
+	    Documentation/trace/rv/runtime-verification.rst
diff --git a/kernel/trace/rv/monitors/rb_head/rb_head.c b/kernel/trace/rv/monitors/rb_head/rb_head.c
new file mode 100644
index 000000000000..50e6065ebf45
--- /dev/null
+++ b/kernel/trace/rv/monitors/rb_head/rb_head.c
@@ -0,0 +1,226 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/ftrace.h>
+#include <linux/tracepoint.h>
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/init.h>
+#include <linux/percpu.h>
+#include <linux/rv.h>
+#include <rv/instrumentation.h>
+
+#define MODULE_NAME "rb_head"
+
+#include <trace/events/ring_buffer.h>
+#include <rv_trace.h>
+#include <monitors/tracing/tracing.h>
+
+#define RV_MON_TYPE RV_MON_PER_CPU
+/* rb_head_page_set() already disables IRQs and preemption, and can run in NMI */
+#define da_implicit_guard()
+#include "rb_head.h"
+#include <rv/ha_monitor.h>
+
+/* Must match kernel/trace/ring_buffer.c */
+#define RB_PAGE_NORMAL		0UL
+#define RB_PAGE_HEAD		1UL
+#define RB_PAGE_UPDATE		2UL
+#define RB_PAGE_HEAD_UPDATE	(RB_PAGE_HEAD | RB_PAGE_UPDATE)
+
+/*
+ * Per-CPU state for the monitored head-page update cycle:
+ * @cpu_buffer:		currently monitored ring_buffer_per_cpu
+ * @base_committing:	committing depth of the outer writer
+ * @committing:		committing depth of the current transition
+ * @nr_update:		number of live RB_PAGE_UPDATE links
+ * @nr_head_update:	number of live RB_PAGE_HEAD_UPDATE links
+ */
+struct rb_head_cpu {
+	struct ring_buffer_per_cpu *cpu_buffer;
+	unsigned long base_committing;
+	unsigned long committing;
+	unsigned int nr_update;
+	unsigned int nr_head_update;
+};
+
+static DEFINE_PER_CPU(struct rb_head_cpu, rb_head_cpu);
+
+static u64 ha_get_env(struct ha_monitor *ha_mon, enum envs_rb_head env, u64 time_ns)
+{
+	struct rb_head_cpu *cpu = this_cpu_ptr(&rb_head_cpu);
+
+	switch (env) {
+	case committing_rb_head:
+		return cpu->committing;
+	case nr_head_update_rb_head:
+		return cpu->nr_head_update;
+	case nr_update_rb_head:
+		return cpu->nr_update;
+	default:
+		return ENV_INVALID_VALUE;
+	}
+}
+
+static bool ha_verify_constraint(struct ha_monitor *ha_mon,
+				 enum states curr_state, enum events event,
+				 enum states next_state, u64 time_ns)
+{
+	struct rb_head_cpu *cpu = this_cpu_ptr(&rb_head_cpu);
+
+	if (event == set_update_rb_head) {
+		cpu->base_committing = cpu->committing;
+		cpu->nr_update = 1;
+		cpu->nr_head_update = 0;
+		return true;
+	}
+
+	if (cpu->committing < cpu->base_committing)
+		return false;
+
+	switch (event) {
+	case set_update_nested_rb_head:
+		if (cpu->committing <= cpu->base_committing)
+			return false;
+		if (!cpu->nr_head_update)
+			return false;
+		cpu->nr_update++;
+		cpu->nr_head_update--;
+		return true;
+	case set_head_update_rb_head:
+		cpu->nr_head_update++;
+		return true;
+	case clear_head_update_rb_head:
+		if (cpu->nr_head_update <= 1)
+			return false;
+		cpu->nr_head_update--;
+		return true;
+	case clear_update_rb_head:
+		if (!cpu->nr_update)
+			return false;
+		cpu->nr_update--;
+		return true;
+	case clear_last_update_rb_head:
+		if (cpu->nr_update != 1 || cpu->nr_head_update != 1)
+			return false;
+		cpu->nr_update--;
+		return true;
+	case set_head_rb_head:
+		if (cpu->committing != cpu->base_committing)
+			return false;
+		if (cpu->nr_update || cpu->nr_head_update != 1)
+			return false;
+		cpu->nr_head_update--;
+		return true;
+	default:
+		return false;
+	}
+}
+
+static void handle_rb_head_page_set(void *data,
+				    struct ring_buffer_per_cpu *cpu_buffer,
+				    int old_flag, int new_flag,
+				    unsigned long committing, bool reset)
+{
+	struct rb_head_cpu *cpu = this_cpu_ptr(&rb_head_cpu);
+
+	if (!da_monitor_enabled())
+		return;
+
+	/*
+	 * A transition was missed due to an NMI, recursive tracing, or an RCU
+	 * extended quiescent state. Reset the monitor to re-sync.
+	 */
+	if (unlikely(reset)) {
+		da_monitor_reset(da_get_monitor());
+		return;
+	}
+
+	if (cpu->cpu_buffer != cpu_buffer) {
+		da_monitor_reset(da_get_monitor());
+		cpu->cpu_buffer = cpu_buffer;
+	}
+
+	cpu->committing = committing;
+
+	switch (new_flag) {
+	case RB_PAGE_UPDATE:
+		if (old_flag == RB_PAGE_HEAD)
+			da_handle_event(set_update_rb_head);
+		else
+			da_handle_event(set_update_nested_rb_head);
+		break;
+	case RB_PAGE_HEAD_UPDATE:
+		da_handle_event(set_head_update_rb_head);
+		break;
+	case RB_PAGE_NORMAL:
+		/*
+		 * Interrupted writer set a stale HEAD_UPDATE link after nested
+		 * writers moved the head further away.
+		 */
+		if (old_flag == RB_PAGE_HEAD_UPDATE) {
+			da_handle_event(clear_head_update_rb_head);
+			break;
+		}
+
+		/*
+		 * Last UPDATE link cleared. Enables the outer writer to release
+		 * the readers with HEAD_UPDATE -> HEAD on the next transition.
+		 */
+		if (cpu->nr_update == 1 && cpu->nr_head_update == 1) {
+			da_handle_event(clear_last_update_rb_head);
+			break;
+		}
+
+		da_handle_event(clear_update_rb_head);
+		break;
+	case RB_PAGE_HEAD:
+		da_handle_start_event(set_head_rb_head);
+		break;
+	}
+}
+
+static int enable_rb_head(void)
+{
+	int retval;
+
+	retval = ha_monitor_init();
+	if (retval)
+		return retval;
+
+	rv_attach_trace_probe("rb_head", rb_head_page_set_tp, handle_rb_head_page_set);
+
+	return 0;
+}
+
+static void disable_rb_head(void)
+{
+	rv_this.enabled = 0;
+
+	rv_detach_trace_probe("rb_head", rb_head_page_set_tp, handle_rb_head_page_set);
+
+	ha_monitor_destroy();
+}
+
+static struct rv_monitor rv_this = {
+	.name = "rb_head",
+	.description = "ring-buffer head page update state machine.",
+	.enable = enable_rb_head,
+	.disable = disable_rb_head,
+	.reset = da_monitor_reset_all,
+	.enabled = 0,
+};
+
+static int __init register_rb_head(void)
+{
+	return rv_register_monitor(&rv_this, &rv_tracing);
+}
+
+static void __exit unregister_rb_head(void)
+{
+	rv_unregister_monitor(&rv_this);
+}
+
+module_init(register_rb_head);
+module_exit(unregister_rb_head);
+
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("rb_head: ring-buffer head page update state machine.");
diff --git a/kernel/trace/rv/monitors/rb_head/rb_head.h b/kernel/trace/rv/monitors/rb_head/rb_head.h
new file mode 100644
index 000000000000..9d1bf6628ec1
--- /dev/null
+++ b/kernel/trace/rv/monitors/rb_head/rb_head.h
@@ -0,0 +1,111 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Automatically generated C representation of rb_head automaton
+ * For further information about this format, see kernel documentation:
+ *   Documentation/trace/rv/deterministic_automata.rst
+ */
+
+#define MONITOR_NAME rb_head
+
+enum states_rb_head {
+	head_rb_head,
+	head_update_rb_head,
+	update_rb_head,
+	update_head_update_rb_head,
+	state_max_rb_head,
+};
+
+#define INVALID_STATE state_max_rb_head
+
+enum events_rb_head {
+	clear_head_update_rb_head,
+	clear_last_update_rb_head,
+	clear_update_rb_head,
+	set_head_rb_head,
+	set_head_update_rb_head,
+	set_update_rb_head,
+	set_update_nested_rb_head,
+	event_max_rb_head,
+};
+
+enum envs_rb_head {
+	committing_rb_head,
+	nr_head_update_rb_head,
+	nr_update_rb_head,
+	env_max_rb_head,
+	env_max_stored_rb_head = committing_rb_head,
+};
+
+_Static_assert(env_max_stored_rb_head <= MAX_HA_ENV_LEN, "Not enough slots");
+
+struct automaton_rb_head {
+	char *state_names[state_max_rb_head];
+	char *event_names[event_max_rb_head];
+	char *env_names[env_max_rb_head];
+	unsigned char function[state_max_rb_head][event_max_rb_head];
+	unsigned char initial_state;
+	bool final_states[state_max_rb_head];
+};
+
+static const struct automaton_rb_head automaton_rb_head = {
+	.state_names = {
+		"head",
+		"head_update",
+		"update",
+		"update_head_update",
+	},
+	.event_names = {
+		"clear_head_update",
+		"clear_last_update",
+		"clear_update",
+		"set_head",
+		"set_head_update",
+		"set_update",
+		"set_update_nested",
+	},
+	.env_names = {
+		"committing",
+		"nr_head_update",
+		"nr_update",
+	},
+	.function = {
+		{
+			INVALID_STATE,
+			INVALID_STATE,
+			INVALID_STATE,
+			INVALID_STATE,
+			INVALID_STATE,
+			update_rb_head,
+			INVALID_STATE,
+		},
+		{
+			INVALID_STATE,
+			INVALID_STATE,
+			INVALID_STATE,
+			head_rb_head,
+			INVALID_STATE,
+			INVALID_STATE,
+			update_rb_head,
+		},
+		{
+			INVALID_STATE,
+			INVALID_STATE,
+			INVALID_STATE,
+			INVALID_STATE,
+			update_head_update_rb_head,
+			INVALID_STATE,
+			INVALID_STATE,
+		},
+		{
+			update_head_update_rb_head,
+			head_update_rb_head,
+			update_head_update_rb_head,
+			INVALID_STATE,
+			update_head_update_rb_head,
+			INVALID_STATE,
+			update_rb_head,
+		},
+	},
+	.initial_state = head_rb_head,
+	.final_states = { 1, 0, 0, 0 },
+};
diff --git a/kernel/trace/rv/monitors/rb_head/rb_head_trace.h b/kernel/trace/rv/monitors/rb_head/rb_head_trace.h
new file mode 100644
index 000000000000..50d838e4c574
--- /dev/null
+++ b/kernel/trace/rv/monitors/rb_head/rb_head_trace.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+
+/*
+ * Snippet to be included in rv_trace.h
+ */
+
+#ifdef CONFIG_RV_MON_RB_HEAD
+DEFINE_EVENT(event_da_monitor, event_rb_head,
+	     TP_PROTO(char *state, char *event, char *next_state, bool final_state),
+	     TP_ARGS(state, event, next_state, final_state));
+
+DEFINE_EVENT(error_da_monitor, error_rb_head,
+	     TP_PROTO(char *state, char *event),
+	     TP_ARGS(state, event));
+
+DEFINE_EVENT(error_env_da_monitor, error_env_rb_head,
+	     TP_PROTO(char *state, char *event, char *env),
+	     TP_ARGS(state, event, env));
+#endif /* CONFIG_RV_MON_RB_HEAD */
diff --git a/kernel/trace/rv/monitors/tracing/Kconfig b/kernel/trace/rv/monitors/tracing/Kconfig
new file mode 100644
index 000000000000..124516fa19fe
--- /dev/null
+++ b/kernel/trace/rv/monitors/tracing/Kconfig
@@ -0,0 +1,10 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+config RV_MON_TRACING
+	depends on RV
+	bool "tracing monitor"
+	help
+	  Collection of monitors to check that the tracing subsystem behaves
+	  according to its specifications. Enable this container to enable
+	  tracing runtime verification monitors supported by the current
+	  kernel configuration.
diff --git a/kernel/trace/rv/monitors/tracing/tracing.c b/kernel/trace/rv/monitors/tracing/tracing.c
new file mode 100644
index 000000000000..22f9c4615e56
--- /dev/null
+++ b/kernel/trace/rv/monitors/tracing/tracing.c
@@ -0,0 +1,34 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/init.h>
+#include <linux/rv.h>
+
+#define MODULE_NAME "tracing"
+
+#include "tracing.h"
+
+struct rv_monitor rv_tracing = {
+	.name = "tracing",
+	.description = "container for tracing subsystem monitor specifications.",
+	.enable = NULL,
+	.disable = NULL,
+	.reset = NULL,
+	.enabled = 0,
+};
+
+static int __init register_tracing(void)
+{
+	return rv_register_monitor(&rv_tracing, NULL);
+}
+
+static void __exit unregister_tracing(void)
+{
+	rv_unregister_monitor(&rv_tracing);
+}
+
+module_init(register_tracing);
+module_exit(unregister_tracing);
+
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("tracing: container for tracing subsystem monitor specifications.");
diff --git a/kernel/trace/rv/monitors/tracing/tracing.h b/kernel/trace/rv/monitors/tracing/tracing.h
new file mode 100644
index 000000000000..e42c95a81504
--- /dev/null
+++ b/kernel/trace/rv/monitors/tracing/tracing.h
@@ -0,0 +1,3 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+
+extern struct rv_monitor rv_tracing;
diff --git a/kernel/trace/rv/rv_trace.h b/kernel/trace/rv/rv_trace.h
index 2f8a932432c9..e4a7a17dfaca 100644
--- a/kernel/trace/rv/rv_trace.h
+++ b/kernel/trace/rv/rv_trace.h
@@ -91,6 +91,7 @@ DECLARE_EVENT_CLASS(error_env_da_monitor,
 );
 
 #include <monitors/opid/opid_trace.h>
+#include <monitors/rb_head/rb_head_trace.h>
 // Add new monitors based on CONFIG_HA_MON_EVENTS_IMPLICIT here
 
 #endif
diff --git a/tools/verification/models/tracing/rb_head.dot b/tools/verification/models/tracing/rb_head.dot
new file mode 100644
index 000000000000..8b54b9b450e4
--- /dev/null
+++ b/tools/verification/models/tracing/rb_head.dot
@@ -0,0 +1,15 @@
+digraph state_automaton {
+	"__init_head" [label = ""];
+	"__init_head" -> "head";
+	"head" [label = "head"];
+	"head" -> "update" [ label = "set_update" ];
+	"head_update" [label = "head_update"];
+	"head_update" -> "head" [ label = "set_head;committing == BASE && nr_update == 0 && nr_head_update == 1" ];
+	"head_update" -> "update" [ label = "set_update_nested;committing > BASE" ];
+	"update" [label = "update"];
+	"update" -> "update_head_update" [ label = "set_head_update" ];
+	"update_head_update" [label = "update_head_update"];
+	"update_head_update" -> "head_update" [ label = "clear_last_update;nr_update == 1 && nr_head_update == 1" ];
+	"update_head_update" -> "update" [ label = "set_update_nested;committing > BASE && nr_head_update >= 1" ];
+	"update_head_update" -> "update_head_update" [ label = "clear_head_update;nr_head_update > 1\nclear_update;nr_update > 0\nset_head_update" ];
+}
-- 
2.56.1.987.g2ec0ab4260-goog

