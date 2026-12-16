Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447427;
	b=3NnThe4HChuxHM6GlGGSVEB6EI7mz7k3fZObNaynFDBoLnHqxvoNFyqlNrEmaqOmF03S
	 40NL81NCYEWg5QmziYeqpO48Thfmit0R98AjR5gbCiPpC7ci8gjaBPFxdNx1JUTjbz8R3
	 5pDHkTFA7MNsbgu2P8LZ4ya4ej8CBEyCne61VUGgwzhZSfw7pPgbjA/ee4SqXku435LyV
	 Wu439ZoFqC0owEVF2y4/53vP9ZUF66nUvsRXVPH6NvFAS28Hk0wJq5ihZZ/FH2ta7pYFU
	 x3BWzQFEtLOkycCTJdgnXJaqUHkKuF3rt2dEbKgo/pHZY+EmcVFjjuxaDjwcqNotE6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447427;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ca+UOiGhcDCEuSWqPKYwumyCZqs+KnNlEocSrDCc7Us=;
	b=MOwsnO1ETTL0MYJQd7kJVKNh3stegzAWhCrC5ZXK9RC3Pd1hLhe0RfwXdam8ByW2AhFK
	 qvZvz6YIii9doZXFzK/VNbDjOViH6O4hAY8E3BKYq77p9xsLVApnb+geQ6RvWeSRDdfMs
	 40WF+pobsuWtcsQIZrF7QKadXJed7FJw4QlnSm5XLvbARMhXFnxiaBaS36TuQ4WVKYStu
	 08BchJty+SjF1KcZdvMsUrjp/ddfn1GNzm9BQJMM1q1qTINUSMNGq4aKbudPdM11T4XV9
	 WW1wLo4YEF2Be/SJq3g1jAbDRxyy/prrJez8+Q+mvEh2b/wxjdlzz2qXJ25oADhwLjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="WxcXj25/";
	arc=none smtp.remote-ip=91.218.175.223
Received: from mta0.migadu.com (out-223.mta0.migadu.com [91.218.175.223])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 257E9606A320
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 257E9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WxcXj25/
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eMe4M/zsECeht3u4YWqjbcnX9Pxu2loOOGfvJMEfLvg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797447424; v=1; x=1798052224;
 b=WxcXj25/2073UTHrEjs+lAB5ptXHGfSwP75XLpkq3LCO4Yg6c/ZwhAGqAEsQpKoNIQIXycav
 LS0gUAYmWY1J8QlVtSMfO7ZSQ6l1MIC3N2ahJyXqM1dGBwaBdb1I1bb0ckkXpn05W4mqTdzJtok
 4mcc+2nj2ABoQIsWPMooArvc=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 060422fa41b21b2d;
	Wed, 16 Dec 2026 18:57:03 +0000
X-Mizu-Trace-ID: 060422fa41b21b2d
X-Migadu-Flow: FLOW_OUT
Message-ID: <395d1d72-a90c-4719-ad31-7a3bd136e865@linux.dev>
Date: Wed, 16 Dec 2026 10:56:56 -0800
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
Subject: Re: [PATCH bpf-next v2 4/4] selftests/bpf: Test uprobes and fork()
 with busy mmap_lock
To: bot+bpf-ci@kernel.org, bpf@vger.kernel.org, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, oleg@redhat.com,
 peterz@infradead.org, ljs@kernel.org, jannh@google.com
Cc: alexei.starovoitov@gmail.com, eddyz87@gmail.com, memxor@gmail.com,
 mhiramat@kernel.org, jolsa@kernel.org, akpm@linux-foundation.org,
 liam@infradead.org, surenb@google.com, david@kernel.org, vbabka@kernel.org,
 hughd@google.com, kees@kernel.org, mingo@redhat.com, tglx@kernel.org,
 x86@kernel.org, gourry@gourry.net, martin.kelly@crowdstrike.com,
 andrey.grodzovsky@crowdstrike.com, linux-open-source@crowdstrike.com,
 linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 martin.lau@kernel.org, yonghong.song@linux.dev, mason@kernel.org,
 ihor.solodrai@linux.dev
References: <20261216034126.786115-5-jp.kobryn@linux.dev>
 <c1a3d948f48c2ec42be7d6660a154da9360b47d5ae63367659974878e086468a@mail.kernel.org>
Content-Language: en-US
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
In-Reply-To: <c1a3d948f48c2ec42be7d6660a154da9360b47d5ae63367659974878e086468a@mail.kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 8:27 PM, bot+bpf-ci@kernel.org wrote:
>> selftests/bpf: Test uprobes and fork() with busy mmap_lock
> 
> TL;DR: Test issue: the fork_inherit subtest may deadlock, freezing fork()
> system-wide, on kernels without the dup_mmap_sem fix, and rarely on fixed
> ones, instead of failing cleanly.
> 
>> diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_busy_mm.c b/tools/testing/selftests/bpf/prog_tests/uprobe_busy_mm.c
>> new file mode 100644
>> index 000000000000..b82f80d17e99
>> --- /dev/null
>> +++ b/tools/testing/selftests/bpf/prog_tests/uprobe_busy_mm.c
> 
> [ ... ]
> 
>> +static void test_fork_inherit(struct uprobe_busy_mm *skel)
>> +{
> 
> [ ... ]
> 
>> +	detacher = fork();
>> +	if (detacher == 0) {
>> +		struct uffd_msg msg;
>> +
>> +		struct pollfd pfd = {
>> +			.fd = uffd,
>> +			.events = POLLIN
>> +		};
>> +
>> +		/* Wait for fork() to stop at UFFD_EVENT_FORK. */
>> +		poll(&pfd, 1, TIMEOUT_NS / 1000000);
>> +		bpf_link__destroy(link);
>> +		/* Resume fork(). */
>> +		_exit(read(uffd, &msg, sizeof(msg)) != sizeof(msg));
>> +	}
> 
> [ ... ]
> 
>> +	child = fork();
>> +	if (child == 0) {
>> +		uprobe_busy_mm_func();
>> +		_exit(0);
>> +	}
> 
> On a kernel that does not have 2df4875c5ca8 ("uprobes: Replace
> dup_mmap_sem with per-file synchronization"), for example an older kernel
> or one with that commit reverted, can this subtest deadlock instead of
> failing?
> 
> The parent's fork() runs dup_mm(), which takes percpu_down_read(&dup_mmap_sem)
> via uprobe_start_dup_mmap().  Before the old dup_mm() reaches
> uprobe_end_dup_mmap(), dup_mmap() ends in dup_userfaultfd_complete(), which
> sleeps in userfaultfd_event_wait_completion() until the UFFD_EVENT_FORK
> message is read.
> 
> Only the detacher reads it, and it first calls bpf_link__destroy(link):
> 
> bpf_link__destroy()
>   bpf_uprobe_multi_link_release()
>     uprobe_unregister_nosync()
>       register_for_each_vma()
>         percpu_down_write(&dup_mmap_sem)
> 
> That waits uninterruptibly for the parent's read hold, so the
> read(uffd, &msg, sizeof(msg)) that would resume fork() is never reached.
> 
> The pending writer also blocks every later fork() on the machine in
> percpu_down_read().  The test_progs watchdog sends SIGSEGV to the main
> thread on WD_KILL, but main() installs crash_handler for SIGSEGV, and the
> TASK_KILLABLE wait in userfaultfd_event_wait_completion() is not woken.
> The run hangs until something sends SIGKILL to test_progs.
> 
> The same structure can also hang on a fixed kernel in an unlikely case.
> If the detacher's poll() times out before the fork event is queued, its
> read() returns EAGAIN and it exits.  The parent's uffd keeps the context
> alive, so the later fork() waits forever.
> 
> The fork_not_blocked and attach_not_blocked subtests fail cleanly when the
> behaviour is wrong.  Should fork_inherit also resume fork() regardless of
> what the detach does?  For example, the detacher could run
> bpf_link__destroy() in a thread and read the uffd message after a bounded
> wait, so that an unfixed kernel gives a failed assertion rather than a
> system-wide fork() freeze.

Makes sense. I'll adjust so calling destroy can't block the path that
allows fork() to be resumed.
