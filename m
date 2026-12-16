Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392503;
	b=Z78pYz56a9fWkvPTS6hUNb0firS1Fw54vWi8TOAQI4FQkp7t3CBrL9NE7cCtE8W2Tfbt
	 h/uGDipe6H2S4i8IaQbaAqYcujJOBv0YutuwMV8EXOP064lNkf5KXS/Aj/c3EDeXkO7Km
	 iLBPEuAcWDy1xCCJFWg++d8scFAjOmQphOzIDHFBkzVYwzZUfv/kh498lPx/vVcikgNyx
	 o/fge/W0Whz6TcsmbxWdD3QUAPRh5E4pu+DuxD+WoAHwUaVZUnH7icwUDXjuChjScVLrW
	 WOEr9Lx9zzjb0qfmGLQfScoTg5pTW3GgWyVLQM5C/wVwXQDEn+AOObVbJjDDPa3PX2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392503;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=67PGGLyOpOS6UFhkYNNM3McLr2NIudz936m7NSXQJ5c=;
	b=ZF6hVUSidioHXdfLL2co5wpv/XinZpoDrqFAywx/5qtJZMnOaTZzCzp+H7b2y2bZqEJP
	 q0OSUt0gpP6rYFhkdRz8a3UrSyEqVs6+Tf1QbhfhBngIhInnQzJlswqzIsGsfCtrrF9/0
	 ibFY2yTLRy1TByw/0lS181745nL/eQvubRIl/D3/xedRqoThRNwIzQM7JGrrLzmobFTFY
	 ffG5QaCDODrKx9h1b7yc8C+4yGQPx1erXDpT5so96VRPYk/lI2eYegtJOrm8UP0vD2b3/
	 IHdfPX88y+m+6qK67DGm+Kv/7iRtcd/AVg93SVIQ0W9bW6hC4UCPo0qV78VhGJPGgLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IvW52V87;
	arc=none smtp.remote-ip=95.215.58.252
Received: from mta1.migadu.com (out-252.mta1.migadu.com [95.215.58.252])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B9C606A31F
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:41:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9B9C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IvW52V87
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=w37WSEERpn244R9Eox7Vlu72J7d1XF8yulKd6lb3hhg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797392500; v=1; x=1797997300;
 b=IvW52V87wfddx8KFyswYz/yUbhN38rRl5W2CkJ4sNIw1cKWRiCqoFp64Dxc7aPQ5/c6GseFQ
 Kwlw9PMcbOTXvD7gRP2q3YVBjvVU/e5WlASnERYLGkx/MRNR1Nd95/EYEaJOmm9ME1WUXM25lAZ
 98LZlOx7tMvaZ5eBVhCmaHbg=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5178c0dc09d81b31;
	Wed, 16 Dec 2026 03:41:40 +0000
X-Mizu-Trace-ID: 5178c0dc09d81b31
X-Migadu-Flow: FLOW_OUT
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	oleg@redhat.com,
	peterz@infradead.org,
	ljs@kernel.org,
	jannh@google.com
Cc: alexei.starovoitov@gmail.com,
	eddyz87@gmail.com,
	memxor@gmail.com,
	mhiramat@kernel.org,
	jolsa@kernel.org,
	akpm@linux-foundation.org,
	liam@infradead.org,
	surenb@google.com,
	david@kernel.org,
	vbabka@kernel.org,
	hughd@google.com,
	kees@kernel.org,
	mingo@redhat.com,
	tglx@kernel.org,
	x86@kernel.org,
	gourry@gourry.net,
	martin.kelly@crowdstrike.com,
	andrey.grodzovsky@crowdstrike.com,
	linux-open-source@crowdstrike.com,
	linux-trace-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf-next v2 0/4] uprobes: Don't stall fork() when mmap_lock is busy
Date: Tue, 15 Dec 2026 19:41:22 -0800
Message-ID: <20261216034126.786115-1-jp.kobryn@linux.dev>
X-Mailer: git-send-email 2.56.1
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

register_for_each_vma() walks every mapping of the probed file while
holding dup_mmap_sem for writing. As it visits each mapping it may sleep on
the mmap_lock of the owning process. Meanwhile fork() takes dup_mmap_sem
for reading. The semaphore keeps fork() from adding a child mapping after
register_for_each_vma() has collected them. But one process with a busy
mmap_lock can stall every fork() in the system.

Remove the semaphore and let the two sides detect each other instead.
register_for_each_vma() raises a per-file counter before it collects the
mappings. dup_mmap() checks this counter under i_mmap_lock after inserting
each child VMA, in case that VMA was added too late to be collected. On the
fork side, a new flag "in_fork" is set on the child mm's uprobes_state.
register_for_each_vma() checks the flag to identify when it has reached the
child too early. In both cases the breakpoint installation/removal is
queued on the child mm's uprobes_state for deferred fixup after the new mm
has been fully set up and assigned to the child's task->mm.

On a VM with 8 CPUs, a uprobe was toggled 30 times on a file mapped by two
processes. One kept its mmap_lock busy through repeated madvise()
POPULATE_READ and DONTNEED calls on an 8GB mapping. The other called fork()
and waitpid() in a loop and timed each fork() call. The data below shows
the median of the slowest fork() during each toggle.

uprobe action  unpatched  patched
enabling       204 ms     0.24 ms
disabling      256 ms     0.29 ms

With no uprobes, fork() latency stays within about 1% of the unpatched
kernel. This was measured with one process running the fork() and waitpid()
loop, and then with 8 processes each running the same loop concurrently,
one per CPU (pinned). Since fork() now checks the counter for each file
mapping it copies, both cases were repeated with each process mapping 1000
more pages of the benchmark binary separately. The data below shows the
median fork() latency.

forking processes  added file mappings  unpatched    patched
1                  0                      20.9 us    21.0 us
1                  1000                  133.3 us   133.9 us
8                  0                      45.2 us    45.6 us
8                  1000                 2199.2 us  2222.6 us

With stress-ng --fork, the difference between the kernels is smaller than
the observed variation between runs on the same kernel. The data below
shows the median bogo ops/s.

forking processes  unpatched  patched
1                  3438       3558
8                  18648      18670

This is a continuation of the series originally submitted by Alexei [0].
Patches 1 and 2 are x86 fixes from v1 that patch 3 needs. Patch 3 is new
and removes dup_mmap_sem. Patch 4 is the selftest from v1 with an
additional subtest to cover inherited perf events.

Just as v1, this series targets bpf-next so that BPF CI runs the selftest.
I can rebase onto another tree if preferred.

Changes since v1:
- v1 kept dup_mmap_sem and avoided sleeping under it. v2 removes it so
  uprobes no longer excludes fork() (Lorenzo).
- No trylock or retry loop on mmap_lock (mm feedback from Jann, Lorenzo).
- The fix is now in uprobes instead of core mm (Lorenzo). dup_mmap() keeps
  its signature. task->mm is set where it was before. What fork() still
  does though is check the counter for each file VMA in dup_mmap(), queue a
  fixup if needed, and flush the pending fixups after copy_mm().
- Patches 1, 2, 5 and 6 of v1 are replaced by patch 3.
- Patch 7 of v1 is no longer needed. Breakpoints in the child are handled
  after task->mm is set.
- Patch 8 of v1 is dropped. v1 needed it because busy processes were moved
  to the end of the walk. v2 keeps the order, so it can be sent separately.
- Patches 3 and 4 of v1 (now 1 and 2 in v2) have updated changelogs but no
  code changes. Patch 4 of v1 (now 2 in v2) no longer says that all callers
  handle the error since handler_chain() ignores it (BPF CI bot).

[0] v1: https://lore.kernel.org/bpf/20261022015712.1297331-1-alexei.starovoitov@gmail.com/

Alexei Starovoitov (3):
  uprobes/x86: Finish an unoptimization which failed half-way
  uprobes/x86: Don't WARN if an optimized probe can't be written
  selftests/bpf: Test uprobes and fork() with busy mmap_lock

JP Kobryn (CrowdStrike) (1):
  uprobes: Replace dup_mmap_sem with per-file synchronization

 arch/x86/kernel/uprobes.c                     |  23 +-
 include/linux/uprobes.h                       |  32 +-
 kernel/events/uprobes.c                       | 154 ++++-
 kernel/fork.c                                 |  12 +-
 mm/mmap.c                                     |  12 +
 .../selftests/bpf/prog_tests/uprobe_busy_mm.c | 575 ++++++++++++++++++
 .../selftests/bpf/progs/uprobe_busy_mm.c      |  22 +
 7 files changed, 797 insertions(+), 33 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/uprobe_busy_mm.c
 create mode 100644 tools/testing/selftests/bpf/progs/uprobe_busy_mm.c


base-commit: d4c2f1852c7e4fac2c291eb804715c485a54ac01
-- 
2.56.1

