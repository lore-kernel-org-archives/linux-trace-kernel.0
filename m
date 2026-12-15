Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797359654;
	b=lGo+wZx9oYgD5F7ZgiTpvBc+kk4iHjLdElV9kc0S1BthXUXDX9DHR0vMgxX9yj93fi9u
	 Uq6WLjbzSiyjprs4jaYMHqUlEFWHQ+BJRGSR0eKDUUIzYa4Z1O7BifRkpLcY2Avon7szs
	 su7VW11HjF6Gfp0orpt5pEjeoNMUHqrJMGm/eDGwCQaQKjXnAJN9+J7++rzzBOiPKLCNp
	 /mfCw3eeN5Tgi1bVGVMs0t47WCYH/971ldCx1wwH2TOsrDLx51IYF/obx/Xs1UBIbf6LJ
	 aYNt2hwDF8e2JrO6USi88lzVxo7a+2MZwIEwV7qLUlCF+dFluhB6yv9dV0O+WmYQWMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359654;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=L5hf+GFDYgR9srWvpx8bj75JivIraua1oBLzyCDXCog=;
	b=B1T1WOFSc3d37xy/WAO/+uNQxR2mHBV9yDrQn61V+vdvWE++h9a3SPNwtnBU7P1+0P+j
	 GQaFL3pn0IBTA+s4u1dnQOGYTHdjdwnJJ2AdnWX/Sn0IWnqbSMRfqisc5Alco2j0Yg2qG
	 W4QnT+xZ8ua9KjzOJyc4gNBbHc2gX/nIWIgllEtHNtBrNrTsme32jm/wTBWBGU5Rql4iI
	 6uH1MNlGDpAqTQG+dzK9R7VPzDnfrT+wHDKg8QE5HaJ7v2klDfMXO8H/ks9CzYyUf/gY4
	 xCwO7lY2LqrzeJMiDA24D9Z3MLIuuM/caAZU7nqb4imCCuEDTKNr5vZBvSNz5C7bmOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ee2ohBKG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499A8606A31D;
	Tue, 15 Dec 2026 18:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ee2ohBKG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797359653;
	b=LyUf2aDPdofT7sIw0u6z9s7nz8CC/n53zA9PL38lmBVa8rB6L6yWBOaCVoryjgsHGfcM
	 j/rIpGnSSH0jsovwzgwRpqr32NkXeXMx3e3lTey/l2Y9+bG+ezL/Ionv01ORgmqyuqs+P
	 fK5mdUt+tQ1WojcaM/R+MIa6vBZLlsbKMq5k4r1UtIm1IkzmwpF8czI6yw5ZH/SoR5N5D
	 c4LXU1NxDDACeO5QVLFxD3XWhY01OeSqW65JSGVOdQQo1bl6FkfKE8ZrdzQ8WJO/erejz
	 INj9hjd6LeBVS/koEoeaTbKgP9Xs21yS4hV/P+qzOPQvuIRdEAltmsH0DcFVSarJK7Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797359653;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=L5hf+GFDYgR9srWvpx8bj75JivIraua1oBLzyCDXCog=;
	b=0blaCHQbA+gUCZyaq8djPb+t+L/rgoSr5cnKWx/wRBCzMLUUv4gBqcjr/OvsceYWwvdI
	 CV5UflUZhpsX2/gJGcgaaBubnKYB7ZZp0Mev18HoG+YOltiBq7xkSOJfqm/TRk1ZkSeES
	 76nYYUzSbJI0KyZd0gztA0b9/g4lWFxtp0WjoI5Q5VfuoTwlrSw2iGNPvDfXpcLAErLTd
	 /aFcF0Z1LxIvwXCqgXA1t/IOngqdw7AzEB79FU+K+BbFT8iJ8yk+4FcItkl3JzeAuMKeT
	 PulSFmCza7ouZEtorI16Prp5xa3OxRPvXayrtK6uYnTWEQOweAcAV7Rpjm6RzPEu5Cw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 15F2C1F01564;
	Tue, 15 Dec 2026 18:34:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359653;
	bh=L5hf+GFDYgR9srWvpx8bj75JivIraua1oBLzyCDXCog=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ee2ohBKG4hJi3ZRJ8WtmHA2rebz9gFyDZVqa0EbjqJosP4EikDFdPnNeARbvdoumX
	 3KG14rt5VHUDA1lkPFHnL0XE2eCNzQzfp/HDtdfbu4GkpYOhaQoaRnS0NQMZIcQ/P2
	 LY6RJHfjCWsvLGwlnusYMPmtksmNNxn4S0XfW1mjtoWjj8q8icCP/CysilQRMX+pGt
	 iHt+SfL4F2HOLkSn2ZUHv6NT8ZfBBsaCexk1UkYu3HT+aLExFzQWRvSSTWWJXE6JdW
	 hz3xjWfgc0u9qYRckwzNpFU2rmfBNkH6hEokiTtnI11lEV9meiZ9fBectZ/nQ3ZyeP
	 a6QqZZ+R7A7mQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6FE6D542D0;
	Tue, 15 Dec 2026 18:34:12 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Subject: [PATCH RFC v2 0/6] static_call, tracepoint, tracing: Batch
 multi-event tracepoint updates
Date: Tue, 15 Dec 2026 11:33:59 -0700
Message-Id: <20261215-tracepoint-batch-v2-0-16398b5669ca@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/2XOy2rDMBCF4VcRs46CLrZseVUo5AG6DVnoMo4Ha
 iuVFNMQ/O4Bp7tuz4Gf7wkFM2GBgT0h40qF0gIDUwcGYXLLFTlFGBgooYxUouE1u4C3REvl3tU
 wcdHotkHR2TH0cGBwyzjS7548w9fpEy7vMePPnQrVv8e7gjykeaY6MNv7Jlon0VnU1qPvjI+98
 WPX2YBeajQitlHvrYlKTfmxk1e5x9462f7XrZIL7p1plTAi6NF8XGdH38eQZrhs2/YCZWRRzwE
 BAAA=
X-Change-ID: 20261204-tracepoint-batch-04354e079fc8
To: Peter Zijlstra <peterz@infradead.org>, 
 Josh Poimboeuf <jpoimboe@kernel.org>, Jason Baron <jbaron@akamai.com>, 
 Alice Ryhl <aliceryhl@google.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Ard Biesheuvel <ardb@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797359651; l=7038;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=3BZjAeWjn4+yxXVlqDRhVDrm605EZzl5c32AVjJ1rVs=;
 b=LaWGwFHUS9fFHyyGRszaXexFTclTDPUQgWMT8RHVRVWlrwShRKj2vPi5Kq8IFDrKiTtn3IUDj
 Ktd/LPnX0VoB1qlvUhO7GGK2YBfUxBqLbJMT5QuvVg9FYWGkWDmu8Ek
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com

Enabling or disabling many tracepoints at once -- via events/enable,
set_event, or tracefs instance teardown -- currently sends separate
static_call and static_key text-poke IPIs for every tracepoint.

On a bare-metal 24-CPU Ryzen 9 3900X (vs v7.4-rc6 master, LOCKDEP=n,
5-iter medians, idle), batching cuts mass-event text-poke IPIs by ~142x
and wallclock by 2.6-6.1x:

  Workload              master              tp-batch            Gain
  ------------------------------------------------------------------
  events/enable=1    447,456 / 158.75 ms   3,155 / 56.75 ms   141.8x CAL, 2.80x ms
  events/enable=0    447,435 / 114.17 ms   3,141 / 18.95 ms   142.4x CAL, 6.02x ms
  set_event=*:*      447,459 / 164.15 ms   3,157 / 60.53 ms   141.7x CAL, 2.71x ms
  set_event=trunc    447,453 / 114.24 ms   3,144 / 18.84 ms   142.3x CAL, 6.06x ms
  inst events=1      447,454 / 246.57 ms   3,148 / 62.72 ms   142.1x CAL, 3.93x ms
  inst rmdir         447,505 / 154.17 ms   3,169 / 58.85 ms   141.2x CAL, 2.62x ms
  events/sched=1       6,938 /  48.46 ms     172 / 28.57 ms    40.3x CAL, 1.70x ms
  events/sched=0       6,914 /   2.39 ms     154 /  1.28 ms    44.9x CAL, 1.87x ms
  events/kmem=1        5,690 /  42.77 ms     170 / 35.50 ms    33.5x CAL, 1.20x ms
  events/kmem=0        5,671 /   2.24 ms     154 /  1.29 ms    36.8x CAL, 1.74x ms
  record-cmd=1           771 /   1.22 ms     152 /  1.06 ms     5.1x CAL, 1.15x ms
  record-cmd=0           773 /   1.22 ms     153 /  1.02 ms     5.1x CAL, 1.20x ms

Also verified on a 16-CPU Ryzen 9 6900HX (2,698 events, CONFIG_LOCKDEP=y)
with similar ~141-143x CAL reductions, 3.1-5.6x mass-event speedups, and
zero lockdep splats across idle and loaded runs.

In 4-vCPU virtme-ng ftracetests (1,533 events):
- toplevel-enable.tc: 239,592 -> 6,556 CAL (36.5x), 1,654.6 -> 1,309.5 ms
- event-mod.tc:       133,173 -> 9,779 CAL (13.6x), 2,268.4 -> 2,112.2 ms
- event-no-pid.tc:     43,499 -> 8,490 CAL ( 5.1x), 1,679.6 -> 1,654.0 ms

Based on tip/master (98b4d9a1ea9e, which carries the v6 jump_label
batching series [1]), reusing x86's sorted smp_text_poke_batch_finish()
and static_key_batch, this series adds batching across all three layers
of the tracepoint stack:

1. x86/static_call (1/6): Define HAVE_STATIC_CALL_BATCH and add
   arch_static_call_transform_queue() / _apply() backed by a private
   sc_poke_array and smp_text_poke_array_{try_add,finish}(), falling
   back to synchronous updates during SYSTEM_BOOTING.

2. static_call (2/6): Add non-nesting static_call_batch_begin/end(),
   DEFINE_LOCK_GUARD_0(static_call_batch, ...), and internal
   static_call_batch_lock/unlock() under cpus_read_lock() and
   static_call_mutex. Flush early on same-key revisits (A -> B -> A) and
   convert __static_call_update(), static_call_init(), and
   static_call_module_notify() to batching.

3. tracepoint (3/6): Add non-nesting tracepoint_batch_begin/end() and
   DEFINE_LOCK_GUARD_0(tracepoint_batch, ...) under tracepoints_mutex.
   Stage up to 256 TP_FUNC_{0,1,2} transitions, flushing early on
   direction change, duplicate tracepoint revisit, or queue full, and
   run one tp_rcu_cond_sync() plus ordered static_call_batch and
   static_key_batch phases per flush.

4. tracing (4/6): Wrap tracing_sched_{register,unregister}() in
   guard(tracepoint_batch)() and collect matching trace_event_reg()
   files in 256-entry chunks inside __ftrace_set_clr_event_nolock(),
   keeping cmdline/tgid refcounts and non-tracepoint callbacks outside
   tracepoints_mutex to preserve existing lock ordering.

5. tracing (5/6): Extract ftrace_event_batch_add() (filtering no-ops
   and soft_mode entries before queueing) and batch
   ftrace_clear_events() (triggered on O_TRUNC of set_event, e.g.
   "echo > set_event").

6. selftests/ftrace (6/6): Add event-batch-race.tc stressing concurrent
   static_call (function_graph) and jump_label (dynamic_debug) batching.

Verification & Tooling Disclosure:

1. Tested bare-metal on 24-CPU Ryzen 9 3900X (LOCKDEP=n) and 16-CPU
   Ryzen 9 6900HX (CONFIG_LOCKDEP=y), plus 4-vCPU virtme-ng ftracetests
   (130/145 PASS, 0 FAIL, 0 lockdep/WARN/BUG messages in dmesg) and
   CONFIG_STATIC_CALL_SELFTEST=y + event-batch-race.tc on RFC v2.

2. AI coding assistants (Gemini CLI / Antigravity) assisted with
   implementing the static_call_batch and tracepoint_batch plumbing,
   commit splitting, and verification; all code and commit messages
   were reviewed and tested by the author.

[1] https://lore.kernel.org/r/20261212-jump-batch-261128-v6-0-3c6a1664e80e@gmail.com

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
Changes in v2:
- x86/static_call: skip live-text memcmp() in batch mode and isolate
  static_call into its own sc_poke_array via
  smp_text_poke_array_{try_add,finish}() to avoid text_poke_array races
  with jump_label and kgdb.
- static_call: move static_call_queue_key() after all
  static_call_transform_queue() calls to prevent mid-key overflow from
  evicting key; drop batch_depth in favor of non-nesting
  static_call_batch_begin/end() and static_call_batch_lock/unlock();
  add test_static_call_batch_late() under CONFIG_STATIC_CALL_SELFTEST.
- tracepoint: drop tp_batch_depth for non-nesting semantics matching
  static_key_batch, and add kernel-doc to tracepoint_batch_begin/end().
- tracing: filter no-ops/soft_mode in ftrace_event_batch_add() before
  queueing, and initialize __free(kfree) batch at declaration.
- selftests/ftrace: add event-batch-race.tc.
- Link to v1: https://lore.kernel.org/r/20261215-tracepoint-batch-v1-0-ba652060c3f6@gmail.com

---
Jim Cromie (6):
      x86/static_call: Add arch_static_call_transform_queue() and apply()
      static_call: Add static_call_batch API
      tracepoint: Add tracepoint_batch API
      tracing: Batch tracepoint updates across mass event enable/disable
      tracing: Batch tracepoint updates in ftrace_clear_events()
      selftests/ftrace: Add concurrent static_call and jump_label batch test

 arch/x86/include/asm/static_call.h                 |   2 +
 arch/x86/include/asm/text-patching.h               |  21 ++
 arch/x86/kernel/alternative.c                      |  87 ++++---
 arch/x86/kernel/static_call.c                      |  58 ++++-
 include/linux/static_call.h                        |  16 ++
 include/linux/tracepoint.h                         |   8 +
 kernel/static_call_inline.c                        | 240 ++++++++++++++++--
 kernel/trace/trace_events.c                        | 181 +++++++++++++-
 kernel/trace/trace_sched_switch.c                  |   4 +
 kernel/tracepoint.c                                | 267 +++++++++++++++++++--
 .../ftrace/test.d/event/event-batch-race.tc        |  78 ++++++
 11 files changed, 872 insertions(+), 90 deletions(-)
---
base-commit: 98b4d9a1ea9e39beb76bd86bf779ceb13e60d5d3
change-id: 20261204-tracepoint-batch-04354e079fc8

Best regards,
-- 
Jim Cromie <jim.cromie@gmail.com>


