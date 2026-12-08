Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701907;
	b=YJEAt9Y683WRtBPB62aCdB6LZy0mkNuphDGAQnwQNP8/xlx5zG+F9Stym9fn6N3c9xgh
	 vQksW4+OGpYZwt2oTUPPVIA6ZbP6NQ8VRFlAMqsYrzev1+eBcgF/sBRTEyYplILJWoxzn
	 dZzTH7gb9n4Guaz5Onoz3Dfhwgqn25s29WX626aTL5wg3uub+x6jFJCsWeXh8PPiWvqlX
	 58OmFGS3MnwEVXxAhB17qgJ8zkL40KC0g2LPrNBHipTeKNYUoFlxEjTHAlUfDNzXAvfRm
	 iktH7punT/t8R33V1V/keGJ4NRYiO6CncxyP/uhKKh+12Tpuwn94XOIe61YiVxCYCMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TD0rWMKthOsdB5jmJRf2Bs78Ltoq5OfJTJV1X9jU+U8=;
	b=gqRTqKx9PeAOVBrllqukr9xwxxaPjnmkBcyUTMTfOslijJSmiYTxzPayBQIJpswCZY+B
	 vmVQD2I9C9GmDejKkzzZ0TCnCnJPgvqiJqYWLTNqN1WoFg48+fmLdLjj0QbC8uBZzpHpg
	 A84m/Yu4DNtTDYk8euTlxgqsMlDVGKDZQZuMMwaelzPH3SlK29TtWDSrlHgYHrhjPTy8Q
	 ZUGOTjZA+2xY2Af47SK7dat+1f3lCKfgyfh4xsy7EbXb9LCx609tY9NXxiVdFYL0JfXh5
	 MT32B1TlrhdXlO0z1tYlQOyidSCDknW4XP8AuU8U1b7VQ9wILkwVh/ZfSagviOeaTZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1q1GZKC;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E45606A330
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E45606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1q1GZKC
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f04ad2c46dso1981375ad.2
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701906; x=1797306706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TD0rWMKthOsdB5jmJRf2Bs78Ltoq5OfJTJV1X9jU+U8=;
        b=Y1q1GZKC74wHPlyIAm7FAs4+OwHx/7ZGFIt4mH5ghgStVhM/rDLXDQ001lRk4T+fqg
         yiRHWjv/vnxL6lDFAebz2Fl67TwgugK1v1fs0bsdyff3YxiUauOR/t8sYwFq3QYjqIyS
         bZa6/Gs3MwwSTcQlGhVvO/GH1hxA1WWPeow/tlU6dDQLggatUTinV5ZHhDq2M5NzLAd4
         dtD4d9CbVrrJe8ArqSzFheJKRMvwQl37y3p29IkCC7eKu7vCR2CmLmysutHZlqbS4Ktb
         n6zwLvUc+IhlIbHkGorKPE9e3CgkE1xh7pK2UsgiwSwJFoC9Ui/KHt0yZMPdzd4eelON
         ATqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701906; x=1797306706;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TD0rWMKthOsdB5jmJRf2Bs78Ltoq5OfJTJV1X9jU+U8=;
        b=Puq4QlhYmnbDt31iLcs5htc8gbw20uCJiibvvjo+0yGw71zJqO0N+ETW5S2gAq3FvC
         09Eaj9cP0DmQ3B9yM6L9Bcnx8va8cVM5aqC/h7mZw5HySN/04epM3GXWsc0joNL+cvH1
         Lnoa6xFyC9Affs08Ufg+lahAuqJJqp7qKOYIsUbF7EcBnlmTwc/Qpg6O8uaOMCqNno0I
         iMQ67SWz9BfTpN0FYo2pkVkPeqBpm74e7ybUqsKYf1uhM38TGWHK/b6fOKaRoiLs/MDm
         CLG1d8GR+vEsjcqU8F+s9kHzXDfKpaNpXe1oxI2qtdSF/xvrqAfOPAg/jpHlDRsTU9WM
         yWjA==
X-Forwarded-Encrypted: i=1; AL+hErGpRHP0ty3nhwQBlqBk8DrNyXkrCjpB6hrX69s9oJC2LnZOSYeodQn0mqPZAnDFnKBnPb1yFmppxx2X7DLOMul2hhQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBYFXnVKgqfRzSTfvB9uAh8TscT5xyrgH64k5z4CVH6oHH/xmr
	bUD69OpCYFnb58CEr5mcQRiugxHUl+pUo8HqDwOm0qj4SFRlMyidJGNI
X-Gm-Gg: AZFdTZd3e27okfnD3rnfv5padtfdu+915Hyl7tvulArA07JEvfAolrBUmwCuooaQqK9
	daKaSARGvpWBJrNIKgXW3tUhc+ysmJppNgRBzBIy0Tz6MAeZwrXTMSDiBVfO4/NgOfvrfbEJdrz
	PrU9BzD+DpD1uipe7XmR8ibK6LsQ++4hJ+tDxGS00egbBrehukEkdPo1B3oDiJ8LuTYkz43SFr5
	TRfiriZ5JJ+DmtLIigVfAOYI8twxV+gHI/3LC8tC4Lq08vzhUHTt7kQhZt2NYWY6vrljbTbHPJQ
	rvBQlqwJOKDEaghWABiSfIzxKi9ayiswS7gMU8WGxp8BoxyQd260yv1luoodBnppU4oxhY9+yx+
	EIAAW6p1ZpXdeIe5PXHUqCQ0caOHSirD+B64OxxPfVFWJ3/vchYXPCJnyRuVCkuBn4vF+peQaji
	pzQpcQC34NpOkKfXTU5QtGv8NBTCeIyCWNQkF+lymv6ir8FxniUlEgd11KKHumVs+Qu7ohJnIJn
	5HQCQZ/m5ATzYh/yNZ2OtjICsHhGPO0s1I7H+ABBvickzlTCeR2kj1CEBw+w3I/nIsQmHqgvALw
	AQRFsU5jO6KcFRQJVt/ijW0pJ/cOX9vwXpipEms1OvLnx9++5sFmRjwUEUqA6FaVuW7a9AA=
X-Received: by 2002:a17:902:ec92:b0:2f1:8f60:3b88 with SMTP id d9443c01a7336-2f1ba224ce7mr135785045ad.53.1796701906281;
        Mon, 07 Dec 2026 19:51:46 -0800 (PST)
Received: from lipengfei28-ThinkStation-P368.mioffice.cn ([2408:8607:1b00:8:9507:148b:5e4e:9e0c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e065sm59246215ad.7.2026.12.07.19.51.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:51:45 -0800 (PST)
From: Li Pengfei <ljdlns1987@gmail.com>
X-Google-Original-From: Li Pengfei <lipengfei28@xiaomi.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	mark.rutland@arm.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangbo56@xiaomi.com,
	Pengfei Li <lipengfei28@xiaomi.com>
Subject: [PATCH v9 0/5] tracing: Add stack trace deduplication for the ring buffer
Date: Tue,  8 Dec 2026 11:51:08 +0800
Message-Id: <20261208035113.853398-1-lipengfei28@xiaomi.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Pengfei Li <lipengfei28@xiaomi.com>

Hi Steven, Masami,

With options/stackmap set, ftrace records a 64-bit cookie (map
generation << 32 | slot) instead of a full stack. A stack stored in the
map is kept once per generation and exported as text in stack_map, with
counters in stack_map_stat. A stack the map cannot store is recorded in
full as before; a stack recorded while RCU is not watching is discarded.
A cookie only resolves against stack_map records of the same generation.

Use case: long tracing on phones, e.g. slab allocations with stacks from
early boot on, where the ring buffer and the storage are small and the
buffer fills with the same stacks over and over. With
trace_options=stackmap, stacks are deduplicated from tracefs
initialization on.

Measured with v8 on QEMU arm64 (4 CPUs, buffer_size_kb=512 per CPU),
kmem_cache_alloc with options/stacktrace, the same fixed workload in
both runs (100 rounds of 500 open()/close() of /proc/self/stat). v9
does not change the recording path.

                  events retained   retained bytes/event
  stackmap off           4,867             107.4
  stackmap on           10,552              49.8

Bytes/event is the ring buffer data kept divided by the events kept, not
the size of one event. The gain depends on how often stacks repeat. This
measures retention only, not the CPU cost of the hash lookup; I only have
QEMU here, where timing numbers would not mean much.

This series is the core, the recording path, the statistics, the
documentation and a selftest. The binary export from v7, its parser and
the capacity boot parameter will follow as a separate series once the
core and the cookie format settle.

I used an LLM for a lot of this, the code and tests as well as the
comments and changelogs. The design is mine, and I went over every
change and the test results myself. The patches keep the Assisted-by
tag.

Design notes
============

- The hash table is modeled on tracing_map, the map behind hist
  triggers. The documentation lists where it differs: the slot index is
  the cookie, an insert that meets an unpublished element records the
  stack in full instead of spinning, and the map can be reset while
  tracing runs.
- The lookup hashes the stack and probes a shared table on every
  recorded stack. That cost is only paid with options/stackmap set.
- Reset and free wait for an RCU grace period under trace_types_lock.
  Both are control paths written from tracefs, not the recording path.
- Only the top level trace array is supported. A map per instance would
  multiply the memory, and boot-mapped instances could not resolve
  cookies against the running kernel's map.
- The capacity is fixed at 16384 stacks; stack_map_stat shows when that
  is too small. A boot parameter for the size comes with the follow-up.
- Turning the option off keeps the map, so the trace already in the
  buffer can still be resolved; writing "free" releases it. free waits
  until the stack_map files opened on the old map are closed, so a reader
  that started before it reads a complete map.
- The trace output prints the cookie, not the stack, including in
  ftrace_dump_on_oops.
- Elements have a fixed size, so an insert only takes one atomic index
  increment; a variable-size pool would need an allocator usable from
  NMI.

Changes since v8
================

- Fix the build with GCC < 10: trace.c used rcu_dereference_sched() on
  tr->stackmap, whose type is only complete in trace_stackmap.c.
  ftrace_stackmap_get_cookie() now takes the trace_array and reads the
  map itself (kernel test robot).
- Count a fallback when a stack meets a slot that was claimed but got no
  element because the pool ran out (sashiko).
- selftest: clear the trace while the writer is stopped and tracing is
  off, so the last reset round cannot drop the cookies the later checks
  look for (sashiko).
- Rebased onto current mainline.

v8: https://lore.kernel.org/linux-trace-kernel/20261107055139.3138633-1-lipengfei28@xiaomi.com/

Known limitations
=================

- Top level trace array only.
- Fixed capacity of 16384 stacks, about 8.6 MiB on 64-bit while allocated.
- Kernel stacks only.

Testing
=======

- Each patch builds on x86_64, and on arm32 with and without
  CONFIG_FTRACE_STACKMAP. The series builds with GCC 8.5, 10.5 and 11.4.
- QEMU arm64, with and without KASAN and lockdep: the selftest in patch
  5, boot with trace_options=stackmap,stacktrace, and a 60 s stress run
  of tracing with resets, stack_map and stack_map_stat readers, and free
  with and without an open reader. No warnings.

Pengfei Li (5):
  tracing: Add lock-free stackmap for stack trace deduplication
  tracing: Use the stackmap from the ftrace stack recording path
  tracing: Add stackmap statistics interface
  Documentation: tracing: Document the ftrace stackmap
  selftests/ftrace: Add a stackmap basic functionality test

 Documentation/trace/ftrace-stackmap.rst       | 192 +++++++
 Documentation/trace/ftrace.rst                |   6 +
 Documentation/trace/index.rst                 |   1 +
 kernel/trace/Kconfig                          |  13 +
 kernel/trace/Makefile                         |   1 +
 kernel/trace/trace.c                          | 127 ++++-
 kernel/trace/trace.h                          |  15 +
 kernel/trace/trace_entries.h                  |  16 +
 kernel/trace/trace_functions_graph.c          |   1 +
 kernel/trace/trace_output.c                   |  24 +
 kernel/trace/trace_selftest.c                 |   1 +
 kernel/trace/trace_stackmap.c                 | 503 ++++++++++++++++++
 kernel/trace/trace_stackmap.h                 |  23 +
 .../ftrace/test.d/ftrace/stackmap-basic.tc    | 221 ++++++++
 14 files changed, 1141 insertions(+), 3 deletions(-)
 create mode 100644 Documentation/trace/ftrace-stackmap.rst
 create mode 100644 kernel/trace/trace_stackmap.c
 create mode 100644 kernel/trace/trace_stackmap.h
 create mode 100644 tools/testing/selftests/ftrace/test.d/ftrace/stackmap-basic.tc


base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
-- 
2.34.1

