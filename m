Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796567497;
	b=XYe/Sp8g+0+hOOtWdiq3agWkhBj0PGU7xBlmxNPvyjeGfaYjWALl/wc0LlNkfj8wYfUg
	 Qe9VS7BCdTF8csg9HdrXjjNNUb1Wzi6xpQOIc+dLz61X1qE8Im7w7pmGcz1nFZ79CBRAq
	 PAGSQHSo0I68qAy2nTI4ZhyGuQT0NOEWG6eBsJCELJha0v4pFbkfZd1dAfTHKf4JIFv0S
	 wEnye9Pki4D098NXoYIWhBQorDDphiXzelJRTMSBrz0g9cXcj0RrTAhkc9xQ9jju4TmpE
	 BDHWlWpTvWU6C2lFLc+s5onZcx1PxjU3m1wnZ/of3oi7alaVuz9YrGO6IMo3A0wLjRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567497;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xWldz81qiVj0ApQeY032xdhg8fqYfT7lbwnCT1uR63k=;
	b=pgSEi7j+JBom7nT9TereGwDXilbeEWdnTyfWaDfGAwjVsNJMps3KSBEDdymunLXVdg+l
	 gO6SbJbfUxHFXs07FsrnnyvBKpkfGcEaOxqb5ayv2rNyC7DnVUbusojAaT+L5uxA3HD1a
	 ypRYktyqJ528VCMErtIpBxKdITmV2jKHXPhWuVbtcL46vKw1Fm4OgZbS0sxNVNbBLv/Ar
	 miQmz8Zs6jYRWklmD4k01+gY9xtR3hoatK9B/jGcdq0jXClIVKSTFWFlO9AEvYLQk8NtT
	 mZlSDCChOkOhMRbM1dW1/EqY9EA/mlRTUVUOoL3j5pMzjSFxnXQuCoHkC1lAp1wzT1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQ89SbIb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE96606A31F;
	Sun,  6 Dec 2026 14:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQ89SbIb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6C4F1F0093B;
	Sun,  6 Dec 2026 14:31:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796567497;
	bh=xWldz81qiVj0ApQeY032xdhg8fqYfT7lbwnCT1uR63k=;
	h=From:To:Cc:Subject:Date;
	b=lQ89SbIbHa6TZv/PHhxMV5DgmkE3vRYRURe79kq0k7Xy1g9hgtxV72RtNaqeUogBg
	 3TsMjCP/9mHQykhw5BVs7a1PaWxCA+53TrZ9XCtFTmq5RYV11Dr/Hpi6Uh9kANvZBT
	 SH+UE+t/XA4j2M34bzWs+0qZgG5HzJltSnCd0GqdD2D/ruYnARzc4XSxnc5cUkEusj
	 gm9m9B6fsVr5AjOnQVTpAq7jYFCvBsrmZ5emKnpIKeZ06CJ7D1k3cEuoggYdxKxmHZ
	 L5UhuvhFDKcO51+fIsNVHCZWXpchj0vpyfa4FShQNLt6EzOyqdhY6+PBQHF2hTEwYN
	 477L2sRBeFpgw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] tracing: Roll back event flags and soft/trigger-mode refs on register failure
Date: Sun, 06 Dec 2026 23:31:33 +0900
Message-ID: <20261206142805.70891-1-mhiramat@kernel.org>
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

Changes in v2:
- [2/3] Call trace_event_trigger_enable_disable(file, 0) in
  enable_eprobe() on error so the commit is self-contained for bisect
  and stable backports.
- [3/3] Defer trace_buffered_event_enable() until after
  call->class->reg() succeeds, and drop the temporary disable call
  from enable_eprobe() atomically.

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
- [3/3] Defer trace_buffered_event_enable() until after registration
  succeeds, roll back soft-mode and trigger-mode refcounts/flags on
  register failure, and update hist_trigger_enable() /
  event_hist_trigger_parse() and enable_eprobe() so they do not
  double-decrement tm_ref.

This series is based on linux-trace/trace/fixes (a6a40ab36abb).

Thank you,

Masami Hiramatsu (Google) (3):
  tracing: Clear RECORDED_CMD and RECORDED_TGID flags on register
    failure
  tracing/eprobe: Handle trace_event_trigger_enable_disable() failure in
    enable_eprobe()
  tracing: Roll back soft-mode and trigger-mode refs on register failure

 kernel/trace/trace_eprobe.c         | 14 +++++++++++++-
 kernel/trace/trace_events.c         | 26 ++++++++++++++++++--------
 kernel/trace/trace_events_hist.c    | 28 +++++++++++++++-------------
 kernel/trace/trace_events_trigger.c |  4 ++++
 4 files changed, 50 insertions(+), 22 deletions(-)


base-commit: a6a40ab36abb91e698b08cc7a0d3dc9455fcfaf4
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

