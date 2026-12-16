Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395281;
	b=To2MQg0h6LXIGDKT6tJ1grq1Z+/O+Mf1uoDBMDzpFpZJS5VTRqUop6oPTRa6ajv2KDCZ
	 USaWEiwgvLRd0yIeJtVmEZCJA2opF1rkYC4nUAm7jJixIGlGB+dOHnkOArPlNcAp3em36
	 wSSy4aSyhkWQbawPbBQFT5VMpHYK5J5nGgz/zr/iVO03ArGsGoYeRkOZBmAbJV0tc+ePV
	 Mjs8mZWw0Qoo3bjSFa3CS/HAD7HJrg7RAy8moRoybiVePbkxEblRGHfuUPON8SIrJGYn4
	 tOf1s0y8iNO3y7M6bd8nqy9JhuClO5e2Xh3R9UiGNsU7LH79db9vv9zH01+pLq9np9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395281;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=5M6hDJmhjfAcKvomAfTVd12AYbedCfqPE0ZOj0bz5Z8=;
	b=yWINeiJySxwK+vdk7MnpMc4LRhFbXjwWO+Cl7iid48DK17W7v2YK6lpTcvYZNcy395js
	 vgYhh/RXhfAToc6ygaHm+nKkCy5hjindnzc0sOhifI8WUrvl01yEwWucfADDrpBn6l02Z
	 tLHOdwAa8K+9J7oonYIqrZVNsftYnIwcj2dmjNBxiPgrZZqRm/kXEsgaDD/8jK8DseXt0
	 ZtNqXRpEKJi5Bu+6OdBVmDoxbIKPmNmsZBUEuQ8nSQ7MduKcQgNmYWAyeUaUVReJvm1Ck
	 DIpnvuTu/RRB5I+OojtqVOf6NfOetFw+yKsiB0wjbsDWeNy50UQu2fS3XBzTjRw8evA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fi3rr0nd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF38606A31D;
	Wed, 16 Dec 2026 04:28:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fi3rr0nd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7BBB1F00936;
	Wed, 16 Dec 2026 04:27:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797395281;
	bh=5M6hDJmhjfAcKvomAfTVd12AYbedCfqPE0ZOj0bz5Z8=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Fi3rr0ndFXatbpvVGgLcbinZM7kIulet+coMDYdWqSXf6ijx9GJAuKy0SI+BHgII+
	 Z7XuQXMdzqvbbvHxpFWSfCJp9PaniSqJOFi84uoXe6vFuqh0znGDlwEG4f/YoQ228V
	 jSvZUF6FkdIkPQUBi7vFrCi5VB4qlaF7XFLGkSqkjC1XtWZhSe4Uv1kRnPud2cRuKk
	 BAW88kUWfXkfolh1w1RJbaMPorN5JaJ5JBhB8IjN6EgyA10/H9pOB2s1MPwYtaDuhL
	 73ojSmIopja1cwMS4XD3oOoAULrbOoDYL2T6aG8lH7+ac/F1UGwOXc1hP8yj+3iaND
	 4Z6/UHjzeXrCQ==
Content-Type: multipart/mixed; boundary="===============5806181763994620647=="
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <c1a3d948f48c2ec42be7d6660a154da9360b47d5ae63367659974878e086468a@mail.kernel.org>
In-Reply-To: <20261216034126.786115-5-jp.kobryn@linux.dev>
References: <20261216034126.786115-5-jp.kobryn@linux.dev>
Subject: Re: [PATCH bpf-next v2 4/4] selftests/bpf: Test uprobes and fork() with busy mmap_lock
From: bot+bpf-ci@kernel.org
To: jp.kobryn@linux.dev,bpf@vger.kernel.org,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,oleg@redhat.com,peterz@infradead.org,ljs@kernel.org,jannh@google.com
Cc: alexei.starovoitov@gmail.com,eddyz87@gmail.com,memxor@gmail.com,mhiramat@kernel.org,jolsa@kernel.org,akpm@linux-foundation.org,liam@infradead.org,surenb@google.com,david@kernel.org,vbabka@kernel.org,hughd@google.com,kees@kernel.org,mingo@redhat.com,tglx@kernel.org,x86@kernel.org,gourry@gourry.net,martin.kelly@crowdstrike.com,andrey.grodzovsky@crowdstrike.com,linux-open-source@crowdstrike.com,linux-trace-kernel@vger.kernel.org,linux-mm@kvack.org,linux-perf-users@vger.kernel.org,linux-kernel@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 16 Dec 2026 04:27:57 +0000 (UTC)

--===============5806181763994620647==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Test uprobes and fork() with busy mmap_lock

TL;DR: Test issue: the fork_inherit subtest may deadlock, freezing fork()
system-wide, on kernels without the dup_mmap_sem fix, and rarely on fixed
ones, instead of failing cleanly.

> diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_busy_mm.c b/tools/testing/selftests/bpf/prog_tests/uprobe_busy_mm.c
> new file mode 100644
> index 000000000000..b82f80d17e99
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/uprobe_busy_mm.c

[ ... ]

> +static void test_fork_inherit(struct uprobe_busy_mm *skel)
> +{

[ ... ]

> +	detacher = fork();
> +	if (detacher == 0) {
> +		struct uffd_msg msg;
> +
> +		struct pollfd pfd = {
> +			.fd = uffd,
> +			.events = POLLIN
> +		};
> +
> +		/* Wait for fork() to stop at UFFD_EVENT_FORK. */
> +		poll(&pfd, 1, TIMEOUT_NS / 1000000);
> +		bpf_link__destroy(link);
> +		/* Resume fork(). */
> +		_exit(read(uffd, &msg, sizeof(msg)) != sizeof(msg));
> +	}

[ ... ]

> +	child = fork();
> +	if (child == 0) {
> +		uprobe_busy_mm_func();
> +		_exit(0);
> +	}

On a kernel that does not have 2df4875c5ca8 ("uprobes: Replace
dup_mmap_sem with per-file synchronization"), for example an older kernel
or one with that commit reverted, can this subtest deadlock instead of
failing?

The parent's fork() runs dup_mm(), which takes percpu_down_read(&dup_mmap_sem)
via uprobe_start_dup_mmap().  Before the old dup_mm() reaches
uprobe_end_dup_mmap(), dup_mmap() ends in dup_userfaultfd_complete(), which
sleeps in userfaultfd_event_wait_completion() until the UFFD_EVENT_FORK
message is read.

Only the detacher reads it, and it first calls bpf_link__destroy(link):

bpf_link__destroy()
  bpf_uprobe_multi_link_release()
    uprobe_unregister_nosync()
      register_for_each_vma()
        percpu_down_write(&dup_mmap_sem)

That waits uninterruptibly for the parent's read hold, so the
read(uffd, &msg, sizeof(msg)) that would resume fork() is never reached.

The pending writer also blocks every later fork() on the machine in
percpu_down_read().  The test_progs watchdog sends SIGSEGV to the main
thread on WD_KILL, but main() installs crash_handler for SIGSEGV, and the
TASK_KILLABLE wait in userfaultfd_event_wait_completion() is not woken.
The run hangs until something sends SIGKILL to test_progs.

The same structure can also hang on a fixed kernel in an unlikely case.
If the detacher's poll() times out before the fork event is queued, its
read() returns EAGAIN and it exits.  The parent's uffd keeps the context
alive, so the later fork() waits forever.

The fork_not_blocked and attach_not_blocked subtests fail cleanly when the
behaviour is wrong.  Should fork_inherit also resume fork() regardless of
what the detach does?  For example, the detacher could run
bpf_link__destroy() in a thread and read the uffd message after a bounded
wait, so that an unfixed kernel gives a failed assertion rather than a
system-wide fork() freeze.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49714871859
--===============5806181763994620647==--
