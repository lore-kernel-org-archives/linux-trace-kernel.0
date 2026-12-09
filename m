Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782414;
	b=XQar7VdC9tsfouDREc1UklOcsiRQI6kljDzz2vZOS3cSizBEwgehlrqwMiFxM1R8KS7J
	 HRywp71Vha8iMjS7IVLFvoLI/SU1peCOYlJeb59p3onBHAeGh4kseM+3gVNJwy0GFuJ/8
	 rHW+oYT2n4PzlhZEk1WjE8V2Pzgur4BkFbqjyVQnWAGMm1SEHkkJfiKRHpJ9e+RRk4FMN
	 s0OaIF1dbMv5nNAvbak3xOX79vFX7FWgTbOx90xAprUiwnxbsPr0966tf5UpiHNwNk/ju
	 EW1XUdacWg9qtxHOMU6vzMNKmy2oGInKHtWyi6fyEmLFyHAycARXMslPAkdNpAJqUEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782414;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=keuJrPV6zg6UypXd4yzonSZCHo9fmPMBzOOJN4t8nfc=;
	b=Vb+3Nz3xdHXIEJjFlEdH9yIUAcCsucl3FtCmjy4v71cBNpOdFfJERtebS+uhTNj0z1Ck
	 cgF/V2qJ++sWADmWGQDqaCU5BJ/HxYCoMQuSCG75evVJfFeikD7F5CzTTJGDCCadS7TTM
	 vZzJJHJgElA0kOXnFEiB8/cctMmXEGYgFQL6+X/taz3dhTs1a4RrE8Cac5eSap6rOxXu3
	 WHcymiNlTLYOgyrPYyitE5+h5lx/+mN7OCPOSj98awk8mYaKLyCW/qFi00wUYWeFcCHsr
	 EK+l+lN4q8vPCYCxwqtGCWHgSKo765l5NkSttahxUrPu9FomJVnOtx8GIrRpp5bTSPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WpRo+xW7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 866DA606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WpRo+xW7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 511531F0092B;
	Wed,  9 Dec 2026 02:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796782414;
	bh=keuJrPV6zg6UypXd4yzonSZCHo9fmPMBzOOJN4t8nfc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WpRo+xW7X6++t5y1+yvAzy+Kf7QnVc7IW1aNtPfiWftXi8iODtsiw3lgG+PsvTAzb
	 KTYaMsfY5+AtLag8gV0Tz1TvcUA+nZJDzFMbMnJc2/60VdaT2E6TiFWwSCGDY3JMeU
	 znDM9EJI42LnAfjL5ZkC5ZiU+w0HqlEFxhviBcg8SfyHqv09R6slVhq8KpevA9jtRU
	 GXkhNLtexHUsDMVw0pBSKkFl9oWEy4iLAtBvIx5e8+4RBMy+an9KvdL2sm7PbzFwFS
	 RZHO40eGAFeqrGqkm9qfbNeJ+0tmei9Bobxh0Mwfu2Fl1nIBIAzStN+si24cfe4w6b
	 2SqNiFej0qtog==
Message-ID: <sashiko-outbox-257837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] kprobes: Cool optprobe when dequeuing from
 optimizing_list
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261209014332.61784-2-mhiramat@kernel.org>
References: <20261209014332.61784-1-mhiramat@kernel.org>
 <20261209014332.61784-2-mhiramat@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:13:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] kprobes: quadratic cooling_list scan in unoptimize_kprobe()
- [Medium] kprobes: optprobe_dispatch_generation() misses unused
  cooling_list probes
--

commit 531c467d225f3a14b83f10bd10131fa2d40e00f1
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

kprobes: Cool optprobe when dequeuing from optimizing_list

This commit changes unoptimize_kprobe() to move optprobes dequeued from
optimizing_list onto cur->cooling_list and kick the optimizer instead of
immediately removing them from the list, ensuring a Tasks RCU grace period
completes before the detour buffer can be freed.

> diff --git a/kernel/kprobes.c b/kernel/kprobes.c
> index f14f7ff45961c..9aa0635d0ec58 100644
> --- a/kernel/kprobes.c
> +++ b/kernel/kprobes.c
> @@ -1036,10 +1036,18 @@ static void unoptimize_kprobe(struct kprobe *p, b=
ool force)
>  				list_move(&op->list, &cur->freeing_list);
>  				kick_kprobe_optimizer();
>  			}
> -		} else {
> -			/* Dequeue from the optimizing queue */
> -			list_del_init(&op->list);
> +		} else if (!optprobe_queued_freeing(op)) {
> +			/*
> +			 * Dequeue from the optimizing queue. Because
> +			 * KPROBE_FLAG_OPTIMIZED was already set, tasks may
> +			 * have been redirected to the detour buffer via
> +			 * setup_detour_execution(). Move to cooling_list so
> +			 * the detour buffer is not freed before a Tasks RCU
> +			 * grace period completes.
> +			 */
>  			op->kp.flags &=3D ~KPROBE_FLAG_OPTIMIZED;
> +			list_move(&op->list, &cur->cooling_list);
> +			kick_kprobe_optimizer();
>  		}

[Severity: Medium]
Does moving each dequeued probe onto cur->cooling_list introduce an O(N^2)
regression during batch unoptimization?

Before reaching this branch, unoptimize_kprobe() calls
optprobe_queued_cooling(op), which linearly walks cooling_list across all
generations, and now also scans freeing_list.  As probes move from
optimizing_list to cur->cooling_list, each probe walks all prior ones.

In unoptimize_all_kprobes(), this runs under kprobe_mutex and
cpus_read_lock(), stalling CPU hotplug and concurrent kprobe operations
when many probes are queued.  Tracking queue membership via a state field
in struct optimized_kprobe would keep these checks O(1).

[Severity: Medium]
Can unregistering an optprobe on optimizing_list now require two Tasks RCU
grace periods before it is reclaimed?

During __unregister_kprobe_top(), unoptimize_kprobe() moves op onto
cur->cooling_list before the last child probe is unlinked.  Because
op->list is non-empty, kprobe_disarmed(ap) is false, leaving ap hashed
with kprobe_unused(&op->kp) already true on cur->cooling_list.

optprobe_dispatch_generation() only processes gen->unoptimizing_list and
never checks gen->cooling_list for unused probes.  They are only unhashed
and moved to freeing_list in optprobe_finalize_generation(), forcing a
second grace period before do_free_cleaned_kprobes() frees op and its slot.

Because OPTPROBE_GEN_MAX is 2, this extra generation also occupies the
optimizer pipeline for another Tasks RCU grace period, amplifying
wait_for_kprobe_optimizer() latency and optinsn slot retention under probe
churn.

Unhashing already-unused gen->cooling_list entries and moving them to
gen->freeing_list in optprobe_dispatch_generation() before call_rcu_tasks()
would let them reclaim in a single grace period.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209014332.6178=
4-1-mhiramat@kernel.org?part=3D1
