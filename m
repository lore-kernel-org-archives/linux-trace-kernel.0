Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797617066;
	b=1XFB6faS26acFh5634AmCd69cE5cwBxF0M20WECxghFMvmGvrTY3jSq96q4PF2ge062J
	 vBpGML8qJ/84r1v/DRFUWgVaalRFWXZ5K5BaI+MZBwUKoIuIhGGo2AN2jdfdFft1deQ+p
	 rQ5KIBDAdRoHp3wbdDGdOXhgWaojGaAv6VmaFPIlRVQ/H25y8linmrpCxC6JQaX3dkU6R
	 sziualwSrPOhFCQsrRHN3bgB59QrAZsIQu9kIyujvxsaOzw5oN3+avtcdOH2bd/M1sa8g
	 myMoea016CMrHllJjowqdLs9C/BOiOcsHfRntlJvdNwLpeAVrjycfKjdrTwj8vhYeCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617066;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ifAsY983zalWvM1RRAWjSG3lcLQ+lz0Kzi1D73KhPLo=;
	b=WaxfmvHeF0pI4SIO9enqdHpGLTXbhVzKHrwHdXjuIdcUtyHQ/nI7c3ju7Ln7oZkI9MnA
	 NFqXo3i4hMyOeAOCZ1jIX61Kv4b2Om/KQRhJ3wSpQ5nkdO1UL5a/rTgv7lrfia7+fSFFk
	 zdv9ad3VLf5FFCLXaIcCTAt3ZYeK+kWwoexvnbdihiDrqMOAqBxFJ5HnaCw7Mo3S/xH33
	 Gd3pH/GR2wzK+v4U9DfVZLW4U2Zi1SaGDcFA2LJipvlSR/A1IxacH6JRRqhNtk0Zvz4hc
	 ggHPFHsS7EtNreet3JvaLSd+uvoKs4QwftpvH7QyabkUaQztMbiYOqxuX9RI/I7gzSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiysvIUe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E40B1606A32D;
	Fri, 18 Dec 2026 18:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiysvIUe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797617065;
	b=ar/r9/D9a6gfZuyn2/xA9lUiB4/VyS9nbkKUQrx2JhLzZNEL+kCd/UGVj0pMTz9JtuKu
	 hhYkkkr9lTa3BUjC1NBKXqJ8j7dGO2SIFxi2JwzNPRkqJwnbNhSQ230sFqdaBX+SIk3w3
	 q8Yb6mKOor6baVFxHEOw8+/R+wNshAhmnFtYLWbBRcKJRPclPRsL9RcQLfDCF3t/doVC7
	 TNK4IlO5H9DqM9EnTI9vOHZIiS8OVjv6WAWPtigUZGemMxqKgnnncrEm2OlgGE7M4+m5w
	 8FtdsAC+YNTIe/GfHgSflQfWfklxJr7ikTHnXUtGVPIYRF8cJs9l+nmaJVsyU4Lbijg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797617065;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ifAsY983zalWvM1RRAWjSG3lcLQ+lz0Kzi1D73KhPLo=;
	b=huYACyBk0JDgBdkcg/jOs3AdKHGuNEPxrm82L6wEGi3OZyLnM6UFQGbq7u8BEn97NbdL
	 DSJyRWzc+D5kOGhi3gMmFwxhnyGRay7T8s3P1LEl55v682YgTn153S06wtsmlxm9fK5EM
	 pXO3uJEwacjZe2lzSSUR4JkaqRYDTJGEHTr+Jn2QeJ4bM3CXRiq0h0HGDz0cAaD8UkC7S
	 e8KqhRxH/bUNSKsAFVYgLq0Klu5Q1qb2DHUPBCRS/zsJ6d+d5s0Tnxe2tQD/RHzYWNCBf
	 s1BqKUPikVxp94Y+0FRQpRKkgxuXbyOMDrpR/tO30jNvN6MqoVy1alv0F5w2ZHrr7GQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9BD131F000D9;
	Fri, 18 Dec 2026 18:04:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617065;
	bh=ifAsY983zalWvM1RRAWjSG3lcLQ+lz0Kzi1D73KhPLo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=FiysvIUex7hQaHXRDF8zqPZKPyZnlSTR8HEkNoPV5JK8PiSpsLWiis7jlFxOgW525
	 oqFLfCaO3l54WuzYMl3lpyTQjYpSIz8fUOvxXyudqir7MW0zU9hAK6atYlOno2YsCP
	 CCv58xcykAeYQh9hyBtLvUcn2BKCON6WY8ClbG0POcPLq00pO2j79bZt/xpQyKBQ6J
	 yAD0EtImhn+DSk9c/PBZYiAzr/TkKmJhk58wxRd1iIenmomX/pSWCYwJWBySX2X7hm
	 UuFdjG0OL8QdSIQCOeg69BUwQJXXWHYcu78i+OnJZyAL1/tBkUDxRdEFP7/pdkw6E4
	 9sek+k84oMdow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ED3D35543A;
	Fri, 18 Dec 2026 18:04:23 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Subject: [PATCH v4 0/7] static_call, tracepoint, tracing: Batch multi-event
 tracepoint updates
Date: Fri, 18 Dec 2026 11:04:21 -0700
Message-Id: <20261218-tracepoint-batch-v4-0-332f72c47853@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4XOy07DMBCF4VexZl2j8SWTOCveA7GwnUljiTStb
 SJQlXdHJJsKkFies/j036FwTlygF3fIvKaSlgv0wp4ExMlfzizTAL0AjZqURitr9pGvS7pUGXy
 Nk0RrGsvYujF2cBJwzTymj518eT125tt7KqkeJwRfWMZlnlPtheuCHZxX7B0bFzi0FIaOwti2L
 nJQhgmHZjDwbU2p1CV/7rWr2rEjTDW/w1YlUQZPjUbCaEZ6Ps8+vT3FZd6xVf8HaIlSkXFdaIh
 c9D8B8wjQH4CRKDlSp4wO6K16BLZt+wJ2ZBeVfgEAAA==
X-Change-ID: 20261204-tracepoint-batch-04354e079fc8
To: Peter Zijlstra <peterz@infradead.org>, 
 Josh Poimboeuf <jpoimboe@kernel.org>, Jason Baron <jbaron@akamai.com>, 
 Alice Ryhl <aliceryhl@google.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Ard Biesheuvel <ardb@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797617063; l=10590;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=BXoDOI8IZL4yfV/oYjW17U8fljq6yUesHadIGyPQJkM=;
 b=SBu3gPAaQ0vn5DF0XCZDrBUf+d6LdeKhcF40f2FpI7VMkV/QNpGdd5tE05ttzXVGf/l5yczy1
 NRfD1gZgnvbCcS24Q+xyff+fh7fRZ19w0wnOBLcbyANrJMC+85FxpwK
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

Based on tip/locking/core (98b4d9a1ea9e, which carries the v6 jump_label
batching series [1]), reusing x86's sorted smp_text_poke_batch_finish()
and static_key_batch, this series adds batching across all three layers
of the tracepoint stack:

1. jump_label (1/7): Hold text_mutex under jump_label_mutex across
   static_key_batch and jump_label_batch_lock() when
   HAVE_JUMP_LABEL_BATCH is enabled, and assert text_mutex held in x86
   and riscv arch_jump_label_transform_queue() (and x86 apply()) so the shared
   text_poke_array remains exclusively owned across a batch.

2. x86/static_call (2/7): Define HAVE_STATIC_CALL_BATCH and add
   arch_static_call_transform_queue() / _apply() on the shared
   text_poke_array, adding smp_text_poke_batch_queued() and asserting
   text_mutex held across queue and apply calls.

3. static_call (3/7): Add non-nesting static_call_batch_begin/end(),
   DEFINE_LOCK_GUARD_0(static_call_batch, ...), and internal
   static_call_batch_lock/unlock() under cpus_read_lock(),
   static_call_mutex, and text_mutex (when HAVE_STATIC_CALL_BATCH is
   enabled). Flush early on same-key revisits (A -> B -> A) and convert
   __static_call_update(), static_call_init(), and
   static_call_module_notify() to batching.

4. tracepoint (4/7): Add non-nesting tracepoint_batch_begin/end() and
   DEFINE_LOCK_GUARD_0(tracepoint_batch, ...) under tracepoints_mutex.
   Stage up to 256 TP_FUNC_{0,1,2} transitions, flushing early on
   direction change, duplicate tracepoint revisit, or queue full, and
   run one tp_rcu_cond_sync() plus ordered static_call_batch and
   static_key_batch phases per flush.

5. tracing (5/7): Batch tracing_sched_{register,unregister}() with
   tracepoint_batch and collect matching trace_event_reg() files in
   256-entry chunks inside __ftrace_set_clr_event_nolock(), keeping
   cmdline/tgid refcounts and non-tracepoint callbacks outside
   tracepoints_mutex to preserve existing lock ordering.

6. tracing (6/7): Extract ftrace_event_batch_add() (filtering no-ops
   and soft_mode entries before queueing) and batch
   ftrace_clear_events() (triggered on O_TRUNC of set_event, e.g.
   "echo > set_event").

7. selftests/ftrace (7/7): Add event-batch-race.tc stressing concurrent
   static_call (set_event + function_graph) and jump_label
   (dynamic_debug) batching.

Verification & Tooling Disclosure:

1. Tested bare-metal on 24-CPU Ryzen 9 3900X (LOCKDEP=n) and 16-CPU
   Ryzen 9 6900HX (CONFIG_LOCKDEP=y) on v3; on v4 (4-vCPU
   virtme-ng), verified lockdep (PROVE_LOCKING=y + CALL_THUNKS=y +
   STATIC_CALL_SELFTEST=y, full ftracetest 89/89 PASS, 0 lockdep/WARN/
   BUG splats) and b0-ftrace (full ftracetest ~180 PASS, 0 FAIL,
   2 expected XFAILs, 0 warnings).

2. AI coding assistants (Gemini CLI / Antigravity) assisted with
   implementing the static_call_batch and tracepoint_batch plumbing,
   commit splitting, and verification; all code and commit messages
   were reviewed and tested by the author.

[1] https://lore.kernel.org/r/20261212-jump-batch-261128-v6-0-3c6a1664e80e@gmail.com

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
Changes in v4:
- Drop RFC prefix now that jump-batch is in tip/locking/core and
  single text_poke_array alignment is resolved.
- Implement Peter Zijlstra's single text_poke_array preference:
  drop sc_poke_array and smp_text_poke_array_*() duplication in
  jump_label, x86/static_call, and static_call, serializing the shared
  text_poke_array by holding text_mutex across both static_key_batch
  and static_call_batch.
- x86/static_call: guard arch_static_call_transform_{queue,apply}()
  under #ifdef HAVE_STATIC_CALL_BATCH for CONFIG_X86_32 builds.
- static_call: document static_call_batch_begin/end() locking rules;
  add WARN_ONCE() on non-init !kernel_text_address() sites in
  __static_call_init(); check test_sc_fill_sum() after overflow batch
  and fix stale selftest comments.
- tracing: capture tr->trace_flags booleans before enabling in
  ftrace_event_enable_disable_batch() to avoid stale RECORDED_CMD/TGID
  rollback underflows; use explicit tracepoint_batch_begin/end() around
  goto error paths in tracing_sched_register().
- selftests/ftrace: trap INT/TERM/HUP to exit 1 instead of returning
  from cleanup(); select dynamic_debug prefix dynamically and preserve
  file:lineno excluding class: entries; race set_event (*:*) alongside
  function_graph and verify set_event non-empty before clear; enable
  CONFIG_DYNAMIC_DEBUG=y in tools/testing/selftests/ftrace/config.
- Link to v3: https://lore.kernel.org/r/20261216-tracepoint-batch-v3-0-ec68132b0a41@gmail.com

Changes in v3:
- x86/static_call: keep text_mutex held across
  arch_static_call_transform_queue() (fixes callthunks_translate_call_dest()
  and text_gen_insn() static-buffer race); parameterize active_poke_array
  in smp_text_poke_array_finish() so sc_poke_array flushes without
  touching text_poke_array; elide memcmp() no-ops unless already queued
  in sc_poke_array; guard HAVE_STATIC_CALL_BATCH on
  CONFIG_HAVE_STATIC_CALL_INLINE and add API locking kernel-docs.
- static_call: move static_call_pokes_queued check into
  static_call_queue_key() (fixes !HAVE_STATIC_CALL_BATCH builds such as
  PPC32) and append key before checking batch limit; skip
  !kernel_text_address() sites in __static_call_init() post-boot.
- tracing: use test_bit(EVENT_FILE_FL_ENABLED_BIT, &file->flags) in
  ftrace_event_batch_add() to avoid KCSAN unmarked read.
- selftests/ftrace: hardened event-batch-race.tc against CONFIG_ACPI=n
  false passes, host +p state clobbering, and signal/cleanup leaks.
- Link to v2: https://lore.kernel.org/r/20261215-tracepoint-batch-v2-0-16398b5669ca@gmail.com

Changes in v2:
- x86/static_call: skip live-text memcmp() in batch mode and isolate
  static_call into its own sc_poke_array via
  smp_text_poke_array_{try_add,finish}() to avoid text_poke_array races
  with jump_label and kgdb.
- static_call: move static_call_queue_key() after all
  static_call_transform_queue() calls to prevent mid-key overflow from
  evicting key; drop batch_depth in favor of non-nesting
  static_call_batch_begin/end() and static_call_batch_lock/unlock();
  add test_static_call_batch_late() under CONFIG_STATIC_CALL_SELFTEST
  (reproduced the v1 mid-key overflow+revert bug: 138 vs 120; passes
  since v2).
- tracepoint: drop tp_batch_depth for non-nesting semantics matching
  static_key_batch, and add kernel-doc to tracepoint_batch_begin/end().
- tracing: filter no-ops/soft_mode in ftrace_event_batch_add() before
  queueing, and initialize __free(kfree) batch at declaration.
- selftests/ftrace: added event-batch-race.tc to catch the
  text_poke_array race flagged by sashiko on v1.
- Link to v1: https://lore.kernel.org/r/20261215-tracepoint-batch-v1-0-ba652060c3f6@gmail.com

---
Jim Cromie (7):
      jump_label: Hold text_mutex across static_key_batch
      x86/static_call: Add arch_static_call_transform_queue() and apply()
      static_call: Add static_call_batch API
      tracepoint: Add tracepoint_batch API
      tracing: Batch tracepoint updates across mass event enable/disable
      tracing: Batch tracepoint updates in ftrace_clear_events()
      selftests/ftrace: Add concurrent static_call and jump_label batch test

 arch/riscv/kernel/jump_label.c                     |   3 +-
 arch/x86/include/asm/static_call.h                 |   4 +
 arch/x86/include/asm/text-patching.h               |   1 +
 arch/x86/kernel/alternative.c                      |  16 ++
 arch/x86/kernel/jump_label.c                       |  19 +-
 arch/x86/kernel/static_call.c                      |  74 ++++-
 include/linux/static_call.h                        |  15 +
 include/linux/tracepoint.h                         |   8 +
 kernel/jump_label.c                                |  38 ++-
 kernel/static_call_inline.c                        | 303 +++++++++++++++++++--
 kernel/trace/trace_events.c                        | 185 ++++++++++++-
 kernel/trace/trace_sched_switch.c                  |  10 +-
 kernel/tracepoint.c                                | 267 ++++++++++++++++--
 tools/testing/selftests/ftrace/config              |   1 +
 .../ftrace/test.d/event/event-batch-race.tc        | 113 ++++++++
 15 files changed, 983 insertions(+), 74 deletions(-)
---
base-commit: 98b4d9a1ea9e39beb76bd86bf779ceb13e60d5d3
change-id: 20261204-tracepoint-batch-04354e079fc8

Best regards,
-- 
Jim Cromie <jim.cromie@gmail.com>


