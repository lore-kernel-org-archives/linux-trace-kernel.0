Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324421;
	b=FMfxb8h14mkTHnp6c+975+Ojh+1xNyT+rPAOfQpxb86YielvVrGVC0+vBEUcs7/es4kS
	 rvwO7ZUMPxcrTGghqfvaiX/awd3Nd8s7nPdDZSXeiMQViGYRypkE/T8vJuD8PjUS6Dccp
	 wi7wmFKsrCmfQdosHLSOJCx809Y85Ps9fisE7ccAnwgOqvkkW7hn/UtRbA7KEUPGv41pk
	 SZW1IaTMIbgexTMFV8M333YDiH2TADsG3QO6a7+4ypR6Fuy+zAwHS1OF5fqcI89BjvXFp
	 9vl3jbsyD+QAU0pd7EhiNy9JabMS+nGsZ3wJR8LykAzk1gqGJBECD/izRvngJXDhrSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Epn5jTgtJcx/xWWxnafA9W5JTB0dXN0gRo1nQN/h26Y=;
	b=eXnpK8IL8D7OhDQQZeiIwqL8yq5wSBlEvw7s1gS+Dtc8zXX+R8uus/gMZ/1ocU/BJ70t
	 eB3p0P1UCuG2ppz3ueASj4pyNecOdyQ7LjPWkFCuK+NiWP/d1E9noCRCnqCDn3PvUwiIp
	 YnY/h1fRHcmgNS2e9O0jSkCrmRjkWyE76uP7hHbpooe9+7NY8nJ6J1/QsOMdAHi+0mZdK
	 WOx/kPqaG4y4Gpai8ZLtN4UmgQWHHZG3vUUy0D74KHRKBhK75ZjkVdMD4NoI7JOuCKrBT
	 pT6ZqUq58qTscMPXlfQOZfQfQCl9/5fJqOX0ctniwbPbN+bhFl//4MEnGzd2trBcspw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oR9MxlNn;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E85D606A680
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E85D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oR9MxlNn
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-49953abe51fso705655e9.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324415; x=1796929215; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Epn5jTgtJcx/xWWxnafA9W5JTB0dXN0gRo1nQN/h26Y=;
        b=oR9MxlNn3gohvtj3rtm0XsojrApft4C2hM1wJn1MajOUDDiQ1d9rxgVvyxjshP/r+y
         wDHkZoHWJC6T1IeWF5CDHb1EKIJOywE07Z9N5ifvkZuX0fsbOfUGFhtiKdv+DW1Hrmaf
         KPKUUIFVSWwS5zm2HoNCh2mbBIgnv8TeMq28Rn++7JzmDq9kplSfB7poFNtrZ9eQEl2P
         8ZjNbF8/m1dawTm8xl28O2qHMzmy2VizS8FFe1vGVmaf8XWaZ2ICi71YXoIqYhL25bcj
         2/tiFu4NmAWhQFf4lAUMiyl6QyFLo3M7ovOqePE9RYo0+bWYPNVrSz98GQUgYLY1SWJg
         EuCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324415; x=1796929215;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Epn5jTgtJcx/xWWxnafA9W5JTB0dXN0gRo1nQN/h26Y=;
        b=qMeyYFzbL77x4tx7DPn5VkROO0B7nhWWKmWgpj3E0gUWj0/5gIy7OrujU6chDPJL8Q
         vevDjmq4ayHVxkU5FK2/Go+23Vojq3HA7Jwa20gD/UZCikzkLbNxu4bkq7Jsu8iWFsFs
         2a+THP9sYnIkD80JOkOKw7fIxc8LBUj/OD9TWkSUbHMzn6HDvkSSaA2CHT3DADXbs92x
         6eSmcY/kP9okfo1r83SG8tx9vVW8+KiBSZrIDaRDDv8F6Lzgnb9UlWXpNfpPvSeN9UNz
         GHSa0zwmxdar23XcD+gOIZaMYPiHR8jWSSFoM3be7QdtjIIGsRIKzlcqSTSuco9L3fLI
         3SSw==
X-Forwarded-Encrypted: i=1; AL+hErHFG+epzMJzvp2PpxDNK/JfSHlGHqpmBZyvWWbWXmWeUy13nAKgQWp9hv/u8Aa66p6QJJx00xCUzQwwH1zQPR6aK3g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fb5FNo4a7FrAzp69Gfg5FN2cwPzTFWUoFRvqrZ+t3Z+AXTOgO
	4jHvqYWwvp03yMmimy0O/vbTh1wKywdT1CofhhFqBtraf3KohrNLTE+Lkt/DJLOAdNjYI9gsQCH
	eolbs72dagrjNPKbfZQvmbw==
X-Received: from wmbje17.prod.google.com ([2002:a05:600c:1f91:b0:4a5:9877:cd58])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a309:b0:4bb:d8f0:2088 with SMTP id 5b1f17b1804b1-4bbdd65a68cmr69049765e9.4.1796324414517;
 Thu, 03 Dec 2026 11:00:14 -0800 (PST)
Date: Thu,  3 Dec 2026 18:59:48 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203190007.2431041-1-vdonnefort@google.com>
Subject: [PATCH v10 00/19] tracing/remotes: Add printk, dump_on_panic and boot parameters
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

This series extends the recently introduced trace remotes
infrastructure, bringing useful features for developers:

  * dump_on_panic: Dump the trace remote buffer on system panic.
  * dmesg: Redirect remote events to dmesg.
  * trace_remote=: Configure a trace_remote from the commandline.
  * poll_ms: Modify the polling period.

It also brings a couple of optimisations:

  * In-header compressed length support for small events.
  * Single work thread for remote polling.

And some misc improvements:

  * Use kstrtobool where possible
  * Free resources on remote registration failure

Changelog:

v10:

  * Drop the already applied fixes for ring-buffer.
  * Add READ_ONCE()/WRITE_ONCE() for remote->trace_buffer. (Sashiko)
  * Replace smp_store_release() with WRITE_ONCE() when clearing
    remote->dmesg in trace_remote_iter_free().

v9 (https://lore.kernel.org/all/20261124152845.2233401-1-vdonnefort@google.com/):

  * Check IS_ERR_OR_NULL() for eventfs_create_events_dir() in trace_remote_init_eventfs(). (Sashiko)
  * Avoid reading back rb_event->type_len in simple_ring_buffer_reserve(). (Sashiko)
  * Pin write_event loop to a single CPU and handle CONFIG_PRINTK_CALLER in dmesg.tc. (Sashiko)
  * Replace __free(kfree) with explicit kfree() in trace_remote_apply_cmdline(). (Sashiko)
  * Rebase on 7.4-rc4

v8 (https://lore.kernel.org/all/20261106180657.2460376-1-vdonnefort@google.com/):

  * Use trylock in rb_reader_lock() when panic_on_this_cpu(). (Sashiko)
  * Drop ring_buffer_read_remote_meta_page() and use ring_buffer_capacity() in trace_remote_has_cpu().
  * Avoid mixing __free(kfree) with goto in trace_remote_iter(). (Sashiko)
  * Cancel and reschedule poll_work on poll_ms update. (Sashiko)
  * Validate buf_size and use WRITE_ONCE() for poll_ms in cmdline parsing. (Sashiko)
  * Rebase on 7.4-rc1

v7 (https://lore.kernel.org/all/20260924145754.1285146-1-vdonnefort@google.com/):

  * Check for printk timestamps in dmesg selftest. (Sashiko)
  * Touch NMI watchdog in the panic dump loop. (Sashiko)
  * Add READ_ONCE()/WRITE_ONCE() for panic_on. (Sashiko)
  * Defer dmesg and tracing enabling after all cmdline options are parsed. (Sashiko)
  * Guard sysrq panic trigger in dump_on_panic.tc with TRIGGER_PANIC env variable. (Sashiko)
  * Rebase on 7.3-rc4

v6 (https://lore.kernel.org/all/20260817135517.3919534-1-vdonnefort@google.com/):

  * Replace WARN_ON with pr_warn for buf_size in cmdline parsing. (Sashiko)
  * Add READ_ONCE()/WRITE_ONCE() for poll_ms (Sashiko)
  * Add support for HAVE_64BIT_ALIGNED_ACCESS arch is set in simple_ring_buffer. (Sashiko)
  * Add selftest tracefs file requirements, TMPDIR leak, and awk regex. (Sashiko)
  * Rebase on 7.2

v5 (https://lore.kernel.org/all/20260812161340.2417322-1-vdonnefort@google.com/):

  * Use seq_buf_str() for safe, properly terminated trace_seq extraction. (Steven)
  * Remove destructive dmesg -c from selftests and rely on timestamp matching instead. (Steven)
  * Allow several trace_remote=XXX cmdline options.
  * Rebase on 7.2-rc7

v4 (https://lore.kernel.org/all/20260804140333.797210-1-vdonnefort@google.com/):

  * Rebase on 7.2-rc6
  * Use trace_append_boot_param() to parse cmdline options.
  * Fix trace_remote_iterator cleanup order for non-consuming iterators
    (Sashiko).

v3 (https://lore.kernel.org/all/20260721103603.342266-1-vdonnefort@google.com/):

  * Make sure dmesg and panic handlers are using null-terminated
    trace_seq.
  * Make struct trace_remote more compact
  * Fix dump_on_panic test unloaded case (Sashiko)
  * Rebase on 7.2-rc4

v2 (https://lore.kernel.org/all/20260605163825.1762953-1-vdonnefort@google.com/):

Sashiko had a few spot-on comments on the v1 which forced me to heavily
re-arrange the series, so I thought it'd be alright to send a v2
already including those changes.

  * dump_on_oops -> dump_on_panic
  * printk -> dmesg
  * Allow to configure poll_ms
  * Make the ring_buffer_iter functions panic-friendly
  * Gate tracefs .open on remote registration (Sashiko)
  * Use irqsave for reader lock (Sashiko)
  * Fix iter locking for TRI_DMESG (Sashiko)
  * Yield in the dmesg work (Sashiko)

v1 (https://lore.kernel.org/all/20260602171146.2238998-1-vdonnefort@google.com/)

Vincent Donnefort (19):
  tracing/remotes: Gate tracefs files opening on trace remote
    registration
  tracing/remotes: Release tracefs,eventfs on registration failure
  tracing/remotes: Use kstrtobool for boolean tracefs files
  tracing/remotes: Initialise pos in trace_start()
  tracing/remotes: Annotate remote shared fields with
    READ_ONCE/WRITE_ONCE
  tracing/remotes: Use a single per-remote polling work
  tracing/simple_ring_buffer: Add support for compressed length
  tracing/remotes: Add dmesg tracefs file
  tracing/remotes: selftests: Add a test for the dmesg tracefs file
  tracing/remotes: selftests: Prefix hypervisor folder
  ring-buffer: Use panic-friendly locking in ring_buffer_iter interface
  ring-buffer: Add kerneldoc for ring_buffer_poll_remote
  tracing/remotes: Use ring_buffer_capacity() in trace_remote_has_cpu()
  tracing/remotes: Add dump_on_panic tracefs file
  tracing/remotes: selftests: Add a test for the dump_on_panic tracefs
    file
  tracing/remotes: Add poll_ms tracefs file
  tracing/remotes: Add trace_remote cmdline options
  Documentation: tracing/remotes: Add detailed tracefs layout
  Documentation/kernel-parameters: Add trace_remote

 .../admin-guide/kernel-parameters.txt         |  19 +
 Documentation/trace/remotes.rst               |  66 +-
 include/linux/ring_buffer.h                   |   5 +
 kernel/trace/ring_buffer.c                    |  39 +-
 kernel/trace/simple_ring_buffer.c             |  23 +-
 kernel/trace/trace_remote.c                   | 853 +++++++++++++++---
 .../buffer_size.tc                            |   0
 .../test.d/remotes/00hypervisor/dmesg.tc      |  11 +
 .../remotes/00hypervisor/dump_on_panic.tc     |  11 +
 .../{hypervisor => 00hypervisor}/hotplug.tc   |   0
 .../{hypervisor => 00hypervisor}/reset.tc     |   0
 .../{hypervisor => 00hypervisor}/trace.tc     |   0
 .../trace_pipe.tc                             |   0
 .../{hypervisor => 00hypervisor}/unloading.tc |   0
 .../selftests/ftrace/test.d/remotes/dmesg.tc  |  91 ++
 .../ftrace/test.d/remotes/dump_on_panic.tc    |  50 +
 .../selftests/ftrace/test.d/remotes/functions |   2 +
 17 files changed, 1024 insertions(+), 146 deletions(-)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/buffer_size.tc (100%)
 create mode 100644 tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/dmesg.tc
 create mode 100644 tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/dump_on_panic.tc
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/hotplug.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/reset.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/trace.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/trace_pipe.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/unloading.tc (100%)
 create mode 100644 tools/testing/selftests/ftrace/test.d/remotes/dmesg.tc
 create mode 100644 tools/testing/selftests/ftrace/test.d/remotes/dump_on_panic.tc


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1.915.g69d5ec7298-goog

