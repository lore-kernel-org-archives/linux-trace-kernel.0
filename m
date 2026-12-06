Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796559739;
	b=gJ+6YhIB0jf2S1FqooeF6sdpsUdTdmGz6712TlOTDucr/eNhy3LH2shOrujf4BGIelVS
	 jsHhu9CQt8kLAmwTH4pQqQ/+CEEv7R1N6eCoJSABbnVL3HLS4NvSjsJj5BuM1ON+kTpAA
	 iwCO/9NGBzCTcF8rmiy41Fw1WBHUwrjjT/NGvtDlivZJnjlqq5CwZ1odpfvlTqAx1X3uS
	 BmdsjCYcP4DM1XovCBC7zJsiYQ8Os3aWte2bndP8NeJuvebm7l2dACD0Z2Fo/RSYkTOgG
	 uaCuR2Bw3RUofCXaEfr4YJfqYr/bGpSlDZvrVeSgDWQomY7vBPVjW8cx9x0MgYzB2Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559739;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3VYzoUq9yvcmASA4ZzTMe+yInKkmVX3xiUWcvAaQ3pA=;
	b=RjR1sk7dj8Ru2wh0IchTS4beYkC90RZuR2RYPOXNs55MP2ox09fLBcB5k9AuLoj47hrR
	 DT1KQ0qsrSZ00CcOtueuERz3aCLTKt8ShyGNwZGyjJCoHabRIQivpGgBdli14aZSl+2Fa
	 r6WJsBZbbxJoaF0BqwXaq7J/DZ7DGFPgzHFGHQL129QyzhLb+fPluh20CooXuyRvc+kmB
	 5tHYtnmUaB7F3z3qFC0aCuDcJZQR/K1sjgpZAZKdqJwVQgAOAlY7UNDtqm2KLISX95KiS
	 lJYSV+JHqOql8JvAQAgPWgTp0YbX8NTyia+D3tIOtLZ+FB4szS0/OlK9TswJEJSQCRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHdWZAXN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F637606A31F;
	Sun,  6 Dec 2026 12:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHdWZAXN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 278A61F0092B;
	Sun,  6 Dec 2026 12:22:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796559738;
	bh=3VYzoUq9yvcmASA4ZzTMe+yInKkmVX3xiUWcvAaQ3pA=;
	h=From:To:Cc:Subject:Date;
	b=fHdWZAXNC6xvgbV+iT8LTnup8rnzohoglc/0sQEzGFENFaZAvUU5pyVk+3KUywP+v
	 /gvQKBgZs5iq+khaC6IH2+Dkk7t5dyWNnpbww3lQpM4I+Cf2CLyvHsJShqiRzqMczz
	 MTYc16480EbOKAWKPEMaShyjCBD2iWfllxOOc4WA37tvrVd2DNPRmRx/Be1mMbx5vX
	 fyb/shuW5+LCVIxDK95wi83Zg19HzE4+P9ip8AIogWLGOzn0/qsETUwotwPJ0POSgy
	 /5erOaW4ItWUodQW6fLPZ0vJRdXuZiykdnYcF1NfdqdZ/IpS1zga7rTgkfPGxaF3Ba
	 /qSCkVI306Z0g==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <tom.zanussi@linux.intel.com>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] tracing: Roll back event flags and soft/trigger-mode refs on register failure
Date: Sun, 06 Dec 2026 21:22:15 +0900
Message-ID: <20261206115150.61594-1-mhiramat@kernel.org>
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

This 3-patch series fixes flag and reference-count leaks in the event
enable and trigger registration error paths when
call->class->reg(call, TRACE_REG_REGISTER, file) fails (for example
with -ENOMEM, -EBUSY, -ENOENT, or -ENOSPC).

Without these fixes, a failed soft-mode or trigger registration leaves
file->sm_ref, file->tm_ref, trace_buffered_event_ref, and event file
flags leaked, allowing a subsequent trigger registration to bypass
TRACE_REG_REGISTER via the refcount fast path and causing a
use-after-free on trace_event_file when the trace instance is later
removed.

The series is split into three bisect-safe patches for clean stable
backports:
- [1/3] Clear EVENT_FILE_FL_RECORDED_CMD_BIT and
  EVENT_FILE_FL_RECORDED_TGID_BIT when TRACE_REG_REGISTER fails in
  __ftrace_event_enable_disable() (also affects non-soft-mode enables).
- [2/3] Check the return value of trace_event_trigger_enable_disable()
  in enable_eprobe() and roll back the eprobe trigger on failure.
- [3/3] Roll back soft-mode and trigger-mode refcounts/flags on
  register failure in __ftrace_event_enable_disable() and
  trace_event_trigger_enable_disable(), atomically updating
  hist_trigger_enable() / event_hist_trigger_parse() so they do not
  double-decrement tm_ref (since commit 92383cef6679 previously relied
  on hist_unregister_trigger() to pair the leaked refs).

This series is based on linux-trace/trace/fixes (a6a40ab36abb).

Thank you,

Masami Hiramatsu (Google) (3):
  tracing: Clear RECORDED_CMD and RECORDED_TGID flags on register
    failure
  tracing/eprobe: Handle trace_event_trigger_enable_disable() failure in
    enable_eprobe()
  tracing: Roll back soft-mode and trigger-mode refs on register failure

 kernel/trace/trace_eprobe.c         | 14 +++++++++++++-
 kernel/trace/trace_events.c         | 16 ++++++++++++++--
 kernel/trace/trace_events_hist.c    | 28 +++++++++++++++-------------
 kernel/trace/trace_events_trigger.c |  4 ++++
 4 files changed, 46 insertions(+), 16 deletions(-)


base-commit: a6a40ab36abb91e698b08cc7a0d3dc9455fcfaf4
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

