Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772794;
	b=NNwjV5qo9y1YsuoA+23fpLaeyztgxglGhMhKq73x2GOoqlbM9PIDQrbieWlZo1Tkq65E
	 7DLokqQSCvV4Hlej3zP9boDCiOtgOvJtAii2VLijqaj9+ehkcRx/5++HoAI2AZwy8soMj
	 h2v5DeL9normjoVfIsMsseDju/HQqaW/Z0KYIt/V+9ehGJfDHaQUQsYHLIH6fSC6JOmqX
	 islEmLnMM4K8KxpbeyJ2dTKRst0hWHsjYRbSUEOG5aOATbTfVDgw5azCBcZZR67OEYJwc
	 b3E8bnkjusgzOHwb6TUONnq+G+XS8YKY42X0e6Aes+Bv0llJ8sMP21WZ2HgZB/rCQwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772794;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=QoNWGzNfKkFSAU8dYz2Kjo3ETILWaylq46ht9is35SM=;
	b=AJxMA6XuZ9GIRvLguUkzFMC7ApQAm55PFVEsCLOV6NZsBz/TM8Wrv18ZEcWLJnVy3Dtd
	 nL4Q4mjPRlkD6XDl87sThF9KtaqImyRxSgVQ1fUN8iUFAhlo0/4PVe+EVBmpToJ1uzHOo
	 vb+TD0M8mxyqhy0v7lFfxq/RM5TABuZIRL5WTWIbXYjhxkSYXuthnDxIbSugE2e0Df4MP
	 Md/TptkUFxFDa3dlPLRUzJj1kmJTNY3KegIYNPSdfmTet6iCUWkP0eLGyC/jZRRielpED
	 4Azxt/mH6IUfq1JC+w2TC+6fCdAw8pV+v4xIV/SC1izMRIjqaby3lks+owhnaK18SlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Jcpm6t0B;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19002606A31D;
	Tue,  8 Dec 2026 23:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19002606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Jcpm6t0B
Received: from omf03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E588C1C325C;
	Tue,  8 Dec 2026 23:33:05 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf03.hostedemail.com (Postfix) with ESMTPA id E77AC6000A;
	Tue,  8 Dec 2026 23:33:03 +0000 (UTC)
Date: Tue, 8 Dec 2026 18:33:02 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: mhiramat@kernel.org, linux-trace-kernel@vger.kernel.org,
 mathieu.desnoyers@efficios.com, kernel-team@android.com,
 linux-kernel@vger.kernel.org, leitao@debian.org
Subject: Re: [PATCH v2 2/2] rv: Add rb_head tracing monitor
Message-ID: <20261208183302.419ccc0b@gandalf.local.home>
In-Reply-To: <20261208154602.828769-3-vdonnefort@google.com>
References: <20261208154602.828769-1-vdonnefort@google.com>
	<20261208154602.828769-3-vdonnefort@google.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: w7x18i37gaop8zfwbranmnar3e4x6phk
X-Rspamd-Server: rspamout08
X-Rspamd-Queue-Id: E77AC6000A
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/BZ5ChCYccE0ylaW0irtxdBAttF76o1p4=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=QoNWGzNfKkFSAU8dYz2Kjo3ETILWaylq46ht9is35SM=; b=Jcpm6t0BC668WgqMTSt4wjsPGbpGMs97BBygmpUVbmlJKvW6kgOQ8vphpH8jL19wLJwPRMYNI3o7633Xm7IM6WXR/h2I+R5sHUYGTWZ084nFRikkHZ0Fcnx0SfrchEpEuXQUmwAG+V7QSJ6QW3MKhL7mNVchWPh+ufaY4fZN9Kg=
X-HE-Tag: 1796772783-552732
X-HE-Meta: U2FsdGVkX18OLQnD7wJCZ5J+BbABqjYnpZicDa8nUr0JxD+xn6qrHiTcCo7VZsRtUf5brctDSwHDkBiu3yDM8jzqDBApRKkOoeF01JNar1jJCPFbb2Wz86Y384H9AHanv/kR8dsPBeac7tRYAb7fjn9ELiUgypY04v8hYL0qyOfEIAHanef2NpBCXS5AjkXV24JvsEPBYRNPUiUtRjNkAJsCGdepQ6qf+c8Q+g3xwgu+h9xf3u/W2H0l5Zw0N1y4W3D25J50kUGjw6SHpyZBwiAscCBuTne/cYiCJvoESpEY4bU6R5a9iVSIs6Dhy82CoZdyIZUqknKHkTmOju/ValH0yApE6oGto+ltIYxM3OmBCnDN9AQDBzaJ80nmPm4jjT3qFdbAWT20kYJIQP4f+fztm+GV0NDLicwVWpdU4gvQeHjEjMZXmA==

On Tue,  8 Dec 2026 15:46:02 +0000
Vincent Donnefort <vdonnefort@google.com> wrote:

> Add a per-CPU hybrid automaton monitor under a new tracing container to
> verify ring-buffer head page flag transitions in rb_handle_head_page().
> 
> Each transition of the model corresponds to a modification of a single
> link of the ring buffer. Additionally, it tracks the nesting depth, the
> number of update and head_update links. The stable state (head) must
> have no update link, no head_update link and no nested writer.
> 
> To model accurately the transitions, the tracepoint must be called
> alongside the link modification. If an NMI or nested tracing comes in
> between, the tracking is reset.

Nice!

> 
> Suggested-by: Steven Rostedt <rostedt@goodmis.org>
> Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
> ---
>  include/trace/events/ring_buffer.h            |  21 ++
>  kernel/trace/ring_buffer.c                    |  33 ++-
>  kernel/trace/rv/Kconfig                       |   4 +
>  kernel/trace/rv/Makefile                      |   2 +
>  kernel/trace/rv/monitors/rb_head/Kconfig      |  16 ++
>  kernel/trace/rv/monitors/rb_head/rb_head.c    | 214 ++++++++++++++++++
>  kernel/trace/rv/monitors/rb_head/rb_head.h    | 111 +++++++++
>  .../trace/rv/monitors/rb_head/rb_head_trace.h |  19 ++
>  kernel/trace/rv/monitors/tracing/Kconfig      |  10 +
>  kernel/trace/rv/monitors/tracing/tracing.c    |  34 +++
>  kernel/trace/rv/monitors/tracing/tracing.h    |   3 +
>  kernel/trace/rv/rv_trace.h                    |   1 +
>  tools/verification/models/tracing/rb_head.dot |  15 ++
>  13 files changed, 481 insertions(+), 2 deletions(-)
>  create mode 100644 include/trace/events/ring_buffer.h
>  create mode 100644 kernel/trace/rv/monitors/rb_head/Kconfig
>  create mode 100644 kernel/trace/rv/monitors/rb_head/rb_head.c
>  create mode 100644 kernel/trace/rv/monitors/rb_head/rb_head.h
>  create mode 100644 kernel/trace/rv/monitors/rb_head/rb_head_trace.h
>  create mode 100644 kernel/trace/rv/monitors/tracing/Kconfig
>  create mode 100644 kernel/trace/rv/monitors/tracing/tracing.c
>  create mode 100644 kernel/trace/rv/monitors/tracing/tracing.h
>  create mode 100644 tools/verification/models/tracing/rb_head.dot
> 
> diff --git a/include/trace/events/ring_buffer.h b/include/trace/events/ring_buffer.h
> new file mode 100644
> index 000000000000..30f38ecf97ed
> --- /dev/null
> +++ b/include/trace/events/ring_buffer.h
> @@ -0,0 +1,21 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#undef TRACE_SYSTEM
> +#define TRACE_SYSTEM ring_buffer
> +
> +#if !defined(_TRACE_RING_BUFFER_H) || defined(TRACE_HEADER_MULTI_READ)
> +#define _TRACE_RING_BUFFER_H
> +
> +#include <linux/tracepoint.h>
> +
> +struct ring_buffer_per_cpu;
> +
> +DECLARE_TRACE(rb_head_page_set,
> +	      TP_PROTO(struct ring_buffer_per_cpu *cpu_buffer,
> +		       int old_flag, int new_flag,
> +		       unsigned long committing, bool interrupted),
> +	      TP_ARGS(cpu_buffer, old_flag, new_flag, committing, interrupted));
> +
> +#endif /* _TRACE_RING_BUFFER_H */
> +
> +/* This part must be outside protection */
> +#include <trace/define_trace.h>
> diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
> index f9283aca2468..44fcb5e0618a 100644
> --- a/kernel/trace/ring_buffer.c
> +++ b/kernel/trace/ring_buffer.c
> @@ -39,6 +39,10 @@
>  
>  #include "trace.h"
>  

Should probably add:

#ifdef CONFIG_RV_MON_RB_HEAD

> +#define CREATE_TRACE_POINTS
> +#include <trace/events/ring_buffer.h>
> +#undef CREATE_TRACE_POINTS

#else
static inline bool __trace_rb_head_page_set_enabled(void) { return false; }
static inline void trace_call__rb_head_page_set(struct ring_buffer_per_cpu *cpu_buffer,
						int old_flag, int new_flag,
						unsigned long committing, bool interrupted) {}
#endif /* CONFIG_RV_MON_RB_HEAD */


> +
>  /*
>   * The "absolute" timestamp in the buffer is only 59 bits.
>   * If a clock has the 5 MSBs set, it needs to be saved and
> @@ -1415,6 +1419,8 @@ rb_head_page_deactivate(struct ring_buffer_per_cpu *cpu_buffer)
>  		rb_list_head_clear(hd);
>  }
>  
> +static DEFINE_PER_CPU(local_t, rb_head_set_active);
> +
>  static int rb_head_page_set(struct ring_buffer_per_cpu *cpu_buffer,
>  			    struct buffer_page *head,
>  			    struct buffer_page *prev,
> @@ -1428,8 +1434,31 @@ static int rb_head_page_set(struct ring_buffer_per_cpu *cpu_buffer,
>  
>  	val &= ~RB_FLAG_MASK;
>  
> -	ret = cmpxchg((unsigned long *)&list->next,
> -		      val | old_flag, val | new_flag);
> +	if (unlikely(__trace_rb_head_page_set_tp_enabled())) {

No need for the "unlikely" that's already part of the static_branch_unlikely().

Probably should also make this:

	if (IS_ENABLED(CONFIG_RV_MON_RB_HEAD) && __trace_rb_head_page_set_tp_enabled())

> +		bool interrupted;
> +		local_t *active;
> +
> +		/*
> +		 * The tracepoint must always be paired with the cmpxchg.
> +		 * Disable interrupts and mitigate NMIs and recursive tracing
> +		 * with a counter.
> +		 */
> +		guard(irqsave)();
> +		active = this_cpu_ptr(&rb_head_set_active);
> +		interrupted = local_inc_return(active) > 1;
> +
> +		ret = cmpxchg((unsigned long *)&list->next,
> +			      val | old_flag, val | new_flag);
> +		if (ret == (val | old_flag))
> +			trace_rb_head_page_set_tp(cpu_buffer, old_flag, new_flag,

Use trace_call__rb_head_page_set_tp() here. No need to add another static
branch when inside a __trace_..._enabled() block.

> +						  local_read(&cpu_buffer->committing),
> +						  interrupted);
> +		barrier();
> +		local_dec(active);
> +	} else {
> +		ret = cmpxchg((unsigned long *)&list->next,
> +			      val | old_flag, val | new_flag);
> +	}
>  
>  	/* check if the reader took the page */
>  	if ((ret & ~RB_FLAG_MASK) != val)
> diff --git a/kernel/trace/rv/Kconfig b/kernel/trace/rv/Kconfig
> index 9bfd429ffdea..123d03b41ee3 100644
> --- a/kernel/trace/rv/Kconfig
> +++ b/kernel/trace/rv/Kconfig
> @@ -84,6 +84,10 @@ source "kernel/trace/rv/monitors/deadline/Kconfig"
>  source "kernel/trace/rv/monitors/nomiss/Kconfig"
>  # Add new deadline monitors here
>  
> +source "kernel/trace/rv/monitors/tracing/Kconfig"
> +source "kernel/trace/rv/monitors/rb_head/Kconfig"
> +# Add new tracing monitors here
> +
>  # Add new monitors here
>  
>  config RV_REACTORS
> diff --git a/kernel/trace/rv/Makefile b/kernel/trace/rv/Makefile
> index c895d81dfdad..cdc1c3eb6367 100644
> --- a/kernel/trace/rv/Makefile
> +++ b/kernel/trace/rv/Makefile
> @@ -21,6 +21,8 @@ obj-$(CONFIG_RV_MON_STALL) += monitors/stall/stall.o
>  obj-$(CONFIG_RV_MON_DEADLINE) += monitors/deadline/deadline.o
>  obj-$(CONFIG_RV_MON_NOMISS) += monitors/nomiss/nomiss.o
>  obj-$(CONFIG_RV_MON_WAKEUP) += monitors/wakeup/wakeup.o
> +obj-$(CONFIG_RV_MON_TRACING) += monitors/tracing/tracing.o
> +obj-$(CONFIG_RV_MON_RB_HEAD) += monitors/rb_head/rb_head.o
>  # Add new monitors here
>  obj-$(CONFIG_RV_REACTORS) += rv_reactors.o
>  obj-$(CONFIG_RV_REACT_PRINTK) += reactor_printk.o
> diff --git a/kernel/trace/rv/monitors/rb_head/Kconfig b/kernel/trace/rv/monitors/rb_head/Kconfig
> new file mode 100644
> index 000000000000..0b11dde9df2f
> --- /dev/null
> +++ b/kernel/trace/rv/monitors/rb_head/Kconfig
> @@ -0,0 +1,16 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +#
> +config RV_MON_RB_HEAD
> +	depends on RV
> +	depends on RV_MON_TRACING
> +	depends on RING_BUFFER
> +	default y
> +	select HA_MON_EVENTS_IMPLICIT
> +	bool "rb_head monitor"
> +	help
> +	  Monitor to verify ring buffer head page transitions during
> +	  rb_handle_head_page() updates.
> +	  This monitor is part of the tracing monitors collection.
> +
> +	  For further information, see:
> +	    Documentation/trace/rv/runtime-verification.rst
> diff --git a/kernel/trace/rv/monitors/rb_head/rb_head.c b/kernel/trace/rv/monitors/rb_head/rb_head.c
> new file mode 100644
> index 000000000000..681b1bd962ad
> --- /dev/null
> +++ b/kernel/trace/rv/monitors/rb_head/rb_head.c
> @@ -0,0 +1,214 @@
> +// SPDX-License-Identifier: GPL-2.0
> +#include <linux/ftrace.h>
> +#include <linux/tracepoint.h>
> +#include <linux/kernel.h>
> +#include <linux/module.h>
> +#include <linux/init.h>
> +#include <linux/percpu.h>
> +#include <linux/rv.h>
> +#include <rv/instrumentation.h>
> +
> +#define MODULE_NAME "rb_head"
> +
> +#include <trace/events/ring_buffer.h>
> +#include <rv_trace.h>
> +#include <monitors/tracing/tracing.h>
> +
> +#define RV_MON_TYPE RV_MON_PER_CPU
> +/* rb_head_page_set() already disables IRQs and preemption, and can run in NMI */
> +#define da_implicit_guard()
> +#include "rb_head.h"
> +#include <rv/ha_monitor.h>
> +
> +/* Must match kernel/trace/ring_buffer.c */
> +#define RB_PAGE_NORMAL		0UL
> +#define RB_PAGE_HEAD		1UL
> +#define RB_PAGE_UPDATE		2UL
> +#define RB_PAGE_HEAD_UPDATE	(RB_PAGE_HEAD | RB_PAGE_UPDATE)
> +
> +/*
> + * Per-CPU state for the monitored head-page update cycle:
> + * @cpu_buffer:		currently monitored ring_buffer_per_cpu
> + * @base_committing:	committing depth of the outer writer
> + * @committing:		committing depth of the current transition
> + * @nr_update:		number of live RB_PAGE_UPDATE links
> + * @nr_head_update:	number of live RB_PAGE_HEAD_UPDATE links
> + */
> +struct rb_head_cpu {
> +	struct ring_buffer_per_cpu *cpu_buffer;
> +	unsigned long base_committing;
> +	unsigned long committing;
> +	unsigned int nr_update;
> +	unsigned int nr_head_update;
> +};
> +
> +static DEFINE_PER_CPU(struct rb_head_cpu, rb_head_cpu);

Hmm, so this needs to be global. Too bad. I guess we can only run a single
ring-buffer instance at a time, or the monitor will always get reset.

> +
> +static u64 ha_get_env(struct ha_monitor *ha_mon, enum envs_rb_head env, u64 time_ns)
> +{
> +	struct rb_head_cpu *cpu = this_cpu_ptr(&rb_head_cpu);
> +
> +	switch (env) {
> +	case committing_rb_head:
> +		return cpu->committing;
> +	case nr_head_update_rb_head:
> +		return cpu->nr_head_update;
> +	case nr_update_rb_head:
> +		return cpu->nr_update;
> +	default:
> +		return ENV_INVALID_VALUE;
> +	}
> +}
> +
> +static bool ha_verify_constraint(struct ha_monitor *ha_mon,
> +				 enum states curr_state, enum events event,
> +				 enum states next_state, u64 time_ns)
> +{
> +	struct rb_head_cpu *cpu = this_cpu_ptr(&rb_head_cpu);
> +
> +	if (event == set_update_rb_head) {
> +		cpu->base_committing = cpu->committing;
> +		cpu->nr_update = 1;
> +		cpu->nr_head_update = 0;
> +		return true;
> +	}
> +
> +	if (cpu->committing < cpu->base_committing)
> +		return false;
> +
> +	switch (event) {
> +	case set_update_nested_rb_head:
> +		if (cpu->committing <= cpu->base_committing)
> +			return false;
> +		if (!cpu->nr_head_update)
> +			return false;
> +		cpu->nr_update++;
> +		cpu->nr_head_update--;
> +		return true;
> +	case set_head_update_rb_head:
> +		cpu->nr_head_update++;
> +		return true;
> +	case clear_head_update_rb_head:
> +		if (cpu->nr_head_update <= 1)
> +			return false;
> +		cpu->nr_head_update--;
> +		return true;
> +	case clear_update_rb_head:
> +		if (!cpu->nr_update)
> +			return false;
> +		cpu->nr_update--;
> +		return true;
> +	case clear_last_update_rb_head:
> +		if (cpu->nr_update != 1 || cpu->nr_head_update != 1)
> +			return false;
> +		cpu->nr_update--;
> +		return true;
> +	case set_head_rb_head:
> +		if (cpu->committing != cpu->base_committing)
> +			return false;
> +		if (cpu->nr_update || cpu->nr_head_update != 1)
> +			return false;
> +		cpu->nr_head_update--;
> +		return true;
> +	default:
> +		return false;
> +	}
> +}
> +
> +static void handle_rb_head_page_set(void *data,
> +				    struct ring_buffer_per_cpu *cpu_buffer,
> +				    int old_flag, int new_flag,
> +				    unsigned long committing, bool interrupted)
> +{
> +	struct rb_head_cpu *cpu = this_cpu_ptr(&rb_head_cpu);
> +
> +	if (!da_monitor_enabled())
> +		return;
> +
> +	/*
> +	 * An NMI or recursive tracing re-entered rb_head_page_set().
> +	 * Ignore it, and reset if it hit the monitored cpu_buffer.
> +	 */
> +	if (unlikely(interrupted)) {
> +		if (cpu->cpu_buffer == cpu_buffer)
> +			da_monitor_reset(da_get_monitor());
> +		return;
> +	}
> +
> +	if (cpu->cpu_buffer != cpu_buffer) {
> +		da_monitor_reset(da_get_monitor());
> +		cpu->cpu_buffer = cpu_buffer;
> +	}
> +
> +	cpu->committing = committing;
> +
> +	switch (new_flag) {
> +	case RB_PAGE_UPDATE:
> +		if (old_flag == RB_PAGE_HEAD)
> +			da_handle_event(set_update_rb_head);
> +		else
> +			da_handle_event(set_update_nested_rb_head);

I guess we don't need to worry about bad "old_flag" as the ring buffer code
itself would call an RB_WARN_ONCE() on it.

> +		break;
> +	case RB_PAGE_HEAD_UPDATE:
> +		da_handle_event(set_head_update_rb_head);
> +		break;
> +	case RB_PAGE_NORMAL:
> +		if (old_flag == RB_PAGE_HEAD_UPDATE)
> +			da_handle_event(clear_head_update_rb_head);

May need comments here to explain this. Also the cover letter description
should be added to documentation somewhere.

It's hard to remember what nr_update and nr_head_update mean.

> +		else if (cpu->nr_update == 1 && cpu->nr_head_update == 1)
> +			da_handle_event(clear_last_update_rb_head);
> +		else

Should this be:

		else if (cpu->nr_update > 0)
?

As that's what the diagram shows.

> +			da_handle_event(clear_update_rb_head);
> +		break;
> +	case RB_PAGE_HEAD:
> +		da_handle_start_event(set_head_rb_head);
> +		break;
> +	}
> +}

I need to learn more about RV ;-) More of ftrace should be verified by it.

Thanks for doing this.

-- Steve


> +
> +static int enable_rb_head(void)
> +{
> +	int retval;
> +
> +	retval = ha_monitor_init();
> +	if (retval)
> +		return retval;
> +
> +	rv_attach_trace_probe("rb_head", rb_head_page_set_tp, handle_rb_head_page_set);
> +
> +	return 0;
> +}
> +
> +static void disable_rb_head(void)
> +{
> +	rv_this.enabled = 0;
> +
> +	rv_detach_trace_probe("rb_head", rb_head_page_set_tp, handle_rb_head_page_set);
> +
> +	ha_monitor_destroy();
> +}
> +
> +static struct rv_monitor rv_this = {
> +	.name = "rb_head",
> +	.description = "ring-buffer head page update state machine.",
> +	.enable = enable_rb_head,
> +	.disable = disable_rb_head,
> +	.reset = da_monitor_reset_all,
> +	.enabled = 0,
> +};
> +
> +static int __init register_rb_head(void)
> +{
> +	return rv_register_monitor(&rv_this, &rv_tracing);
> +}
> +
> +static void __exit unregister_rb_head(void)
> +{
> +	rv_unregister_monitor(&rv_this);
> +}
> +
> +module_init(register_rb_head);
> +module_exit(unregister_rb_head);
> +
> +MODULE_LICENSE("GPL");
> +MODULE_DESCRIPTION("rb_head: ring-buffer head page update state machine.");
> diff --git a/kernel/trace/rv/monitors/rb_head/rb_head.h b/kernel/trace/rv/monitors/rb_head/rb_head.h
> new file mode 100644
> index 000000000000..9d1bf6628ec1
> --- /dev/null
> +++ b/kernel/trace/rv/monitors/rb_head/rb_head.h
> @@ -0,0 +1,111 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +/*
> + * Automatically generated C representation of rb_head automaton
> + * For further information about this format, see kernel documentation:
> + *   Documentation/trace/rv/deterministic_automata.rst
> + */
> +
> +#define MONITOR_NAME rb_head
> +
> +enum states_rb_head {
> +	head_rb_head,
> +	head_update_rb_head,
> +	update_rb_head,
> +	update_head_update_rb_head,
> +	state_max_rb_head,
> +};
> +
> +#define INVALID_STATE state_max_rb_head
> +
> +enum events_rb_head {
> +	clear_head_update_rb_head,
> +	clear_last_update_rb_head,
> +	clear_update_rb_head,
> +	set_head_rb_head,
> +	set_head_update_rb_head,
> +	set_update_rb_head,
> +	set_update_nested_rb_head,
> +	event_max_rb_head,
> +};
> +
> +enum envs_rb_head {
> +	committing_rb_head,
> +	nr_head_update_rb_head,
> +	nr_update_rb_head,
> +	env_max_rb_head,
> +	env_max_stored_rb_head = committing_rb_head,
> +};
> +
> +_Static_assert(env_max_stored_rb_head <= MAX_HA_ENV_LEN, "Not enough slots");
> +
> +struct automaton_rb_head {
> +	char *state_names[state_max_rb_head];
> +	char *event_names[event_max_rb_head];
> +	char *env_names[env_max_rb_head];
> +	unsigned char function[state_max_rb_head][event_max_rb_head];
> +	unsigned char initial_state;
> +	bool final_states[state_max_rb_head];
> +};
> +
> +static const struct automaton_rb_head automaton_rb_head = {
> +	.state_names = {
> +		"head",
> +		"head_update",
> +		"update",
> +		"update_head_update",
> +	},
> +	.event_names = {
> +		"clear_head_update",
> +		"clear_last_update",
> +		"clear_update",
> +		"set_head",
> +		"set_head_update",
> +		"set_update",
> +		"set_update_nested",
> +	},
> +	.env_names = {
> +		"committing",
> +		"nr_head_update",
> +		"nr_update",
> +	},
> +	.function = {
> +		{
> +			INVALID_STATE,
> +			INVALID_STATE,
> +			INVALID_STATE,
> +			INVALID_STATE,
> +			INVALID_STATE,
> +			update_rb_head,
> +			INVALID_STATE,
> +		},
> +		{
> +			INVALID_STATE,
> +			INVALID_STATE,
> +			INVALID_STATE,
> +			head_rb_head,
> +			INVALID_STATE,
> +			INVALID_STATE,
> +			update_rb_head,
> +		},
> +		{
> +			INVALID_STATE,
> +			INVALID_STATE,
> +			INVALID_STATE,
> +			INVALID_STATE,
> +			update_head_update_rb_head,
> +			INVALID_STATE,
> +			INVALID_STATE,
> +		},
> +		{
> +			update_head_update_rb_head,
> +			head_update_rb_head,
> +			update_head_update_rb_head,
> +			INVALID_STATE,
> +			update_head_update_rb_head,
> +			INVALID_STATE,
> +			update_rb_head,
> +		},
> +	},
> +	.initial_state = head_rb_head,
> +	.final_states = { 1, 0, 0, 0 },
> +};
> diff --git a/kernel/trace/rv/monitors/rb_head/rb_head_trace.h b/kernel/trace/rv/monitors/rb_head/rb_head_trace.h
> new file mode 100644
> index 000000000000..50d838e4c574
> --- /dev/null
> +++ b/kernel/trace/rv/monitors/rb_head/rb_head_trace.h
> @@ -0,0 +1,19 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +
> +/*
> + * Snippet to be included in rv_trace.h
> + */
> +
> +#ifdef CONFIG_RV_MON_RB_HEAD
> +DEFINE_EVENT(event_da_monitor, event_rb_head,
> +	     TP_PROTO(char *state, char *event, char *next_state, bool final_state),
> +	     TP_ARGS(state, event, next_state, final_state));
> +
> +DEFINE_EVENT(error_da_monitor, error_rb_head,
> +	     TP_PROTO(char *state, char *event),
> +	     TP_ARGS(state, event));
> +
> +DEFINE_EVENT(error_env_da_monitor, error_env_rb_head,
> +	     TP_PROTO(char *state, char *event, char *env),
> +	     TP_ARGS(state, event, env));
> +#endif /* CONFIG_RV_MON_RB_HEAD */
> diff --git a/kernel/trace/rv/monitors/tracing/Kconfig b/kernel/trace/rv/monitors/tracing/Kconfig
> new file mode 100644
> index 000000000000..124516fa19fe
> --- /dev/null
> +++ b/kernel/trace/rv/monitors/tracing/Kconfig
> @@ -0,0 +1,10 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +#
> +config RV_MON_TRACING
> +	depends on RV
> +	bool "tracing monitor"
> +	help
> +	  Collection of monitors to check that the tracing subsystem behaves
> +	  according to its specifications. Enable this container to enable
> +	  tracing runtime verification monitors supported by the current
> +	  kernel configuration.
> diff --git a/kernel/trace/rv/monitors/tracing/tracing.c b/kernel/trace/rv/monitors/tracing/tracing.c
> new file mode 100644
> index 000000000000..22f9c4615e56
> --- /dev/null
> +++ b/kernel/trace/rv/monitors/tracing/tracing.c
> @@ -0,0 +1,34 @@
> +// SPDX-License-Identifier: GPL-2.0
> +#include <linux/kernel.h>
> +#include <linux/module.h>
> +#include <linux/init.h>
> +#include <linux/rv.h>
> +
> +#define MODULE_NAME "tracing"
> +
> +#include "tracing.h"
> +
> +struct rv_monitor rv_tracing = {
> +	.name = "tracing",
> +	.description = "container for tracing subsystem monitor specifications.",
> +	.enable = NULL,
> +	.disable = NULL,
> +	.reset = NULL,
> +	.enabled = 0,
> +};
> +
> +static int __init register_tracing(void)
> +{
> +	return rv_register_monitor(&rv_tracing, NULL);
> +}
> +
> +static void __exit unregister_tracing(void)
> +{
> +	rv_unregister_monitor(&rv_tracing);
> +}
> +
> +module_init(register_tracing);
> +module_exit(unregister_tracing);
> +
> +MODULE_LICENSE("GPL");
> +MODULE_DESCRIPTION("tracing: container for tracing subsystem monitor specifications.");
> diff --git a/kernel/trace/rv/monitors/tracing/tracing.h b/kernel/trace/rv/monitors/tracing/tracing.h
> new file mode 100644
> index 000000000000..e42c95a81504
> --- /dev/null
> +++ b/kernel/trace/rv/monitors/tracing/tracing.h
> @@ -0,0 +1,3 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +
> +extern struct rv_monitor rv_tracing;
> diff --git a/kernel/trace/rv/rv_trace.h b/kernel/trace/rv/rv_trace.h
> index 2f8a932432c9..e4a7a17dfaca 100644
> --- a/kernel/trace/rv/rv_trace.h
> +++ b/kernel/trace/rv/rv_trace.h
> @@ -91,6 +91,7 @@ DECLARE_EVENT_CLASS(error_env_da_monitor,
>  );
>  
>  #include <monitors/opid/opid_trace.h>
> +#include <monitors/rb_head/rb_head_trace.h>
>  // Add new monitors based on CONFIG_HA_MON_EVENTS_IMPLICIT here
>  
>  #endif
> diff --git a/tools/verification/models/tracing/rb_head.dot b/tools/verification/models/tracing/rb_head.dot
> new file mode 100644
> index 000000000000..8b54b9b450e4
> --- /dev/null
> +++ b/tools/verification/models/tracing/rb_head.dot
> @@ -0,0 +1,15 @@
> +digraph state_automaton {
> +	"__init_head" [label = ""];
> +	"__init_head" -> "head";
> +	"head" [label = "head"];
> +	"head" -> "update" [ label = "set_update" ];
> +	"head_update" [label = "head_update"];
> +	"head_update" -> "head" [ label = "set_head;committing == BASE && nr_update == 0 && nr_head_update == 1" ];
> +	"head_update" -> "update" [ label = "set_update_nested;committing > BASE" ];
> +	"update" [label = "update"];
> +	"update" -> "update_head_update" [ label = "set_head_update" ];
> +	"update_head_update" [label = "update_head_update"];
> +	"update_head_update" -> "head_update" [ label = "clear_last_update;nr_update == 1 && nr_head_update == 1" ];
> +	"update_head_update" -> "update" [ label = "set_update_nested;committing > BASE && nr_head_update >= 1" ];
> +	"update_head_update" -> "update_head_update" [ label = "clear_head_update;nr_head_update > 1\nclear_update;nr_update > 0\nset_head_update" ];
> +}

