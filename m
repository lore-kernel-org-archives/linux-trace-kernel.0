Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682507;
	b=aOrysQgGGsiJUJY9cm4HZMgdnVkmO/JDCzWUHChO/D0XhyZD48EYZ+7nbSQgGP8NsRGg
	 glmAktmCUouy3PyfPRM1yqmPUe3OxQzy1IgBcPn8XO/O2+cfO/HVmvBxOJZsT+rR0x1SP
	 1WD+xTH19NrpoFcwoIFpdIo+9rK9Pe4RMrZs77Eo0+tOpDZgLvaxSASUV8mcJgXBP0Bzm
	 XEH1C3B26JmLt04FYQFPmXqMFAWjXlPbN6UP2bFAqHsx7sfnww6OVTiOeN5oAKfuumJCt
	 y1y1/5uvAvThb/aRgZVnOwGPWfHlOqM2553ZF6khMlg70rnBaTMNO6YqWbst/1wizLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682507;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tZ3bQfX9fASzViYHUicPRzg8ORcQs+3FpvQLf7yZVs8=;
	b=BPDfpBe4Wm02aycjoR102aSEEqEYg+e1iDL2jZCYFbIN6CBTew5jnlMwP04uCVIukWdW
	 qXR3Mh40vlftoipzuDeNGjSNbfcDlOX8jpff5rq6Qu8p7f1UFPNoCxa45cAvhtIRTfEUO
	 NqoiXyxMYvNSWW3YspslospvCt7wlAyhzGmGmuxFyO5NCq4hFvVTiG2ZK0zd2afSU3ftr
	 TWEzM4e0ziu6Xs0FxgIjfYu0w+qdw+lo4tFxJRf18kVYSdLB5bEunTYsnac7H60uVve2i
	 s5EwJs+J+bGmORXOZZ7QdHKk4wA8eRVxA0F9JGQ9dnx1+k710K8/4yfNoM1+jwUPdHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzMgy3yo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6463C606A338
	for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzMgy3yo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 453551F000DA;
	Sat, 19 Dec 2026 12:15:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797682506;
	bh=tZ3bQfX9fASzViYHUicPRzg8ORcQs+3FpvQLf7yZVs8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SzMgy3yo87p3gdRI6oaIAvkx+miJRmyi5PqYzFqGjvJcuFAb7Nhio66XTbMr1mzYu
	 xtGi+mYNbLJ04/R27vS/zk3ua2iiFvpPgMOfntJy8NGHUe3+uQUyxzWp84M1mZwh5s
	 rzqVByHKW4rQUwEf0XarbSJ93M8kuX2rCmEBcv51ZqAmR2ao6g3VgYvOd+w5iRvi0Z
	 aKaQ5/ZYNOOu4eGRHAiyLjHI1197l94WweHOGsRYneXQlKcNkuOsdGXBjI6Rp4iGai
	 TFPwVfZPBsQCeZNiL+YSCYrHZ6q0Mf/anR0dmdUyWakSo4vS+2U6facba3fgo5EIW5
	 Crxmd8T51Q/sQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: "Weiming Shi" <bestswngs@gmail.com>, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v7] ftrace: Finish removing subops after a hash update failure
Date: Sat, 19 Dec 2026 21:15:04 +0900
Message-ID: <undine-1797682504980085998-05c7336cac4e579f@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-278541@kernel.org>
References: <20261218191904.1532531-2-bestswngs@gmail.com> <sashiko-outbox-278541@kernel.org>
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

On Fri, 18 Dec 2026 19:38:35 +0000, sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] fprobe: deferred graph cleanup causes double RCU wait on
>   unregister/re-register
> --
> 
> commit 833b05a1a7a3f847feb72b49f615168720b485cc
> Author: Weiming Shi <bestswngs@gmail.com>
> 
> ftrace: Finish removing subops after a hash update failure
> 
> This commit detaches removed subops in ftrace_shutdown_subops() even when
> hash rebuilding or updating fails, initializes rebuild_hashes() outputs to
> EMPTY_HASH, and splits unregister_ftrace_graph() into start and finish
> helpers so fprobe can defer the RCU grace period and filter cleanup to a
> workqueue.
> 
> > diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> > index 7b34a0fc8e6c1..2bb1e34f67946 100644
> > --- a/kernel/trace/fprobe.c
> > +++ b/kernel/trace/fprobe.c
> 
> [ ... ]
> 
> > @@ -282,8 +310,11 @@ static int fprobe_graph_add_ips(unsigned long *addrs, int num)
> >  static void __fprobe_graph_unregister(void)
> >  {
> >  	if (fprobe_graph_registered) {
> > -		unregister_ftrace_graph(&fprobe_graph_ops);
> > -		ftrace_free_filter(&fprobe_graph_ops.ops);
> > +		if (unregister_ftrace_graph_start(&fprobe_graph_ops)) {
> > +			fprobe_graph_cleanup_seq++;
> > +			fprobe_graph_cleanup_pending = true;
> > +			queue_work(system_dfl_wq, &fprobe_graph_cleanup_work);
> > +		}
> >  		fprobe_graph_registered = false;
> >  	}
> >  }
> 
> [Severity: Low]
> Can queuing fprobe_graph_cleanup_work here cause two sequential RCU grace
> periods on a synchronous unregister_fprobe() followed by re-registration?

Yes, but it seems to be enough small chance, and just takes a bit longer
time for waiting. I think this version is enough acceptable.

Thanks,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
