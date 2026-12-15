Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797348123;
	b=D1QWUkMSun5h3vmWXNhSoEHGBW9EpEe1AOXmyFKjQowNT3AhS0a/S38C/zz1RF52C7fg
	 dJX6fA8ak3V+Ahl+j8cXU4MlmemPnJnbykb9HG93zp+OSSA8PbRSLFEsui5+66P19WY3x
	 EeWYohn/D0mHEpJIW0cQYBw6fRRJAATchzw/8+TRHsKKf0wWkKufkPvFqkaioVeiesHBQ
	 2DLEaqBCa4PdFeDTVmawkpbgtGFtMjKRqdWt/anGGWoFEHfoKuQRxEzxJO1MWpCeSdllV
	 5S0S62DXaWYQ7W567zoa4U/QppS7tWja9EoSPI4zk7dTVS4bdAo4qBezlsRS7zeHIgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348123;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=DvIjcs/koNNb0j5Gn3vS+8ZXIPnqwrAvi5oeKvejrKI=;
	b=FqSsnY3s8YCvAY1XQBRXuStgGtLBhlaNLiWaI61l1/3oAjWosvK4ruobHTJYQ/r8X6Ht
	 C7bFjY5geyX4ruwBqzoTxT3jDSsFy8eNYA+7lkaUBpWjf3ikc428IbLqBy/WxGfY8vETV
	 xMqgth+Ax535foCfSClAhH5IifNiqxA/SP4yXGi+YldN15juWHwy3HqmMPtAZQ26y5D5c
	 Y27YkZHs3vtONidGEsSxdC8FFEHw0AtRW2WS2QDgXob3ueoT2KAUx2Xykwyfd2imt8C7V
	 LgJVcTy8TgnNdm5qRvicnVUHGQWH6ceqktv3BUVektfg6tzfJ8+GqAF4zawHiXUTkOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkRbTN53;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A3F606A31D;
	Tue, 15 Dec 2026 15:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkRbTN53
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797348122;
	b=0YgCPgoPVpGYdvkv99jUy1CtMEIoB5WIpevTNZoTCAWbY2V9BcRA2ZZ8f3fCzAYz0IuE
	 1MyqidqoyfdoR/G/OiUUK2z1BZ9lppL+QAQ3QTcd63NJ4uOic9YNoFUvFhS7+EumgoNdu
	 VXK0cuYFjlDLncKFbHsFCMDfwq9MF2EWqrAyi1CeyspxzkvKYtu3X75SX/fHoiaLPNhYK
	 dPJAt0ymksDmXQ15R7d1kxm978UQKSnShTOYK7FJ0ks+8pxBjdHKfZqM7XFfxWevTCych
	 RtDl1N8M8uhu3O2YMdw8VrPOGx+yeEiey5dekHMi3VsWEiuqGwId8I9oLaNzwCnk1IQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797348122;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=DvIjcs/koNNb0j5Gn3vS+8ZXIPnqwrAvi5oeKvejrKI=;
	b=q9tGvTL5WtBntJpGfaNBdLB3rOWK13qbp1Ni6AOd0iRRg6FwVVOKg9SQaOOgVji5ptwX
	 1FBYCbDeuv1VSLtPBlcc9e7zRk9a+fFaU+BzH2QM/S4ShxwfJ3vTVvjAia2L51n0X4t+3
	 2b59oRjJ+UF4IJuw4i+ANlSkCgjl0JOQ6KLjvJvgZResOB2fQzIxBzc3Qdu9uHwHuGerj
	 ukIDdC6tvTdRLejvDJXKnIaG+r4tH9rFCrXCCmbYOLxyC1C7gZcwmInw7uek9xX7p6DhV
	 GYpiDim4roBsahYpEyghYibggWHBPgiptyufnvv7MhBoVRwhd1ZluM3VVDU3LtupItw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EF8081F01565;
	Tue, 15 Dec 2026 15:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348122;
	bh=DvIjcs/koNNb0j5Gn3vS+8ZXIPnqwrAvi5oeKvejrKI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=RkRbTN53p/7Wl8jfOd3mxe7gP0KaCkvSHyjaLb5YF0r2fx8w/3330u/Mr3TSqECrt
	 L3C70+c6K5Y/gldTzg5DOIXJpa7YuaogmFHdClbKNdwGfzavTsE7g7PcZf+BcIDUop
	 9aYH/JFIgph50CXtLH3DU5KFGlWd8J30C7I6FNDb5764Gcq2l62DiF+pyerMclYJCY
	 7s/EHCmVJ/6ZMtG/r4Ty5tY/pJDUl2FFjaK7hZR73ipb6BB6XwBR9IFat0DZHbpfe+
	 xxYFxhcIJ0XL7wpZjp12UW5sBFT0Vu2tWmxY8uFErN+Cf+8HwTpfIz7Cqdrj57hsnx
	 DQpAor3nQk33g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7FA335422F;
	Tue, 15 Dec 2026 15:22:01 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Subject: [PATCH RFC 0/5] static_call, tracepoint, tracing: Batch
 multi-event tracepoint updates
Date: Tue, 15 Dec 2026 08:21:57 -0700
Message-Id: <20261215-tracepoint-batch-v1-0-ba652060c3f6@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/y3MTQrCMBBA4auEWTeQNGnSdCt4ALfSRX6mdha2N
 YkilN5dULfvg7dDwUxYYGA7ZHxRoXWBgcmGQZz9ckNOCQYGrWiNbIXmNfuI20pL5cHXOHOhVad
 RWDfFHhoGW8aJ3t/lFS7nE4y/mPHxpEL1L8EX5HG936kOzPVBJ+cleofKBQzWhNSbMFnrIgap0
 IjUJQXjcXwAclcYzrMAAAA=
X-Change-ID: 20261204-tracepoint-batch-04354e079fc8
To: Peter Zijlstra <peterz@infradead.org>, 
 Josh Poimboeuf <jpoimboe@kernel.org>, Jason Baron <jbaron@akamai.com>, 
 Alice Ryhl <aliceryhl@google.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Ard Biesheuvel <ardb@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797348121; l=5980;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=Zj2zq5xIzNHZ2bk8pplcLjQbxmrx6lyf1LPiTdBreL8=;
 b=dB9XKmdZ4DxSJJWapDJ/pcaW7JN0OEst1SnMJTKrjlK7FmOv/jsp53MrMNjkkxtzupDBycVAi
 TmaT4sk9SJOBq9Ttw4GDwbupor5wByZB6kkAswUQmrH7WyZNdeDTXVw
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
batching series [1]), reusing x86's sorted text_poke_array /
smp_text_poke_batch_try_add() and static_key_batch, this series adds
batching across all three layers of the tracepoint stack:

1. x86/static_call (1/5): Define HAVE_STATIC_CALL_BATCH and add
   arch_static_call_transform_queue() / _apply() backed by
   smp_text_poke_batch_try_add(), falling back to synchronous updates
   during SYSTEM_BOOTING.

2. static_call (2/5): Add static_call_batch_begin/end() and
   DEFINE_LOCK_GUARD_0(static_call_batch, ...) with batch_owner and
   batch_depth under cpus_read_lock() and static_call_mutex. Flush early
   on same-key revisits (A -> B -> A) and convert __static_call_update(),
   static_call_init(), and static_call_module_notify() to the guard.

3. tracepoint (3/5): Add tracepoint_batch_begin/end() and
   DEFINE_LOCK_GUARD_0(tracepoint_batch, ...) under tracepoints_mutex.
   Stage up to 256 TP_FUNC_{0,1,2} transitions, flushing early on
   direction change, duplicate tracepoint revisit, or queue full, and
   run one tp_rcu_cond_sync() plus ordered static_call_batch and
   static_key_batch phases per flush.

4. tracing (4/5): Wrap tracing_sched_{register,unregister}() in
   guard(tracepoint_batch)() and collect matching trace_event_reg()
   files in 256-entry chunks inside __ftrace_set_clr_event_nolock(),
   keeping cmdline/tgid refcounts and non-tracepoint callbacks outside
   tracepoints_mutex to preserve existing lock ordering.

5. tracing (5/5): Extract ftrace_event_batch_add() and batch
   ftrace_clear_events() (triggered on O_TRUNC of set_event, e.g.
   "echo > set_event").

Verification & Tooling Disclosure:

1. Tested bare-metal on 24-CPU Ryzen 9 3900X (LOCKDEP=n) and 16-CPU
   Ryzen 9 6900HX (CONFIG_LOCKDEP=y), plus 4-vCPU virtme-ng ftracetests
   (130/145 PASS, 0 FAIL, 0 lockdep/WARN/BUG messages in dmesg).

2. AI coding assistants (Gemini CLI / Antigravity) assisted with
   implementing the static_call_batch and tracepoint_batch plumbing,
   commit splitting, and verification; all code and commit messages
   were reviewed and tested by the author.

[1] https://lore.kernel.org/r/20261212-jump-batch-261128-v6-0-3c6a1664e80e@gmail.com

To: Peter Zijlstra <peterz@infradead.org>
To: Josh Poimboeuf <jpoimboe@kernel.org>
To: Jason Baron <jbaron@akamai.com>
To: Alice Ryhl <aliceryhl@google.com>
To: Steven Rostedt <rostedt@goodmis.org>
To: Ard Biesheuvel <ardb@kernel.org>
To: Thomas Gleixner <tglx@kernel.org>
To: Ingo Molnar <mingo@redhat.com>
To: Borislav Petkov <bp@alien8.de>
To: Dave Hansen <dave.hansen@linux.intel.com>
To: x86@kernel.org
To: H. Peter Anvin <hpa@zytor.com>
To: Masami Hiramatsu <mhiramat@kernel.org>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-kernel@vger.kernel.org
Cc: linux-trace-kernel@vger.kernel.org

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
Jim Cromie (5):
      x86/static_call: Add arch_static_call_transform_queue() and apply()
      static_call: Add static_call_batch API
      tracepoint: Add tracepoint_batch API
      tracing: Batch tracepoint updates across mass event enable/disable
      tracing: Batch tracepoint updates in ftrace_clear_events()

 arch/x86/include/asm/static_call.h |   2 +
 arch/x86/kernel/static_call.c      |  56 ++++++--
 include/linux/static_call.h        |  16 +++
 include/linux/tracepoint.h         |   8 ++
 kernel/static_call_inline.c        | 150 ++++++++++++++++++----
 kernel/trace/trace_events.c        | 167 +++++++++++++++++++++++-
 kernel/trace/trace_sched_switch.c  |   4 +
 kernel/tracepoint.c                | 256 ++++++++++++++++++++++++++++++++++---
 8 files changed, 605 insertions(+), 54 deletions(-)
---
base-commit: 98b4d9a1ea9e39beb76bd86bf779ceb13e60d5d3
change-id: 20261204-tracepoint-batch-04354e079fc8

Best regards,
-- 
Jim Cromie <jim.cromie@gmail.com>


