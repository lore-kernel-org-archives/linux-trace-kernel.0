Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563309;
	b=h8uIsMWgd2QMMO7TXx1Ejdtejnc25wZImoQs/itd+reG3NKsKIRnQYJ8o63vmQysGPu+
	 gDoIGQIcYgB6ENlbHRFkcvoM+xN2kkJmHgjEkwoC6wZz4wR2Mm35lkyJVELW8jDZN7ORk
	 OELYHCXvGbN3nI1zfzQm7YOA54RlrDpWk46mB8AzfsvH35Xw1d5Ofbh0gSNGSdC5pH8g3
	 7j6pDweAyoOmSG7Z1CBhfU8+OCgjN8BOJ5rljtdglZmRN0MjMZJJ9uT5yDDJrXpa+3DS5
	 IWohj+YTEVE4R+1Q+gmO0zR7UsYQgZpLnKNaYDn7YzRDbhBL3Gz0Ue5GTBfASyuv3mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563309;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YNb3O4D9OkxAaRYRShfJ83nG1s8gbw/2lSJ7aOCG16k=;
	b=jRDapdqkngMM6Ea6yiJySQ68OyO8K39QL+KLkkhWte9I/EO6zUOiLqCioRNra5tlfkTm
	 jq8lwZtZ0NLj91lK6705k9gBR1YUAzKrj7BeO4IV17k5tX+vwt7lOuQ++p/0crHXB2yW3
	 u+A1AsOMIxPUoyh6Hn5JpMzZUrhv4efojYOB7IjW3MAVyIh85mQ2+3gKVEYY1Rdj9b9mo
	 PG+UMupqZjpXiaSGkscSZdtOZTd7nVE1D6xeoqjLDiqzUMUMeQRWrL5Pymvxk4jeZac86
	 CMy54VtPVLG321ZqfoEIqasfCt5ld7dqO6Hsm2DZdpiLcbL50y8KP2syWZCrMwW/RCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tgyy+RLS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C61606A31F;
	Tue, 29 Dec 2026 16:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tgyy+RLS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F149D1F000DB;
	Tue, 29 Dec 2026 16:55:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563309;
	bh=YNb3O4D9OkxAaRYRShfJ83nG1s8gbw/2lSJ7aOCG16k=;
	h=From:To:Cc:Subject:Date;
	b=Tgyy+RLSh/jKp5lV4+ux4idZvRqQpzMssEivfQgbElmj7SADWD9BGFOSnnC8QK8+M
	 bxFBkGwsxDi/hCDBh3cdm3zIKmzeIy96WhR9JL16mtCfX7SHtiIBhCO4qFLdmpBAHh
	 97xB0soi4ssI5sZs5mzJio5Yy15oyoY3mGvFb41pPst5T2vJ+XG7bL/IgflaluVZ28
	 rPyHiY1O0sYnqa7CdzlRFjCJ1SqCtEYWl2HUQQGQwsliZCblfwBmCX4lYRVEaW2RW0
	 lRRNm2irQACGX+WKZJH7eHmz3WEsbzrQNGzMqGyYPZNVc+zMvU9TVC7hGUFvlL9NsV
	 BYAdzyO3bjsUQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH 00/26] fprobe: Fix registration, module teardown, locking, and parsing bugs
Date: Wed, 30 Dec 2026 01:55:04 +0900
Message-ID: <20261229155540.78182-1-mhiramat@kernel.org>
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

This series fixes a set of bugs uncovered during an audit of fprobe
(kernel/trace/fprobe.c, include/linux/fprobe.h) and fprobe/tprobe
events (kernel/trace/trace_fprobe.c), followed by minor cleanups and
regression tests. It is based on linux-trace/probes/fixes
(e9178a55763e).

These issues were identified through code scanning assisted by AI agent.
Most of the bugs come from the handling of corner cases and are unlikely to
cause immediate problems; however, some are reproducible (for which I have
added test cases).

The series is ordered so that stable-bound bug fixes come first and
follow-up cleanups and tests come last, with one logical change per
patch:

Patches 1-19 (Bug fixes, ordered by severity):
  1) Guard __module_text_address() with RCU in filter_match_callback().
  2) Retry get_ips_from_filter() on -EAGAIN when the matched symbol
     count grows between the count and fill passes (fixing heap
     out-of-bounds writes and module reference leaks), and cap the
     counting pass with -E2BIG.
  3) Track ftrace and fgraph IPs in separate lists during
     fprobe_module_callback() so ftrace_set_filter_ips() does not abort
     on mismatched IPs.
  4) Skip already-removed nodes in unregister_fprobe_nolock() so module
     unload teardown does not trigger filter removal errors.
  5) Return -EBUSY when kprobe_running() skips the entry handler so the
     exit handler is also skipped.
  6) Respect FPROBE_FL_KPROBE_SHARED in fprobe_return() by checking
     kprobe_running() and marking kprobe_busy around the exit handler.
  7) Guard tuser->tpoint reads with tracepoint_user_mutex, skip
     already-bound entries and already-registered tprobes on COMING,
     and clear tuser->tpoint on failed re-registration.
  8) Fix module COMING/LIVE races in tracepoint_user lookup: register
     tracepoint_user under mutex before module lookup, skip coming
     modules so only live pinned IPs register immediately, and bind
     remaining unregistered tprobes on MODULE_STATE_LIVE.
  9) Initialize fprobe_ip_table in early_initcall and guard
     register_fprobe_ips() with an initialized flag.
 10) Validate fp->entry_data_size using size_t before ALIGN() to avoid
     32-bit int truncation on 64-bit kernels.
 11) Avoid modifying fp->entry_data_size, fp->nmissed, and
     fp->hlist_array on fprobe_init() failure.
 12) Deduplicate normalized ftrace_location() addresses in
     fprobe_init() without mutating caller-owned addrs[].
 13) Pin owning live modules around register_fprobe_ips() in
     register_fprobe_syms().
 14) Use rhashtable's default seeded jhash2() and comparison functions
     instead of custom unseeded callbacks.
 15) Accept the %return suffix in trace_fprobe_match_command_head() so
     deleting return probes with '-:GRP/EVT SYM%return' succeeds.
 16) Reject a bare '%return' target in parse_symbol_and_return().
 17) Tighten $retval detection in parse_symbol_and_return() to skip
     immediate string literals and check all occurrences with both
     identifier boundaries.
 18) Annotate concurrent accesses to fp->flags and fp->nmissed with
     READ_ONCE()/WRITE_ONCE().
 19) Annotate concurrent accesses to fp->hlist_array with
     READ_ONCE()/WRITE_ONCE().

Patches 20-24 (Follow-up cleanups):
 20) Use put_unaligned()/get_unaligned() for 64-bit shadow stack
     headers on 32-bit kernels (avoiding CONFIG_UBSAN_ALIGNMENT
     warnings).
 21) Replace SIZE_IN_LONG() with DIV_ROUND_UP().
 22) Clean up unused RETHOOK_MAXACTIVE_MAX, stale f[N] comment, and
     CONFIG_HAVE_FUNCTION_ARG_ACCESS_API guard in trace_fprobe.c.
 23) Document in-place sorting of @syms in register_fprobe_syms()
     kerneldoc.
 24) Update Documentation/trace/fprobe.rst for the 64-bit shadow stack
     header and current nmissed semantics.

Patches 25-26 (Tests):
 25) Extend ftrace dynevent selftests for module unload filter leaks,
     SYM%return deletion, and bare '%return' rejection.
 26) Add KUnit tests for duplicate IPs, 64-bit entry_data_size
     overflow/non-mutation, and FPROBE_FL_KPROBE_SHARED entry/exit
     behavior.

Tested on x86_64 QEMU with CONFIG_PROVE_LOCKING=y and CONFIG_LOCKDEP=y
(KUnit fprobe_test 9/9 PASS; ftracetest *fprobe*.tc and *tprobe*.tc
11/11 PASS; clean dmesg).

Thank you,

Masami Hiramatsu (Google) (26):
  fprobe: Guard __module_text_address() with RCU in
    filter_match_callback()
  fprobe: Retry get_ips_from_filter() when symbol count grows
  fprobe: Separate ftrace and fgraph IP lists on module unload
  fprobe: Skip already-removed nodes in unregister_fprobe_nolock()
  fprobe: Skip exit handler when entry is skipped by kprobe_running()
  fprobe: Respect FPROBE_FL_KPROBE_SHARED in exit handler
  tracing/fprobe: Fix tracepoint_user locking and duplicate registration
    checks
  tracing/fprobe: Fix module COMING/LIVE races in tracepoint_user lookup
  fprobe: Initialize fprobe_ip_table in early_initcall
  fprobe: Fix 64-bit entry_data_size truncation in fprobe_init()
  fprobe: Avoid modifying fprobe fields on fprobe_init() failure
  fprobe: Deduplicate ftrace location addresses on registration
  fprobe: Pin owning modules in register_fprobe_syms()
  fprobe: Use default rhashtable hash and cmp functions
  tracing/fprobe: Accept %return suffix in
    trace_fprobe_match_command_head()
  tracing/fprobe: Reject bare %return target in
    parse_symbol_and_return()
  tracing/fprobe: Fix $retval detection in parse_symbol_and_return()
  fprobe: Annotate concurrent accesses to fp->flags and fp->nmissed
  fprobe: Annotate concurrent accesses to fp->hlist_array
  fprobe: Use unaligned accessors for shadow stack header
  fprobe: Use DIV_ROUND_UP() for SIZE_IN_LONG()
  tracing/fprobe: Clean up unused macro, stale comment, and arg access
    ifdef
  fprobe: Document in-place sorting of @syms in register_fprobe_syms()
  docs: fprobe: Update shadow stack header size and nmissed description
  selftests/ftrace: Add fprobe module unload filter leak and syntax
    tests
  fprobe: Add KUnit tests for duplicate IPs, entry_data_size, and
    kprobe-shared exit

 Documentation/trace/fprobe.rst                |  19 +-
 include/linux/fprobe.h                        |   8 +-
 kernel/trace/bpf_trace.c                      |   4 +-
 kernel/trace/fprobe.c                         | 363 +++++++++++-------
 kernel/trace/trace_fprobe.c                   | 214 +++++++----
 lib/tests/test_fprobe.c                       | 132 +++++++
 .../test.d/dynevent/add_remove_fprobe.tc      |   2 +-
 .../dynevent/add_remove_fprobe_module.tc      |  41 ++
 .../test.d/dynevent/fprobe_syntax_errors.tc   |   1 +
 9 files changed, 569 insertions(+), 215 deletions(-)


base-commit: e9178a55763e745f5508d9c20798f9a9128fd71e
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

