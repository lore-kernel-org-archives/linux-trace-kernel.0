Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720686;
	b=ZbMIv3FSdQzqh30GaB0wkr8FkwPCxUVMFa7UZt0y+H19cCLUcmJl2JAOzaKgV30EEoIr
	 mIEvtJrm+c6hUYQOief6BVvzygUnY77V77EXWMPnvx4/dm5EP5Hd9f88assy4uXdgpNal
	 JUYH+3PmSFohuU4EtHYBjdRbHvw9ezNd8u56u4KwXVcJQDcjfH6BBwcKWsvsf8HU5SIpw
	 qqvJwKkHaxvWOj8H5XcLAwbsMBbLCkkktfNPnJm2Z8tcA/FcvaneueY0CWrXyreYP4sb+
	 VhqWxolHdsOb2vYI3K4Wf3yrEL/OUJ3NKH5/YmyxT6BQ1yUXcIxW542DgINkrMPgBuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720686;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cqhpZ8MqjcFjIFubgiZE9DTtwgEt9tYtdtnBNBhLf3k=;
	b=vDVm6FtYwef+sjF2YZIjDKyXV5mlr5fSeQr7ihvEE3JtdtwmsvXAzH8xbKLddrJVHBXL
	 I1t5X93H8i8WjtXKoErZep4/XyuCJdk7FXK8SeFSG8hSDITdVsrBc/A2ZhWDlCPlM+x88
	 dNL6nW+ckGoRjVA5MJDe1i6y5pSKrarzGyMcIwBKbxG2VymAnPE3Sb32NDh6qlLhz/H5u
	 mBY7PvngHmkkwdF3/suOo9+vbGNJl+b2s2zI9HLVYnGzn1dT2wAFsvXCFpv6ZD7NRvPFf
	 g9c2DMM3agZyyCebk77Zv9MHq7g930nJA4HAIIWAZr7lxhDh2AKp/uAfPbp3mjagdGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F4EOu/AV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D58B606A31F;
	Thu, 31 Dec 2026 12:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4EOu/AV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC7271F000DA;
	Thu, 31 Dec 2026 12:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720685;
	bh=cqhpZ8MqjcFjIFubgiZE9DTtwgEt9tYtdtnBNBhLf3k=;
	h=From:To:Cc:Subject:Date;
	b=F4EOu/AV5mLC13w8DkFqJv1zV3w1L7Q39siSpxyc/WPR0lEi0ND30ITwd0F0Q9ru/
	 pA2IQK4wAwH1nH0C5YGCBUpmU5ggQE70fT9gHHRQZcs3mes66qTkjTXWHbDLKeUpAm
	 ChX+AZpOA+JRTAn3YcC3XAvIechO9mt2rYtbZ4bi9kVCtBWEEOc5mJf4p/yCLXOVGC
	 +oSm9bYE8u8U6S3bjmSF0qS5rDAlQs1le30vKxuE+xlu0+LbpnQVSUb3SCbqaBoYOS
	 k1IhxBlw+XnD4o1FisdOhAwi3Uxj6jeVP6m64Qtdb9Ll+uUkCW823SN8jNCjqQ1lLw
	 MDeDaaH6cuJxw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 00/26] fprobe: Fix registration, module teardown, locking, and parsing bugs
Date: Thu, 31 Dec 2026 21:37:59 +0900
Message-ID: <20261231121228.93954-1-mhiramat@kernel.org>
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

Here is the third version of the fprobe bug-fix, cleanup, and test
series based on linux-trace/probes/fixes (e9178a55763e).

Here is the previous version:
 https://lore.kernel.org/all/20261230150245.82233-1-mhiramat@kernel.org/

Changes in v3:
 - [06/26] Mark __fprobe_kprobe_exit_handler() nokprobe_inline so the
   compiler cannot emit a probeable out-of-line copy.
 - [08/26] Add find_tracepoint_target() to match an already-bound
   tuser->tpoint directly so same-named tracepoints in other modules do
   not shadow a live module, and keep tracepoint_user_mutex held across
   tprobe_bind_live_module().
 - [13/26] Require within_module_core() (rejecting init text) and
   core_kernel_text() for unowned addresses under RCU, and re-verify
   resolved symbol addresses after pinning modules to close address reuse.
 - [14/26] Keep a seeded fprobe_node_hashfn() using __jhash_final() and
   marked NOKPROBE_SYMBOL alongside fprobe_node_cmp() so rhltable_lookup()
   never calls un-blacklisted jhash2()/rhashtable_jhash2()/memcmp().
 - [20/26] Mark write/read_fprobe_header_raw() nokprobe_inline and
   preserve native host word order on 32-bit big-endian kernels so
   FPROBE_HEADER_FLAG stays aligned with bit 63 of native timestamps.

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
  fprobe: Use seeded hash function for fprobe_ip_table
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
 kernel/trace/fprobe.c                         | 422 +++++++++++++-----
 kernel/trace/trace_fprobe.c                   | 265 ++++++++---
 lib/tests/test_fprobe.c                       | 132 ++++++
 .../test.d/dynevent/add_remove_fprobe.tc      |   2 +-
 .../dynevent/add_remove_fprobe_module.tc      |  47 ++
 .../test.d/dynevent/fprobe_syntax_errors.tc   |   1 +
 9 files changed, 693 insertions(+), 207 deletions(-)


base-commit: e9178a55763e745f5508d9c20798f9a9128fd71e
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

