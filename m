Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596181;
	b=gnqV2i5BNSc+aNTbV74LZG2kgsjIyk9rV6HxMF08LU+mVOEuVJsVG8VW57zRLpVmx7OS
	 mfebpp6vr1XfFfSEYzxo9wRAJXoXfhVsL3KBH5YHpzlkIxY+86eoEmTamYTQw7Xor8o76
	 BJq6YczKrnPCEn83h6jm2w5R6rz7LNTXJCexe+ZEmNhw1HTeDMtBLqhIRNR2NP3GYlHXR
	 mx4pF8L58fqjUuLHChyReDzcBYEYFL7ICE2TYpL2ugQPK33WlZaBSRmax9epu+glIsMW5
	 +UlHzfkjTAOrIGJoOCGtwxXFGcu1drrxNnjaEUWt28b2QadY9YDQ7zKs2ZBVx1b58EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596181;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+yntZbNtPVhKR08qECktwxwq5pZatnQmJlDRXVTbG/8=;
	b=5HgktLtL4G1CmuyRD3xvvg0KmxZQ1BDCBpw8yfVHZxD0glsHWgCJuwEmZQ7R5Dc49WeQ
	 0NvNvPzaylCg3Ou9fM5TFXQan1WAT9qKcFHTgUnrT3wcDcBXGgYE9fcPJ+nE1sA+JYDUw
	 sCiMV7AyfG4hXL4p2cTAi48PPhFnKbsxpUWpzl6ayZ5Y137LSXJARRxySbE4Lb2U4NApK
	 c7da0v98VC2vjDRU0W+ZBU5AaG57FgzCBh8rpdS/hlS5cGqjGK3C1sQRYuyq3sJBNYGDn
	 DwQKBKM22smBvMB7yrh56HNUfT7ELZSk1iB8CP8Cxo+3QQeB71DdfvcJdnu3LIFdF/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJhCdnjk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA989606A31F;
	Sun,  6 Dec 2026 22:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJhCdnjk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E978E1F0092B;
	Sun,  6 Dec 2026 22:29:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596181;
	bh=+yntZbNtPVhKR08qECktwxwq5pZatnQmJlDRXVTbG/8=;
	h=From:To:Cc:Subject:Date;
	b=GJhCdnjk2CxFppqQsJUOE/h0wlp9vOI+GRviBWyAC0RFzMdAwYX1n7prbQOZhpytq
	 ZNHlN81CKYhXgUXMxE3aic3e/0EIQiMtzTeILEPDPtxf20/nDnA4m9nvSCVQpprqES
	 Ri/qt4TyVI6MlfOtX4fnZl8DVJ0kp7OxHb00EFW2dJ+8S9Wmc4bxV+97ztdi7wAFsl
	 vdvBb8MJ3piitLBDzuybc0WOYvcM5seubpasTB+1ZV7km2fs9eM9PBLKTU8kr74gbU
	 PqLIwIQv4HvJXlUdXdFFQdJxGaiXquPf/77U0voiuFAKN9Izq9t2Em5xVSVdUvg9He
	 nxGGHUpdWRfbQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/4] tracing: Roll back event flags and soft/trigger-mode refs on register failure
Date: Mon, 07 Dec 2026 07:29:38 +0900
Message-ID: <20261206215935.55714-1-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hi,

This series fixes flag and reference-count leaks in the event enable and
trigger registration error paths when call->class->reg(call,
TRACE_REG_REGISTER, file) fails (for example with -ENOMEM, -EBUSY, -ENOENT,
or -ENOSPC), along with a missing release barrier when publishing
trace_buffered_event to remote CPUs.

Here is the previous version:
 https://lore.kernel.org/all/20261206142805.70891-1-mhiramat@kernel.org/

Changes in v3:
- Rebased on trace-v7.4-rc5.
- [3/4] Add a prerequisite patch publishing trace_buffered_event with
  smp_store_release() and READ_ONCE()/WRITE_ONCE() for weakly-ordered
  SMP architectures before deferring trace_buffered_event_enable().

Without these fixes, a failed soft-mode or trigger registration leaves
file->sm_ref, file->tm_ref, trace_buffered_event_ref, and event file
flags leaked, allowing a subsequent trigger registration to bypass
TRACE_REG_REGISTER via the refcount fast path and causing a
use-after-free on trace_event_file when the trace instance is later
removed.

This is required for wprobe series.

The series is split into four bisect-safe patches for clean stable
backports:
- [1/4] Clear EVENT_FILE_FL_RECORDED_CMD_BIT and
  EVENT_FILE_FL_RECORDED_TGID_BIT when TRACE_REG_REGISTER fails in
  __ftrace_event_enable_disable() (also affects non-soft-mode enables).
- [2/4] Check the return value of trace_event_trigger_enable_disable()
  in enable_eprobe() and roll back the eprobe trigger on failure.
- [3/4] Publish per_cpu(trace_buffered_event, cpu) with
  smp_store_release() and pair with READ_ONCE() / WRITE_ONCE() so remote
  CPUs never observe an unzeroed ring_buffer_event header.
- [4/4] Defer trace_buffered_event_enable() until after registration
  succeeds, roll back soft-mode and trigger-mode refcounts/flags on
  register failure, and update hist_trigger_enable() /
  event_hist_trigger_parse() and enable_eprobe() so they do not
  double-decrement tm_ref.

This series is based on trace-v7.4-rc5 (f19be31878d4).

Thank you,

Masami Hiramatsu (Google) (4):
  tracing: Clear RECORDED_CMD and RECORDED_TGID flags on register
    failure
  tracing/eprobe: Handle trace_event_trigger_enable_disable() failure in
    enable_eprobe()
  tracing: Publish trace_buffered_event with release barrier
  tracing: Roll back soft-mode and trigger-mode refs on register failure

 kernel/trace/trace.c                | 17 ++++++++++++-----
 kernel/trace/trace.h                |  4 ++--
 kernel/trace/trace_eprobe.c         | 14 +++++++++++++-
 kernel/trace/trace_events.c         | 26 ++++++++++++++++++--------
 kernel/trace/trace_events_hist.c    | 28 +++++++++++++++-------------
 kernel/trace/trace_events_trigger.c |  4 ++++
 6 files changed, 64 insertions(+), 29 deletions(-)


base-commit: f19be31878d4ad53a0ff709056a697109aec4bce
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

