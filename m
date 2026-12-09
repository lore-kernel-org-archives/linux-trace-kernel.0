Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791264;
	b=pWfA84oOu/TYvHuoBBZm7wvjts5sy/45ZBR8DuncZUl/Kf9c6v7sI/IZCPhek5I6SwMw
	 ze2pWGhT3Xbo0l50shsIQbcWhSCVtaHcSIksd2Hfxr/U0pLe6faEas1KMS1uDlhJVp6qQ
	 QmQQbR5Tca0Sqft4kb+0d4Vr5/7+1a+4nP5cgJu/1O+qJfIzwBTgdzkonFeErGUtZet40
	 gxjwXtbteMx0Y5+bNcNHOwlOOAMDaVH9IDqog54r6nXQ7sR61lSJB8vV7jiDyYw/m4DJz
	 HXd1RasIvC/8yA/weu1R9LfNNVDOnpEaXxWrhrF+vUtQGgoaoCsQ4TKqoEjswAWB+mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791264;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xgcNvw98o4ed42805iJrx0EPo8100b7RIiKnDwoEhAo=;
	b=ORq23houbNJ1zLKlrGbuMk2yl+QKKzAdSQserBIU12J1/WyscjyMZUGMizApWPO98lwu
	 WtBYMLAzObbu25cJbszQq1gb/TO1phmKy4l10tRohbKyGCmYjw3bYAueDAlWxlJ2WkgQ6
	 So/P3iq/p7HtPvtickNniIalVEPYHsWdxknlU/ArcmP1sNoFED4i73a3iFt4EsCBoxviB
	 vLHWHo+KhiEENIfaqVC3HK42TTqVBaLQnRmpQ1am68v4mTaVypO09lCVoK3TAbbAFAhGs
	 D3WqCqkvkLfWAqBgTtNHhMHls2oHJiG/8NzLjGeTNCKszen0jintmSUThm08irFikZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TY1850OW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEAC3606A31D;
	Wed,  9 Dec 2026 04:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TY1850OW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2993B1F0092B;
	Wed,  9 Dec 2026 04:41:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796791264;
	bh=xgcNvw98o4ed42805iJrx0EPo8100b7RIiKnDwoEhAo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=TY1850OWRqEg+OXROREr42H1FqhNU+D2JQj+raSGyWWVN4sP9WSSgYpnJwfPBsU64
	 mf5/jwrHZubu/oT4cr7iix3h6HA9eyggKVQYXeZpZECp/4PnFoViuqRLa2/L7174Gz
	 CfvwNmG1QpCDMIc2QJoVAFNaLIKJ9ZUCtaMi7UnY=
Date: Tue, 8 Dec 2026 20:41:03 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Shashank Mohan Jain <jain.sm@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Matt Wu
 <wuqiang.matt@bytedance.com>, linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] objpool: fix nested pushes from NMI context
Message-Id: <20261208204103.617761328555faf7c9784883@linux-foundation.org>
In-Reply-To: <20260928084125.67104-1-jain.sm@gmail.com>
References: <20260928084125.67104-1-jain.sm@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 28 Sep 2026 14:11:23 +0530 Shashank Mohan Jain <jain.sm@gmail.com> wrote:

> objpool_push() runs with interrupts disabled, but a kretprobe that
> returns in NMI context can push to the same per-CPU slot in the middle
> of it. With rethook-based kretprobes (and, before v6.14, fprobe) this is
> reachable since kretprobes moved to objpool in v6.7. The nested push
> publishes slot->last past the unwritten entry of the interrupted push,
> so a pop on another CPU can take a NULL or stale pointer, which hands
> an object out twice and loses another, and slot->last can move
> backwards, after which a pop on the owning CPU spins with interrupts
> disabled.

Thanks.

The problem is real, I reproduced it in qemu and confirmed that the
patch fixes it.

> 
> ...
>
> Testing is described under "---" in each patch. In short: KUnit on UML
> x86_64 (4 CPUs, 3 runs before and after, plus 1 CPU and CONFIG_SMP=n),
> W=1 builds for x86_64 and i386, checkpatch --strict. Not tested: real
> NMIs through a kretprobe on hardware, weakly ordered architectures, and
> performance in the kernel.

I tested NMI kretprobes and emulated aarch64.

A/B testing summary:

: With both KUnit test patches present, the x86 control kernel without
: the objpool fix failed the local and remote cases in two fresh runs.
: Each remote run handed out 30 objects twice and lost 30 objects. With
: all three patches, three KUnit cycles passed without hidden entries,
: double handouts or lost objects. A real PMU NMI kretprobe return pushed
: to the same pool during an outer push on B. An instrumented run reached
: the reservation window without corrupting the queue.
: 
: On B, injected failures in objpool_init(), KUnit cleanup-action
: registration and popper thread creation each reached the intended
: error path. Cleanup completed with no worker left behind. Both KUnit
: cases passed on an emulated two-CPU AArch64 kernel; this does not cover
: every hardware memory ordering. There were no unexpected KASAN or
: lockdep reports.

The performance cost is minor:

: Using BPF bench trig-kretprobe, five confirmatory runs measured
: 8.235 M hits/s without the objpool patch and 8.138 M/s with it
: for one producer (1.18% slower). With four producers, the medians
: were 31.269 and 31.130 M/s (0.45% slower), with no scaling loss.

I have a -fix patch which addresses the Sashiko things.  I'll send that
in reply to your [2/2].  I'll then package it all up and send it out
for review.
