Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798515450;
	b=WewZWbFMQ4UlAgTQHl1oKs4aY7EFdtIZx+TT6if3+17ooDXrtU3AwMBnk/v95Au9ujJ/
	 xx1d3YrGLNE3aR0bdwkOG4t9eySjM0yvG2yKOcseEHJHX+RbLdy4soKTd3OM12m9c4OnK
	 ZN7I7JFDip+Lq8cfyA9dewbN9I5ulCJAS3qSa0ICrvtQvWo/72Z/VdFnBsivI+wcWQO/i
	 tP5C1eQAI3R6nOKyuQ/+nhomlctL+WTg+jNbDKFq1Lu34BbDDAgU5GdEnahGOB7Si6TYr
	 PRkhgOXFfe57q7UpbXBGGfBa+UZpWAS7DPv0YYshw8nwJrx+XIIy4wXOkw2rkUvbXgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515450;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=v9BBs4tXnacdv72WufUlDwlu8e3nMYTS1TmLAewO6Y8=;
	b=nzUx+DyrfMdBF8pNCTc8UyxjvOu4uMnLg1txjb9kagslphMsDGzi52VLXcXMXjzAvzI9
	 Ez3o7XWfefcIf6Yr1clqvlqAatxlQZClZ+juuiOeaHNTCHhtamYQNEZxea4vHmSie5K84
	 aWqgotYwlTc9esWcXMqHwPYbTW21AtKcYzIATV/6mA0Bc8RtNZUr0I/X4Tm0e7kq4AF3w
	 nXkVdAxfPYmtEYo46SK9AJbN9DU8wY6uKZn0k71hUwpcHBP9B5Kwv5rbNQACsy6ifk44L
	 8XQ17Hl1WAm68zwKfygcD7Io2tMAjVTgzyvZiUVoYuAcQl1aUEfM9x+LhPeaJ7H2Y9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJNEYpWN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE3A606A68D;
	Tue, 29 Dec 2026 03:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJNEYpWN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798515450;
	b=DwzNUtwFWxOJytL3CMAlVobiU66AwlJkJEYoYjYztUkzrLZrl4xYKyx48QRpMniKHNdO
	 iaFXCF9DLW+VtT3AZEKHJGs6rf4UNvP3KVw2IWSF0u2eKlcB+wnxwdSP9t8XLkqqQWadn
	 RUbhntnJA/8jt3uVAvxVSfxzEXVuXF55Q+gyKuzjE2S6jVZYvwHBv7sKVfovu+NFO6MtZ
	 kdxEgI8uz3w/8v1/+8RPdThVc6zQv8TVHyc7ynDHTgQPDdviyqDYWcDHRw2gI95LtWcyH
	 eRQkb9KCsU6Tuyj0Jzhsb/OPCQNo6EiRY9M2hwjjbRtSRmTmMEx34KnRF6QnotAqA9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798515450;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=v9BBs4tXnacdv72WufUlDwlu8e3nMYTS1TmLAewO6Y8=;
	b=KV2q4iXwPTZHt+c/tcZzMJ4lkjDKdp7mewkNMkPoF2LfTN0yvwnxQQSqjqXttY/zPhMR
	 HZmxXtj5hMpQCFijhqLmQdm9LsxnzT1Aqo+jnA+jitVzIetN0C72gKUnY5EZcx6dqH9wa
	 ThOwdmX0fJKIW/mEVgKkWVDxS+rJIXcR00wuAy0RMBLZIVDTDAZg3nWc/156aWXLZzbH5
	 Oh+/Pg1XoqXov8yDmHltFEKVQ8YvHEEXhDLxI0Oow8IOLp4DimG3hVyu1QGr8kXRUVsRz
	 vIeK0A9/zEiZ7+dVj3zGzdVLpTUC8tGkaBS/KsNhvX8b2ZOcUpZ6z1B6rVw5Hu4Pt/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 85A1D1F000DC;
	Tue, 29 Dec 2026 03:37:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798515450;
	bh=v9BBs4tXnacdv72WufUlDwlu8e3nMYTS1TmLAewO6Y8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=NJNEYpWNc4+fww/yvDi6ScUd4T9sodB8utU0F9Z+MxiWI+5lswBQTDwlwOKSkTxHl
	 Az9yccqS13u1lvwiwtEUsj9PgBS844uLGpvaRGAKOk8erFYjqnCL+py9+MFzLUJh8c
	 31Yf7vhpKV9OYllcpeJgnisIycWew7IEvwcnHfUoxzIbqlR6qAAOxqT/B6TcU3oQ5j
	 HE+Eu0aROCGFra3zVtppQuhy5PpEdlC/I3ExQGrckOzzr1NbMymcqtdPaD4AzE3JUy
	 aCi0b6LSbzw2FwKkrBBV50zRUKZq4LUSgGRQnClktrEQkUSGHWKTVQjh/WaeaLts9Z
	 u4GrdvUX1lo8g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0FE7A5852D;
	Tue, 29 Dec 2026 03:37:29 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Subject: [PATCH bpf 0/2] bpf: Preserve tracing helper restrictions across
 tail calls
Date: Tue, 29 Dec 2026 11:37:26 +0800
Message-Id: <20261229-patch-fix-kern2-bpf-dpath-tailcall-v1-0-c4e6a5139a95@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNQQrCMBBFr1Jm7UAzSmm8irhI06kZDTEkqQild
 3fU5fs83t+gchGucO42KPySKs+kYA4d+ODSjVFmZaCeBkNkMbvmAy7yxgeXRDjlBWcdAzYn0bs
 Y0fRsj+PJjgMTaCgXVv93cgH14fof6zrd2bdvHvb9A1YyL7SLAAAA
X-Change-ID: 20261229-patch-fix-kern2-bpf-dpath-tailcall-10e9384986e2
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 John Fastabend <john.fastabend@gmail.com>, KP Singh <kpsingh@kernel.org>, 
 Matt Bobrowski <matt@bobrowski.net>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-trace-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798515447; l=3212;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=S9e2+gZL3YwLX6A09cHV26VGUz5gUBogk92FyzAznlQ=;
 b=lwFqiAlCu8VV9CxSzQOwfoauU6FlM2EH7i8tAmHF64E8rmj2/hide29LZ9Z8a7YVWd1Xk7Jg+
 wImDs37cOl8BQyH3UFaotyU3SDD6e1YHmkLoUtFShyHbPes/uWNvqrW
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com

Commit 98ff9cff0b94 ("bpf: Compare what a hook tells next to its
prototype at tail calls") tightened tail-call compatibility via
bpf_prog_hook_key(), but kernel-targeted non-iterator tracing programs
still share a single key (0). Two tracing programs attached to different
kernel functions with the same prototype can therefore still share a
PROG_ARRAY and bypass attach-target-specific helper restrictions
enforced by bpf_d_path_allowed() and bpf_sk_storage_tracing_allowed()
(also noted earlier in [1]).

Patch 1 exports both predicates (with inline stubs for disabled
Kconfigs), guards them on saved_dst_ctx_type in addition to dst_prog for
post-attach safety, and encodes both permissions in bpf_prog_hook_key().
Patch 2 adds tailcalls selftests covering direct map-update, 2-hop
non-calling bridge, reverse load-time rejection, valid cross-target
sharing, and post-attach/post-detach dst_prog hook-key invariance.

Per Documentation/bpf/bpf_devel_QA.rst, Cc: stable is omitted from the
commit message; please consider queuing Patch 1 for stable trees. Note
that Patch 1 builds on bpf_prog_hook_key() from 98ff9cff0b94 (v7.4), so
older stable branches will need 98ff9cff0b94 as a prerequisite or a
small backport adjustment in __bpf_prog_map_compatible(), and Patch 2
uses filp_close_sync() from 3a00ecc89069 (v7.4).

Testing & disclosure:
- Drafted and tested with assistance from an AI coding assistant.
- Built and booted arm64 in QEMU (CONFIG_KASAN=y, CONFIG_PROVE_LOCKING=y,
  CONFIG_DEBUG_ATOMIC_SLEEP=y, CONFIG_DEBUG_INFO_BTF=y).
- Unpatched bpf/master (204d9a62039b) reproduced all 6 negative bypass
  assertions (direct map-update, 2-hop bridge, and reverse load-time
  paths for both bpf_d_path and bpf_sk_storage).
- Patched kernel passed targeted test_progs (-t tailcalls -t d_path
  -t sk_storage_tracing: 3/50 PASSED, 0 SKIPPED, 0 FAILED) with clean
  dmesg.
- W=1 clean on kernel/bpf/core.o, kernel/trace/bpf_trace.o, and
  net/core/bpf_sk_storage.o across full config and 4 Kconfig matrix
  combinations (CONFIG_BPF_EVENTS=n, CONFIG_NET=n with BPF_EVENTS=y,
  CONFIG_BPF_SYSCALL=n, and minimal BPF_SYSCALL without NET/BPF_EVENTS).
- Scope note: only arm64 was built and booted, and test_progs was built
  for the three suites above without bpf_testmod.ko (not used by them).

[1] https://lore.kernel.org/all/sashiko-outbox-232540@kernel.org/

---
Pavee Zheng (2):
      bpf: Include tracing helper permissions in bpf_prog_hook_key()
      selftests/bpf: Test tracing helper permissions across tail calls

 include/linux/bpf.h                                |  18 ++
 kernel/bpf/core.c                                  |   9 +-
 kernel/trace/bpf_trace.c                           |   4 +-
 net/core/bpf_sk_storage.c                          |   4 +-
 tools/testing/selftests/bpf/prog_tests/tailcalls.c | 327 +++++++++++++++++++++
 .../selftests/bpf/progs/tailcall_tracing_helpers.c | 139 +++++++++
 6 files changed, 495 insertions(+), 6 deletions(-)
---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
change-id: 20261229-patch-fix-kern2-bpf-dpath-tailcall-10e9384986e2

Best regards,
--  
Pavee Zheng <pavee.zheng@gmail.com>


