Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926278;
	b=o5RIx8CH69Q5+ID6UNxp8tAs9xc0I7k2/eoVAX4ilHWoQ4zV+XzWBcd8mm+Yi0snaSVL
	 8SO8ws9AwUGggCHOw2kGEXytg40byZIciuVtIqHH3lGIqBERfzc9WDKEnljQFquaaAaZw
	 g0x7xKELNTQlVmCrsS1PwVUKQiuldM3hFBiO1iCwswM/7hG7CtdFffFlFy0wItYKuV5WA
	 97HAWbcN4lA7L3Z5c2IsQYJppVAbCel4/e5uPp5b3qXvQvaQ8+4y+M/DPgQuwyoPaM+xy
	 AjQoquGzH3LmAxDE9dfP7ggSWOqw42o+5RPW3nSpjdUAkXWTb6o34Jn5WcIfQVMzuMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=GtHSPls0iNwwPYfgyCvNJcqrGDrP53FDma29IkBfUaw=;
	b=OjYA1nIOiYKehKoHOjsEs6HVvr87xJ1lr0K2nfHyJNGSZs8y5vmbMFLaa4uzbYzTuN4r
	 zRv+hDF1rfBDjfXMqxDEw3m4dd9JgRcL85W9znx5o5GCCZiiFEj7RaEl8UnrcSpCuPw8Y
	 oe03nLLmQN4+dn2GaoIHGtNofTG9yV61hT/G8Iwd+88p2Qa6mQAzlLwCTNubizkissQIx
	 nWNpBiPbfCLqvNGYTS6yP9ZHqsgdKhis5cxC4tscsVF+Q1LRTPTOSLznYWeXU42UOsk7P
	 7VVx6pKtVPc3Fvj5Axb4iQUyOJFGHx7Y2h+wpuvaON8TwRDO7D9BxQ7GDUB8EDM3irQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V4K0PfJI;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD086606A68E
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD086606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V4K0PfJI
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4bbc86e1eb0so40014f8f.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796926276; x=1797531076; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GtHSPls0iNwwPYfgyCvNJcqrGDrP53FDma29IkBfUaw=;
        b=V4K0PfJIKi0iCThmTHMQSUQCAu8oXiA3rYPL4lZGX0UVG01JatF8nyXt2BO1DG27mI
         G3UhCl2PS/d56SC6Ji/PAdtEJMZnLT5Bj+rcbgs1qM/bMWanMDuBpwzs7sooVz4Syc8v
         K1F062LbhC/UEJGE/Frzl58SVRB5jgMcoPyK6+cVDiaHEFjmYir9xwBFpQqBmCjebDlB
         KiaHzg+jfu87Kd62xEPcgF+FIOBaF3P8FNpMPrTPuYu+z2UTAUvTL2LUcl0uVkWlZTLr
         JvydmWj2PacOORXD0ZVnEylOiGZGFlkidvl3WF2IKYy5rVSeyJZISd6Unh/R8XVk7eV4
         aeew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926276; x=1797531076;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GtHSPls0iNwwPYfgyCvNJcqrGDrP53FDma29IkBfUaw=;
        b=jMSVj+Yp+R6XT60E2WLuU2OXqUZ3sZ+ObBurL7i8RkEGsSPCKBmcAPbgwyE/n6jD7c
         xo4qSDXy5JHmXRED9aVD2Z/voyeoEHoJzjihkYMUfF9rRZSUHe0ZaJu008HnAiDiLT7J
         mbeFYwT4jiehadRU/rSDJGc7gSi0t1Oy4HdorGfhi1Ndgl1UsKm3i8qw+7trkehWJXsx
         vccF8xv7CzK1luHHm7Z2DVddRqQhQMX/PYxyEAl686wTN/QAQKBWf2omO71Wnv/zE3Oc
         Ceu79CwMPEEsyDRA1jknbHedRbkh8bhQ6Qwx3QeeailIEvC/eFua8TLQilMt9VFRkgdh
         W/bA==
X-Forwarded-Encrypted: i=1; AL+hErGoPvt5hBT87BJPi/HjjQlt6BKURABr27ThXoKe4d4ZqzwQU+yKDQ9rNab3oF9Gz76rbVyL1mT+JxxyAR97IqxIwRw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFph7gtEIgugi8i35A5GD2sDPih4xQPMP0V5KrTm9RRF4MWiRMT
	yRBHtIwtkPLJ0VcjdoBvyi/mf/Eb8eLJgxxGp+ga4dVub2Kt9AIxlfGg8Wfl8UDMSPnBIHUB5xE
	JKKNCVtS1QstGDaG7cmlNAw==
X-Received: from wror2.prod.google.com ([2002:adf:f102:0:b0:49d:572:f312])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a5d:5885:0:b0:49f:800e:aefc with SMTP id ffacd0b85a97d-4e33cba825dmr85335f8f.14.1796926275950;
 Thu, 10 Dec 2026 10:11:15 -0800 (PST)
Date: Thu, 10 Dec 2026 18:05:38 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210180542.276431-1-vdonnefort@google.com>
Subject: [PATCH v3 0/4] ring-buffer: Fix reader swap race on head page update
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Here's my take on the race reported by Breno [1]. It introduces a new
HEAD_UPDATE link which will let the reader spin until the outer writer
switches it back to HEAD.

As suggested by Steven, the third patch adds a runtime verification
(RV) automaton (tracing:rb_head) to verify the head-page flag
transitions, link counts, and nesting.

In this model, each state transition corresponds to modifying a single
link in the ring buffer. The update_head_update state represents the
intermediate phase where the ring buffer contains at least one
RB_PAGE_UPDATE link and at least one RB_PAGE_HEAD_UPDATE link. Only the
outer writer can reset the state back to "head".

                                            |
                                            v
                                 #======================#
 +------------------------------>H         head         H
 |                               #======================#
 |                                          | set_update
 |                                          | (base=c; u=1, h=0)
 |                                          v
 |                               +----------------------+
 |            +----------------->|        update        |
 |            |                  +----------------------+
 |            ^                             | set_head_update
 |            | set_update_nested           | (c >= base; h++)
 |            | (c > base && h >= 1;        v
 |            |  u++, h--)       +----------------------+
 |            +------------------|  update_head_update  |---+
 |            |                  +----------------------+   |
 |            |                             |     ^         | *
 |            |                             |     +---------+
 | set_head   |                             |
 | (c == base,|                             | clear_last_update
 |  u == 0,   |                             | (c >= base, u == 1,
 |  h == 1;   ^                             |  h == 1; u--)
 |  h--)      |                             v
 |            |                  +----------------------+
 |            +------------------|     head_update      |
 |                               +----------------------+
 |                                          |
 +------------------------------------------+

* update_head_update self-loop (all require c >= base):
  - set_head_update   (h++)
  - clear_head_update (h > 1; h--)
  - clear_update      (u > 0; u--)

  c    = current cpu_buffer->committing depth
  base = outer writer's committing depth (latched on head -> update)
  u    = live RB_PAGE_UPDATE links (nr_update)
  h    = live RB_PAGE_HEAD_UPDATE links (nr_head_update)

For testing, I used a small buffer to maximize the number of times the
head page wraps and traced irq to nest as much as possible.

  $ echo printk > /sys/kernel/tracing/rv/monitors/tracing/rb_head/reactors
  $ echo tracing:rb_head > /sys/kernel/tracing/rv/enabled_monitors
  $ trace-cmd record -b 8 -e sched -e irq -e timer -e kmem \
      -- hackbench -l 2000

[1] https://lore.kernel.org/all/20261105-ring-buffer-head-moved-v2-1-05da40cebccc@debian.org

Changelog:

v3:
  * Guard the head-release loop in rb_handle_head_page() with RB_WARN_ON()
    checks (Steven).
  * Mark TRACE_SYSTEM_STRING[] __maybe_unused in <trace/stages/init.h> to
    fix GCC W=1 builds on DECLARE_TRACE()-only headers (lkp).
  * Gate rb_head_page_set_tp on CONFIG_RV_MON_RB_HEAD, drop redundant
    unlikely(), and use trace_call__rb_head_page_set_tp() (Steven).
  * Use raw_local_irq_save()/raw_local_irq_restore() with
    lockdep_off()/lockdep_on() in rb_head_page_set() (Sashiko).
  * Skip tracepoint when !rcu_is_watching() and defer monitor reset
    (Sashiko).
  * Strip $(CC_FLAGS_FTRACE) and set KCSAN_SANITIZE := n in
    kernel/trace/rv/Makefile to avoid recursive tracing and KCSAN NMI
    deadlocks (Sashiko).
  * Add comments in handle_rb_head_page_set() for RB_PAGE_NORMAL
    transitions (Steven).
  * Add Documentation/trace/rv/monitor_tracing.rst (Steven).

v2 (https://lore.kernel.org/all/20261208154602.828769-1-vdonnefort@google.com/):
  * Avoid using ->list.prev in rb_handle_head_page() (Sashiko).
  * Add the tracing:rb_head RV monitor (Steven).

Vincent Donnefort (4):
  ring-buffer: Let the reader spin on head page update
  tracing: Mark TRACE_SYSTEM_STRING as __maybe_unused
  rv: Add rb_head tracing monitor
  Documentation/rv: Add tracing:rb_head monitor documentation

 Documentation/trace/rv/index.rst              |   1 +
 Documentation/trace/rv/monitor_tracing.rst    | 108 +++++++++
 include/trace/events/ring_buffer.h            |  21 ++
 include/trace/stages/init.h                   |   4 +-
 kernel/trace/ring_buffer.c                    | 133 +++++++++--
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
 16 files changed, 688 insertions(+), 22 deletions(-)
 create mode 100644 Documentation/trace/rv/monitor_tracing.rst
 create mode 100644 include/trace/events/ring_buffer.h
 create mode 100644 kernel/trace/rv/monitors/rb_head/Kconfig
 create mode 100644 kernel/trace/rv/monitors/rb_head/rb_head.c
 create mode 100644 kernel/trace/rv/monitors/rb_head/rb_head.h
 create mode 100644 kernel/trace/rv/monitors/rb_head/rb_head_trace.h
 create mode 100644 kernel/trace/rv/monitors/tracing/Kconfig
 create mode 100644 kernel/trace/rv/monitors/tracing/tracing.c
 create mode 100644 kernel/trace/rv/monitors/tracing/tracing.h
 create mode 100644 tools/verification/models/tracing/rb_head.dot


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1.987.g2ec0ab4260-goog

