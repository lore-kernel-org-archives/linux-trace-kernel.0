Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067585;
	b=JAs6b5T/53V2eah1NyIDRYI8eGcITfF2jE7hEiRo9sEsPxAfQysDOZO4wBeyk5iG8Cey
	 HX7r/e3TjtgxUb+upR+3g9rcZ33Y8F9qaUss9/HfkmUEm/ASMd2RjwNeaYPy+BjaVnjr2
	 bb8oYt1kNlwCg+VTN8VkEWTLT+JMJsW2VBHUQMWpfJ37hVVuPWxiGDhspnT1qRqk05EZD
	 Dc6g7IBM/5z2BdcCwwO/aa9Uy8ylDRg7QZKKo6TY4nCM1w10lQf4lq+BAxpE4JmpTJxBv
	 Y6ghBb0UT6sa8vpBzVoF9rROuC0gRDpXLkKMODfx8LjWU7LfWDYveiwX3k0pI1JwiUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067585;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/xKSdh5tY/8cDgn5AAfZ32UMlnh6zRE+OSy3Co/y930=;
	b=qhQvEpZcy1rEKeb7xNfa0F7lS5zBzTRVwto/Uc/C1u9j/aBMTUeHjc2qfJQVkjxWx25z
	 atEpSCBk2UoFy3maDomisRiwsZ/VKWkMcJ9W1CrZh/Wl5mchOl7k80KqfRjT0IMcRvAvs
	 fVctEhJjX7tq7OYbpjCXTVZfp144EN9ILY/rXiDq4LYqqzkiH7Wo9j19w+4nvrMkMAUUN
	 zMrxKOazFGL0Uk7uAKazxdNtxs9OcAr10N8i53HjIuz+edHv24uhz1EJ7V3+1r1GpKoQz
	 7/UeTgSXrxIczshBkpYIZu7LYeOaaxMbfuyxmLgBBBGI1S3BOldvPoNvGmWKz3NcYDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=YZsBZGG6;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=dPByqfb1;
	arc=none smtp.remote-ip=125.209.209.46
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65985606A31A
	for <linux-trace-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65985606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=YZsBZGG6;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=dPByqfb1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797067582;
	bh=vOQKeSAI/Eu6kATsMZLfpFLonVIbLwR58OkMC8CUBhE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=YZsBZGG6dudtFi1mOPJJ8p8FJ65fT7MQMYNUFN0a1c/6dZArwexKS01XFenvMwXJ0
	 /3zQV56UZklbMSWGvkTMRmh8I4n7fu/t7HBCc3EMDgEbKId3mKXto5kJB8l9d6aRm8
	 GeinY0wtILVdThwDtt4AoCK+h6jf27CcLbfj7basORJjqsZCvl9yW3GdA6Yc+8IzA4
	 23mBpT4eMr7D9SNaxfUObT0d1dge6kcxDl60tuGpRUmi4OiDRuC3gvS68iiWtKxGaL
	 IB7CYT8Rd2bSDhYC0LMFy58WrhD8O+lKjWLAh6tTwO50HhsUGRAK42trdHbMyoi9Wn
	 QId2cNcCG0Pow==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id 02UBjWIoS4WLBpNrRMfotA
  for <linux-trace-kernel@vger.kernel.org>;
  Sat, 12 Dec 2026 09:26:22 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797067582; bh=vOQKeSAI/Eu6kATsMZLfpFLonVIbLwR58OkMC8CUBhE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=dPByqfb1zZLfdkKHK/grwUkxAdjisMq15mR/Xts+SVNwmKOMp5JkHQtIwYJu0551c
	 bZEAl949HCE8Z3FYci0za+QLhHy35XFpcRKJu3Uo4QwkUE+8+8KbhAYy5YW+7HnN2y
	 9sOY/oyS3Ef1H0VbhDx2E/HndJhc75kz/noVcitqyLCX58c9D1orzc/v42LEhrp/uQ
	 tuV8CB8dQnlDQxYg8tF/51eDquDoBwHo0TSIJ3Op3w5SS7/gf6a8+DOJ+HSOcdaSIx
	 K3CgjqCTQLZrdFUFCEENEEtrHeJPcqr3FV6DDvNN3TsY7dbvVUSVhCFVhh7KgLpwQq
	 4Q+p1/tphhUMw==
X-Session-ID: vLlr3f4AS-KERB97LsUosg
X-Works-Send-Opt: wqnXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAumjAuraAvqKAU/FokYjHmm
X-Works-Smtp-Source: sZYqKAblFqJZ+HmwaAu9+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id vLlr3f4AS-KERB97LsUosg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 12 Dec 2026 09:26:21 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Tom Zanussi <zanussi@kernel.org>,
	Tom Zanussi <tom.zanussi@linux.intel.com>,
	Li Zefan <lizf@cn.fujitsu.com>,
	Joel Fernandes <joelaf@google.com>,
	"Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v4 0/5] tracing: Unwind trigger state when event enable fails
Date: Sat, 12 Dec 2026 18:26:16 +0900
Message-ID: <cover.1797036808.git.kyuwon.cho@skku.edu>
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
Message-ID: <20261212092616.fQFA-fTKN0b5v1RUFR8rfhZLkA_9fTjkXDQo03aKHaE@z>

When trace_event_trigger_enable_disable() or trace_event_enable_disable()
fails to enable an event, the trigger mode and soft mode references
taken by the failed call stay on the event file. Several callers return
the error without the matching disable call. With the soft mode
reference left set, disabling the event no longer unregisters its
tracepoint, and removing the trace instance can free the event file
while the tracepoint callback is still registered (KASAN
slab-use-after-free).

As requested, v3 is split into one patch per independent fix. The
patches no longer change trace_event_trigger_enable_disable() or the
soft mode handling of __ftrace_event_enable_disable(). Instead, each
caller that leaves a failed enable unbalanced now pairs it with the
matching disable, which is the convention that hist_trigger_enable()
already follows since commit 92383cef6679 ("tracing: Undo the
registration when enabling the histogram trigger fails"). That keeps
each patch independent of the others, and the histogram code needs no
change.

Patch 1 fixes register_trigger() and event_enable_register_trigger().
Patch 2 fixes the soft enable in event_enable_trigger_parse().
Patch 3 fixes the soft enable in event_enable_func(), including its
allocation failure path.
Patch 4 clears the recorded cmdline and tgid flags when an event fails
to register.
Patch 5 makes enable_eprobe() return the error and undo the enable.

Each patch applies and builds on its own on trace/for-next.

Changes in v4:
- Split the patch into one patch per independent fix, as requested by
  Steven Rostedt, each with its own Fixes tag.
- Undo a failed enable in the callers that leave it unbalanced instead of
  inside trace_event_trigger_enable_disable() and
  __ftrace_event_enable_disable(), following the convention of
  hist_trigger_enable(). The histogram and eprobe error paths no longer
  need to avoid a second unwind, so the histogram change is dropped.
- Also balance the soft enable when event_enable_func() fails to allocate
  its probe data.
- Use the subject suggested by Steven Rostedt and capitalize the patch
  subjects after the subsystem prefix.
- Rebase onto the current trace/for-next tip.

Changes in v3:
- Move the soft-mode rollback into __ftrace_event_enable_disable(), as
  identified by the Sashiko review, so direct callers also balance sm_ref,
  trace_buffered_event_ref, and the recorded flags on registration failure.
- Leave trace_event_trigger_enable_disable() to unwind only its
  trigger-mode bit and tm_ref.
- Rebase onto trace/for-next.

Changes in v2:
- Remove failed histogram triggers without disabling state already unwound by
  trace_event_trigger_enable_disable().
- Propagate eprobe target-enable errors and remove the failed trigger instead
  of leaving it registered.
- Both changes address issues identified by Sashiko.

v3: https://lore.kernel.org/all/179633353385.76038.9601717840954822239@skku.edu/
v2: https://lore.kernel.org/all/179632407670.3855722.18244996359414774386@skku.edu/
v1: https://lore.kernel.org/all/179620737571.2194197.8563884881260690416@skku.edu/
v3 review: https://lore.kernel.org/all/20261211165139.5555e6c6@gandalf.local.home/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

Kyuwon Cho (5):
  tracing: Unwind trigger state when event enable fails
  tracing: Balance the soft enable when an enable_event trigger fails
  tracing: Balance the soft enable when event_enable_func() fails
  tracing: Clear the recorded flags when an event fails to register
  tracing/eprobe: Return the error when the target event cannot be
    enabled

 kernel/trace/trace_eprobe.c         |  9 ++++++++-
 kernel/trace/trace_events.c         | 16 +++++++++++-----
 kernel/trace/trace_events_trigger.c |  5 +++--
 3 files changed, 22 insertions(+), 8 deletions(-)

-- 
2.43.0

