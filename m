Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221249;
	b=X5atVMIKJTfvVw054BDRO1GfKLuGlo0d56wpGBEjog0B4h041sEQuQUapnTf7OhugFgN
	 7IZyFGEaiinVS9XM6bxnzwhtX7yFX4ImaYv9sX3KBbrr0sYqCYKK6UIXneXzVrle95Sc0
	 A9YFnFj2nx0i7YCcOsW8SfIUzGyM130TV65d/cG3sSl1UdsEJAqhGApSmHUY6nyZr6Vjx
	 xrog3Jo71c92XJf0oSEUshQb/J0UHhC0LmuQx/V0rfumFxzJajw6LZQmtlgS8I4gLwdoH
	 l1hJFRRBIJHlxXbKl7edJJT++OeqcZePlRaGVu+c69qjXb/ttPOm/y2b+yEsQhUYYwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221249;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=B2/jpO8Dwqrc5yuv3v+oS1bGVrBFhPgwT2+0PpBZitU=;
	b=G1B7E5VzBrxlctdgClsqPgFyMwsbDsmz7tXa70/q3fj8OOlKYHOV2VqfziRrFheV6j80
	 f7+m3MCDsYx9Po+xraqs4NL+3CABOD5DvtDbbgh1Pi6SD1LlRNtzLHPohkmC5e847JvBn
	 PYiUwfXva+jGIhR3qF8vT2fiL+zQgiUFHRVUqWAr/GR17AXdZLbENu44a+YSS/NNyb5er
	 9aV2UzQ3+K9LO6Qp9+ExGy1PtwlFCjU7yGNY2v4024m976Ywe6JscRncX9jiKsgDPGLsO
	 4JcsWJeD5qXFQDCgHTUq7HiaFYJYVmFT3N14bz8Ch0evF2Hdk9WmC91npo0o8c6/v5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=5Mwnd3yz;
	arc=none smtp.remote-ip=216.40.44.14
Received: from relay.hostedemail.com (smtprelay0014.hostedemail.com [216.40.44.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91B9606A323;
	Wed,  2 Dec 2026 14:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C91B9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=5Mwnd3yz
Received: from omf11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 94B661402E8;
	Wed,  2 Dec 2026 14:20:41 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf11.hostedemail.com (Postfix) with ESMTPA id 39C712002A;
	Wed,  2 Dec 2026 14:20:39 +0000 (UTC)
Date: Wed, 2 Dec 2026 09:20:38 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra
 <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
 <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin"
 <hpa@zytor.com>, Masami Hiramatsu <mhiramat@kernel.org>,
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] x86/unwind: Recover the fgraph return address behind
 a rethook
Message-ID: <20261202092038.11dda9bc@gandalf.local.home>
In-Reply-To: <20261202091811.47c419ff@gandalf.local.home>
References: <20261202001852.71375-1-evanfengff@gmail.com>
	<20261202091811.47c419ff@gandalf.local.home>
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
X-Stat-Signature: pzuun47godbew8g8myyicfdroo6qehme
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: 39C712002A
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18ZPMw2bQ2px30ps76dvssKXhdD8m7PVuU=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=B2/jpO8Dwqrc5yuv3v+oS1bGVrBFhPgwT2+0PpBZitU=; b=5Mwnd3yzPIfXArrUf/po/ntJJcb/CgF9O1QllRsIFJmNBfscKKeu34vsBzCO8HXLg2U2V/W6KCz0TzuGWYUR8kMnNpCYtI9IGBW0Y420eB7NQDqvo9r2a4w0MbYqVDToW1TlEaBrsxmVwdRTcKZ5EVP1CvceefjpY67VVvzWBvM=
X-HE-Tag: 1796221239-118724
X-HE-Meta: U2FsdGVkX18IAHM6Uz/n+rcTz4taDscAASigHNef1ThPb+ima7DcZWZBvg53gqEtAXz0lXgDgN9ughx+XFJkuURMXpuW7jgeRY1+hyl8NxPrrlf/uLMXx/BLyaYsnqjfuDc9xEa/30bwmA1sIC0db6mBUlIOU+X/Yfr8B1O945H+RbovyMobjIZdsojUyUzzJz4SUYaldetp9vhBosILQGZG3tDn8CL/j7YEnNGdDLRWdouX34JAyZiJS4KdMW4meVQYY65Qj1AFc1GAuBSMyFn/1tt2wCcvnvkD3snrIZ/UqOyi+moTSeR1XIWSV1zVHvGS+RDW9c4wHZaQxu0Bn9o0DQHwEQQojUs1pkxFHdtGiGPEmS2GiPoAvus0dRrw

On Wed, 2 Dec 2026 09:18:11 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> Reviewed-by: Steven Rostedt <rostedt@goodmis.org>
> 
> This should go via the x86 tree.

Also if the x86 maintainers would like to see the impact of this patch:

 ~# echo 'r:myexit do_exit ' > /sys/kernel/tracing/dynamic_events
 ~# trace-cmd start -e myexit -e sched_switch -R stacktrace
 ~# trace-cmd start -B foo -p function_graph -l do_exit

Which produces:

 ~# trace-cmd show
[..]
             sed-35746   [003] d..2. 257700.284656: sched_switch: prev_comm=sed prev_pid=35746 prev_prio=120 prev_state=R+ ==> next_comm=rcu_preempt next_pid=16 next_prio=120
             sed-35746   [003] d..2. 257700.284668: <stack trace>
 => trace_event_raw_event_sched_switch
 => __traceiter_sched_switch
 => __schedule
 => preempt_schedule
 => preempt_schedule_thunk
 => _raw_spin_unlock_irqrestore
 => sched_move_task
 => do_exit
 => return_to_handler

The above stops at "return_to_handler". With this patch applied:


             sed-1101    [002] d..2.   217.519332: sched_switch: prev_comm=sed prev_pid=1101 prev_prio=120 prev_state=R+ ==> next_comm=ksoftirqd/2 next_pid=29 next_prio=120
             sed-1101    [002] d..2.   217.519354: <stack trace>
 => trace_event_raw_event_sched_switch
 => __traceiter_sched_switch
 => __schedule
 => preempt_schedule
 => preempt_schedule_thunk
 => _raw_spin_unlock_irqrestore
 => sched_move_task
 => do_exit
 => do_group_exit
 => __x64_sys_exit_group
 => x64_sys_call
 => do_syscall_64
 => entry_SYSCALL_64_after_hwframe


-- Steve
