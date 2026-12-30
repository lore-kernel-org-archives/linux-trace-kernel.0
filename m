Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644888;
	b=5O0OOggJdTVJu03xqLDjvSGjweSvCRe8IU3koJL2L301Tjg61eKsg/9i/FDWo4UvKA61
	 E8ORvfp729opKMnlgYHQkagXQk8v/FUFPSseCRd4qP/0HVSFVyXFZ7lbdUBvimtDCAPVs
	 TRaDPaKfZ1ESXdzrbXG660X2qZq+xNtf4lQh0fNpZDtVWHy/1GSZG9dMuvEAMsT726GV9
	 kCbrX5CDdrV1pOkUM60T1kW4djcQNAA4OuTuI/cGyKsTsGGFNCa3P4OQ0lffk7anlqL9S
	 37tkhIwFZOgYaqSGzXAXdC0xC5qxgh8Cedype/AbDnv/7xQs2maTZVBvie6a/f9y4sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644888;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VrdolQ7tNGOM2kLdUewpT9xWq06/IxrfXTXHDIO/77g=;
	b=NK+SrdEwY1gL3ng2D3/jfCtc/5emM/mXfWfiVbJhTBl65XP3UG5LPfzg1HS0FbQqGU2K
	 I4Mjf5Mtp4qE9UfGsG+0CHhnnvAxJbWYHBN2yJKTW9qS0TcYCXoCV6OWrQAiV/Uh/BVrt
	 cvSOWwOEtUHwkcKorZwxVD518hV6OaPehrzyhuQJ3p3P8TdXChIaVPJMilEhl8rJi6Qgi
	 S/YFF21gfR1+VgTJmsvykQPXHdShW5IeXygr53EJtjBlBlwXG5cdw2oGSLUnotWvegFn6
	 ci3XyiE+0KwR0AtQS89yvEJfIQWP4zc2mog1hhb+1eZ6/pdDae55idJDlIedhdrMB0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+hoBKA3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E13C606A31F;
	Wed, 30 Dec 2026 15:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+hoBKA3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03BEC1F000D9;
	Wed, 30 Dec 2026 15:34:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644887;
	bh=VrdolQ7tNGOM2kLdUewpT9xWq06/IxrfXTXHDIO/77g=;
	h=From:To:Cc:Subject:Date;
	b=e+hoBKA3cQaq4sOGtJFhM3NiHEIvsp9jDlYmccGGe5DtRikYHt5HutKet86gh9pW1
	 +3hgufYTmwR6HWG8vQvziUsSRDf3aziU6kv/u1ogQvBkI6cfYR6JRzXgzr6EQBqt4L
	 BJ9fuTdqDZSWKewi4yRZXuDBckkNNwmVlIJJtvKBl1jiVKQLovufnAFeZ0E7PTKGmC
	 rYfYNK5rhgiltwoLTF4YROdrog6kqUHU/EbSDMSaN4avL3VIZru5smwmA11cfYg+Hw
	 frHUnaC+vPZuK6r1NdTjhnz+gYhX5z4+LNrhTa8/9hYXcwzmTgllu2Fc+pjjYUHUpw
	 eW1NBB63MkuZA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 00/26] fprobe: Fix registration, module teardown, locking, and parsing bugs
Date: Thu, 31 Dec 2026 00:34:43 +0900
Message-ID: <20261230150245.82233-1-mhiramat@kernel.org>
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

Here is the second version of the fprobe bug-fix, cleanup, and test
series based on linux-trace/probes/fixes (e9178a55763e).

Here is the previous version:
 https://lore.kernel.org/all/20261229155540.78182-1-mhiramat@kernel.org/

Changes in v2:
 - [06/26] Update Fixes: tag to ab51e15d535e ("fprobe: Introduce
   FPROBE_FL_KPROBE_SHARED flag for fprobe").
 - [08/26] Check READ_ONCE(mod->state) != MODULE_STATE_LIVE in
   __find_tracepoint_module_cb(), require tuser->tpoint == tpoint
   before returning *pip/*pmod, and scan only mod->tracepoints_ptrs in
   tprobe_bind_live_module() (skipping non-tracepoint/tainted modules).
 - [13/26] Check READ_ONCE(mod->state) != MODULE_STATE_LIVE to avoid
   pinning MODULE_STATE_UNFORMED modules, and clarify the commit
   message.
 - [14/26] Retain fprobe_node_cmp() (marked NOKPROBE_SYMBOL) as
   obj_cmpfn while using the default seeded jhash2(), avoiding
   out-of-line memcmp() calls under KASAN/FORTIFY_SOURCE.
 - [20/26] Replace get_unaligned()/put_unaligned() with word-aligned
   unsigned long helpers (*stack on 64-bit, stack[0]/stack[1] on
   32-bit) and add Fixes: 9b053c350a4a (without Cc: stable).
 - [23/26] Reword "Note:" to "Note that" and add "Return:" so
   kernel-doc keeps the return description out of a Note section.
 - [25/26] Reload trace-events-sample while kernel probes stay enabled
   in add_remove_fprobe_module.tc to surface leaked module filter IPs.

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
  fprobe: Use default rhashtable hash function
  tracing/fprobe: Accept %return suffix in
    trace_fprobe_match_command_head()
  tracing/fprobe: Reject bare %return target in
    parse_symbol_and_return()
  tracing/fprobe: Fix $retval detection in parse_symbol_and_return()
  fprobe: Annotate concurrent accesses to fp->flags and fp->nmissed
  fprobe: Annotate concurrent accesses to fp->hlist_array
  fprobe: Avoid unaligned 64-bit shadow stack header accesses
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
 kernel/trace/fprobe.c                         | 381 ++++++++++++------
 kernel/trace/trace_fprobe.c                   | 229 ++++++++---
 lib/tests/test_fprobe.c                       | 132 ++++++
 .../test.d/dynevent/add_remove_fprobe.tc      |   2 +-
 .../dynevent/add_remove_fprobe_module.tc      |  47 +++
 .../test.d/dynevent/fprobe_syntax_errors.tc   |   1 +
 9 files changed, 617 insertions(+), 206 deletions(-)


base-commit: e9178a55763e745f5508d9c20798f9a9128fd71e
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

