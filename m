Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797452398;
	b=2D4N1GauoPv8TyP60r7kkBbRKXg601as5IPT4ooJW5Xrf7YkH5US0tNwgdELGXAWRTVg
	 XhudkUUR5FwFFQK9+A4xg98L62IApOGLtaO26hQ+gpyNCayzSmvhpsAYhbQSC38uw6y6v
	 y50tLL085cKrs7KOLdu/kZZNCZSZv3ZWVDNKAMLcKSvAVfWkTTY2aQht0VswHjyHWW/XC
	 JFtianYe+I8mDGGn32xVyvJoXgX07fJ9jNO6wjSUnonnQvpNCYL7e6Eo3hfUVAzuPwRVm
	 zYUXJczm8DKvvwU0/FYKoYPik3Td1KJkhDvD+0Ir7/m4m07gxL8mFqc0td7UQHLV4Lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452398;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=5YvTLc8+PmB2KVx9P8X/f7dk3VNVIdfmcewYgX4tbqA=;
	b=f6AJ3L685AeGs4IdtuODu1dqR6aTbPDig2HbwGv5r7PotjyWng+mgEX8WVC7aV1+BFST
	 osxNPEGLkd78TdXFYYGo3kgviIBBwVpnYorKznsCytx/sHCisO0NFiA/BCqVPJTR9ugYx
	 aiJNJmuLiyNS1Rebi7wUqDP2MHp3TdA5zm2nCks9EGcVhQyWUliuENPR9/GhLYEzFfTdP
	 OESdPZd7Il6kUaRylEjEPTvAIXmZtaI9gjSsuooPqDZ26LYBLWc7rfr9b3rLgZrYZcbeU
	 FbGv9A05IqioOR+8D+PnaBYEo8W757Wk/sNIQ9S+qfYusoQ3p0yjfrhMyIT5Px3N5fA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lvy/sDWV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5CDD606A685;
	Wed, 16 Dec 2026 20:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lvy/sDWV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797452398;
	b=3mc67vvR5zfhB5p6fg+Pu2+tcWfNYcRED+z2hGXjUge7Np+BE7tkSxcZr8wOPpvZUxyt
	 TWnMIXHtD0ROErBsmMlHXJ+TWcEAZYyLwPpIMSlkGugAnDD3wahoeyfO62EmAJ1m5qG/9
	 Dfc+PXxGuoBniOeU43WBjnnPprh3jVLPSE39ctunQgjVKjotDIDaDkbI8lG4UcwDDP3z2
	 4N0Je/VY5JEfp408vIZeRq64xcecyivD3ST+1cqHmvr4LVuZJKfVnh4REvJF5bMDQeHOf
	 ghRewKnjAAdwAVH3M828z3iB4CoWd059qyHkHuobYfJV2PeaWOLJXuF9OJfmLOTJ3Bw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797452398;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=5YvTLc8+PmB2KVx9P8X/f7dk3VNVIdfmcewYgX4tbqA=;
	b=FFPekEHdglJxfoLI0BbhDcQLlfoxnj+q7SlnKh589NK4ulEAgS4SbSWinLTXxRibUUqW
	 5NNnau7tBzQQnEDJm9ClFdDrVCue2kGzIdjnmMyS+i/9MZdxYG7+tQvqyXUmZLIuN7OCA
	 IRm7hYgg+Q0ZhJs8ulETu6J8OG9X1gC9OJTD/5/BKmT9Zpdq5sh0xwreU8pKcnqavHKmq
	 cojBiFjdDfx1q7VNuNZbt9pi8+o8oGwzsyyMWha1mMsRK3kAns5MszehagSF/YmiVBI2T
	 rDjpcc1Njqw9+d2rs6cDacTocjCfOhNMJSac4UAXac4E8+esqSMDrluVg+DG9xlKHBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 656D61F00936;
	Wed, 16 Dec 2026 20:19:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452398;
	bh=5YvTLc8+PmB2KVx9P8X/f7dk3VNVIdfmcewYgX4tbqA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=lvy/sDWVPixcRgMQljhITpOsidCyBR26Y5vfB68cQgVCL3swXPWlMhANhtp/ULiN7
	 IKGjb0rq8cbG+RE6KMIZ+GUbsG6Tzht0VO076FSNhKw0de2MbxbdDzDiXQf6A/RChg
	 47xx/OUaMsgKKrk2oREz6mOUjZKbMz9bv811dqtv2UiG/M7i5oCKs3f1pG+nmYQKlh
	 xhhwdPwZE1kpI6/4iVvTerGb6V1YXjrooA6gn2Wz9l7HOTmP7Oq9cyBc7l5UHL1DF5
	 xVNHKGpjMabW8dm/rxKnxSz8I8hUZeOMVTY0lIcLXT/lHESJ0G/ugfb6q315dnzoEi
	 HpSD3eo4KkKGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BE09A548C4;
	Wed, 16 Dec 2026 20:19:56 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Subject: [PATCH RFC v3 0/6] static_call, tracepoint, tracing: Batch
 multi-event tracepoint updates
Date: Wed, 16 Dec 2026 13:19:50 -0700
Message-Id: <20261216-tracepoint-batch-v3-0-ec68132b0a41@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4XOzUrEMBSG4VsJZz2R/DRp05UgeAFuxUV+TqcHp
 s2YxKIMvXeh40Jw4fb74OG9QcVCWGFkNyi4UaW8wsj0iUGc/XpGTglGBkooK5XoeCs+4jXT2nj
 wLc5cdNp0KHo3xQFODK4FJ/o8yFd4eX6Ct/tY8P2DKrWfJ/iKPOZloTYyN4QuOS/RO9QuYOhtS
 IMNU9+7iEFqtCKZpA9rptpy+TqSN3lg9zpp/tZtkgsevDVKWBH1ZB/Pi6fLQ8zLgW3qP0BxwaX
 VbgjGWhf9b2Df929dNeF/QgEAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797452396; l=8342;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=kqvy+Cr2aiTPr8zx7l+bPCJJn+chJIxIUhGvS6WjQsI=;
 b=08bzxQ8iYpUHKHCd6ebOUWVlIhNEbibXZbkp9etEsLdCD9PX7WRkJqudGueWS1VptrOUDYoNh
 mQQ8yFEDQOvBVDt1lsCdoGMmB8XpxY2ihHOUFD8ksHYAHILfTRNTLFa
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
   Ryzen 9 6900HX (CONFIG_LOCKDEP=y), plus 4-vCPU virtme-ng builds on
   RFC v3: ftrace (163/163 PASS, 0 FAIL), lockdep (PROVE_LOCKING=y +
   CALL_THUNKS=y + STATIC_CALL_SELFTEST=y, 89/89 PASS, 0 lockdep/WARN/
   BUG splats), and KASAN (0 warnings).

2. AI coding assistants (Gemini CLI / Antigravity) assisted with
   implementing the static_call_batch and tracepoint_batch plumbing,
   commit splitting, and verification; all code and commit messages
   were reviewed and tested by the author.

[1] https://lore.kernel.org/r/20261212-jump-batch-261128-v6-0-3c6a1664e80e@gmail.com

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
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
Jim Cromie (6):
      x86/static_call: Add arch_static_call_transform_queue() and apply()
      static_call: Add static_call_batch API
      tracepoint: Add tracepoint_batch API
      tracing: Batch tracepoint updates across mass event enable/disable
      tracing: Batch tracepoint updates in ftrace_clear_events()
      selftests/ftrace: Add concurrent static_call and jump_label batch test

 arch/x86/include/asm/static_call.h                 |   4 +
 arch/x86/include/asm/text-patching.h               |  27 +++
 arch/x86/kernel/alternative.c                      | 176 ++++++++------
 arch/x86/kernel/static_call.c                      |  82 ++++++-
 include/linux/static_call.h                        |  15 ++
 include/linux/tracepoint.h                         |   8 +
 kernel/static_call_inline.c                        | 245 +++++++++++++++++--
 kernel/trace/trace_events.c                        | 181 +++++++++++++-
 kernel/trace/trace_sched_switch.c                  |   4 +
 kernel/tracepoint.c                                | 267 +++++++++++++++++++--
 .../ftrace/test.d/event/event-batch-race.tc        |  91 +++++++
 11 files changed, 979 insertions(+), 121 deletions(-)
---
base-commit: 98b4d9a1ea9e39beb76bd86bf779ceb13e60d5d3
change-id: 20261204-tracepoint-batch-04354e079fc8

Best regards,
-- 
Jim Cromie <jim.cromie@gmail.com>


