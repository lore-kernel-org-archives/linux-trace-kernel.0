Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668253;
	b=YsguyFZlox1fhJ/NYu2H+z72aBLuswWVRkRIB5s6E4xdSwHd2U83c6VijmkFNHNUxZYi
	 qW3Z94XVX1wiG6jUKHXlDvTmmGvkyRC+b9PzE+4ho4RxI2wHt8cpVvI6qzxDddzlgCRK5
	 IDxFmmhSHg59AKumVQfLhQkR2rGmcOneSsro0cMdmbIEBvfiHRJMKuIR1uzzIj4fAYOL7
	 RqyphNJMfrk1gVOZZoM+f6fuQA1w6M9go7qMr5o3tEJ60+4DUv1dQ+gduzO4s7igPat1I
	 HWFaB5/exhFlhhEmyOa7wPXdOspv26Jp19HFW/5S/RtDtKmtD16oJe5JetaQR928O9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668253;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=MaiE7QxTHPttWuhIZaQyp43I+8cyHk/F6OGczQkwr54=;
	b=ndjfbBWT+skVVqar4n+NZtxFnz0CDV5iAL8gA4kHnKuZCLD1d5qkEVVL8Kl/rjvBpTii
	 +rRE/iJQChnV3KQ7OOPRG25u3Iw/L1GfUVrQKEOfjPnNDGGNCQk7Bw8djjTn7Yp+2qRR2
	 CWjcidBzcdoqULqAi9UEo2os6ok4VXlV4idbo1rqW4I0J8UJWcUKNrgJGMah1ioOIgscq
	 1rof0dnEraTc2tnB3ttqhBh87d3gUC5uPrv6PeTGeUjeDXP87gYd9xG4TDxtA5VeAm/jR
	 zwzgxY+8Ik9HfpfDukDRJaV1V3q2GlRRoY7wYj8qfTjMoYJje/DatneUsQ/5v8icc9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="A9gp/kIi";
	arc=none smtp.remote-ip=91.218.175.89
Received: from mta0.migadu.com (out-89.mta0.migadu.com [91.218.175.89])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF29606A31D
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF29606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=A9gp/kIi
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8usaQfI2VtVuEKloUIBkza8tLdTrp+f7pzhQTPrn5ak=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796668251; v=1; x=1797273051;
 b=A9gp/kIiEywgFrDtTPvVjd31vHd1jO3lCx2mK3VBVRJET9FBFRyVvCE0odqRy0elT/HeJuLP
 0y8AsrkrHmAeHwC5uAGJbPcxmI6XX2Wi/I3yOdS+q9aiXYzvOIko9c7n1/1bnzSErn/wsAQQqou
 vMQBXRPGgnW1/yVLktxQNCuI=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d8897aebd6078a23;
	Mon, 07 Dec 2026 18:30:43 +0000
X-Mizu-Trace-ID: d8897aebd6078a23
X-Migadu-Flow: FLOW_OUT
Message-ID: <2c336bb5-b497-4b1c-8ed3-1e1847fd5fc6@linux.dev>
Date: Mon, 7 Dec 2026 10:30:37 -0800
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next 0/9] uprobes: Don't stall fork() when mmap_lock
 is busy
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, oleg@redhat.com, peterz@infradead.org,
 mhiramat@kernel.org, jolsa@kernel.org, akpm@linux-foundation.org,
 liam@infradead.org, ljs@kernel.org, surenb@google.com, david@kernel.org,
 vbabka@kernel.org, jannh@google.com, hughd@google.com, kees@kernel.org,
 mingo@redhat.com, tglx@kernel.org, x86@kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 Martin Kelly <martin.kelly@crowdstrike.com>,
 Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
References: <20261022015712.1297331-1-alexei.starovoitov@gmail.com>
Content-Language: en-US
From: JP Kobryn <jp.kobryn@linux.dev>
In-Reply-To: <20261022015712.1297331-1-alexei.starovoitov@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Alexei,
On 10/21/26 6:57 PM, Alexei Starovoitov wrote:
> From: Alexei Starovoitov <ast@kernel.org>
> 
> uprobe_register() and uprobe_unregister() stall every fork() in the system
> when some process keeps its mmap_lock busy:
> - register_for_each_vma() sleeps on that mmap_lock with dup_mmap_sem held
>   for writing.
> - fork() of that process sleeps on that mmap_lock with dup_mmap_sem held
>   for reading. The next register_for_each_vma() waits for it, and other
>   forks wait for the writer. The process doesn't have to map the file.
> 
> We found it the hard way by using uprobes in production. uprobes were
> attached to libraries and binaries that many processes map, on a large
> number of hosts. On some of them every fork() was stuck for minutes while
> uprobe was being registered.
> 
> Patch 5 fixes the first one. Patch 6 fixes the second one. Patch 1 is
> a helper for them and patch 9 is the selftest.
> 
> The rest fix old bugs that patches 5 and 6 make easier to hit:
> - Patch 2: exit_mmap() runs under dup_mmap_sem.
> - Patches 3, 4: x86. The removal of optimized uprobe that failed half-way
>   is never finished, and SIGKILL triggers WARN_ON_ONCE().
> - Patch 7: the child loses the breakpoint of an inherited perf event.
> - Patch 8: the tracer that is killed leaves its breakpoints behind.
> 
> A process loops over mmap(4G, MAP_POPULATE) and munmap(). Another process
> calls fork() in a loop. The longest fork() while uprobes are being attached
> and the time to attach, in msec. 32 cpu VM, HZ=1000, no debug options,
> median of 15-45 runs:
> 
>                                        fork()          attach
>                                     before  after   before  after
> the busy process maps the file
>   uprobe_multi, 1 uprobe               201   0.25      217    232
>   uprobe_multi, 4 uprobes              422   0.34     1483   1558
>   perf_event, 4 uprobes                421   0.47     3150   3322
> it forks and doesn't map the file
>   uprobe_multi, 1 uprobe               198   0.07      212    9.6
>   uprobe_multi, 4 uprobes              203   0.08      213   13.4
>   perf_event, 4 uprobes                419   0.08      630   12.3
> nobody keeps mmap_lock busy
>   uprobe_multi, 1000 processes        1.93   1.83     4.24   4.49
>   uprobe_multi, 5000 processes        8.88   8.60     8.33   9.23
> 
> I don't care which tree it goes through. It targets bpf-next only because
> BPF CI will run the patches, including the new selftest.
> 
> Signed-off-by: Alexei Starovoitov <ast@kernel.org>
> 
> Alexei Starovoitov (9):
>   mm: Bring back mmap_write_trylock()
>   uprobes: Don't run exit_mmap() under dup_mmap_sem
>   uprobes/x86: Finish an unoptimization which failed half-way
>   uprobes/x86: Don't WARN if an optimized probe can't be written
>   uprobes: Don't sleep on mmap_lock under dup_mmap_sem
>   uprobes: Don't sleep on mmap_lock with dup_mmap_sem held in dup_mmap()
>   fork: Let the new task point to its mm before uprobes can find it
>   uprobes: Don't leak the breakpoints if the unregistering task is
>     killed
>   selftests/bpf: Test uprobes and fork() with busy mmap_lock
> 
>  arch/x86/kernel/uprobes.c                     |  23 +-
>  include/linux/mmap_lock.h                     |  12 +
>  include/linux/uprobes.h                       |   5 +
>  kernel/events/uprobes.c                       | 260 ++++++++--
>  kernel/fork.c                                 |  13 +-
>  mm/internal.h                                 |   3 +-
>  mm/mmap.c                                     |  33 +-
>  mm/nommu.c                                    |   3 +-
>  .../selftests/bpf/prog_tests/uprobe_busy_mm.c | 447 ++++++++++++++++++
>  .../selftests/bpf/progs/uprobe_busy_mm.c      |  22 +
>  10 files changed, 766 insertions(+), 55 deletions(-)
>  create mode 100644 tools/testing/selftests/bpf/prog_tests/uprobe_busy_mm.c
>  create mode 100644 tools/testing/selftests/bpf/progs/uprobe_busy_mm.c
> 

Are there any plans or would any help be needed to move this series along?
I wanted to share that I tested this series as of e34ea5098071 on
bpf-next/for-next.

Baseline results (with the single selftest patch 9 applied):
uprobe_busy_mm/fork_multi:OK
uprobe_busy_mm/fork_perf:OK
test_fork_not_blocked:FAIL:fork_not_blocked unexpected
fork_not_blocked: got FALSE
test_attach_not_blocked:FAIL:attach_not_blocked unexpected
attach_not_blocked: got FALSE

These waiting stacks were observed while the tests were running:

1. fork waiting on dup_mmap_sem for reading
schedule+0xb2/0x100
percpu_rwsem_wait+0x113/0x180
__percpu_down_read+0x70/0x90
uprobe_start_dup_mmap+0xb4/0xc0
copy_mm+0x97/0x2a0
copy_process+0xc9e/0x14e0
kernel_clone+0xa3/0x310
__x64_sys_clone+0xb8/0xd0

2. uprobe attach waiting on readers to drain on dup_mmap_sem
schedule+0xb2/0x100
percpu_down_write+0xf6/0x140
register_for_each_vma+0x2f/0x470
uprobe_register+0x32f/0x450
bpf_uprobe_multi_link_attach+0x4e6/0x5b0
link_create+0x453/0x4a0
__sys_bpf+0x5b4/0x600
__x64_sys_bpf+0x24/0x80

3. uprobe detach waiting on readers to drain on dup_mmap_sem
__schedule+0x8d0/0xf80
schedule+0xb2/0x100
percpu_down_write+0xf6/0x140
register_for_each_vma+0x2f/0x470
uprobe_unregister_nosync+0x5d/0x150
bpf_uprobe_multi_link_release+0x28/0x90
bpf_link_free+0x4e/0xe0
bpf_link_release+0x14/0x20
__fput+0x112/0x290
__x64_sys_close+0x39/0x70
do_syscall_64+0x122/0x400
entry_SYSCALL_64_after_hwframe+0x4b/0x53

patched results(full series applied. *see note below on rebase conflict):
uprobe_busy_mm/fork_multi:OK
uprobe_busy_mm/fork_perf:OK
uprobe_busy_mm/fork_not_blocked:OK
uprobe_busy_mm/attach_not_blocked:OK
uprobe_busy_mm:OK

There's now a rebase conflict. Some code in patch 6 had to be adjusted.
Between the time the series was submitted and now, a patch (ef694e2d2101)
landed that fixed a race between memcpy() (in dup_mm()) and a concurrent
brk(). Basically the source oldmm could mutate so the fix was acquiring
the mmap_lock before that memcpy(), moving the lock acquisition from
dup_mmap() to dup_mm(). The notable effect is the acquire/release
symmetry that existed in do_mmap() is now spread across dup_mm() and
dup_mmap().

At the time of original submission:
dup_mm()
	memcpy(mm, oldmm, sizeof(*mm)); <- oldmm vulnerable
	dup_mmap(mm, oldmm);

dup_mmap(mm, oldmm)
	uprobe_start_dup_mmap(); <- acquire dup_mmap_sem (read)
	mmap_write_lock_killable(oldmm); <- acquire mmap_lock (write)
	/* copy vma's */
	mmap_write_unlock(oldmm); <- release mmap_lock
	uprobe_end_dup_mmap(); <- rlease dup_mmap_sem

After rebase and fix-up:
dup_mm()
	uprobe_start_dup_mmap(); <- acquire dup_mmap_sem (read)
	mmap_write_lock_killable(oldmm); <- acquire mmap_lock (write)
	memcpy(mm, oldmm, sizeof(*mm)); <- oldmm no longer vulnerable
	dup_mmap(mm, oldmm);

dup_mmap(mm, oldmm)
	mmap_assert_write_locked(oldmm)
	/* copy vma's */
	mmap_write_unlock(oldmm); <- release mmap_lock
	uprobe_end_dup_mmap(); <- rlease dup_mmap_sem

Tested-by: JP Kobryn (CrowdStrike) <jp.kobryn@crowdstrike.com>
