Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372549;
	b=Ks4T7xaH7vJ4VxF/Kyf4ndbhz2ohixLiNLFwFjMs+DTnAZkujZiKN65F7gk5cfilYrsm
	 kOOE4bbdhOKho6kY5Ncn6yx6G4USczu20H/yLwi3UlsOwY8VotkDkohGEAJAiOC982Xwr
	 dwuEYCX+02IeaBPVbszi8JI3qFaubtyO7e+kUvYDcAoJPc9rl+ksvwypHOIBP+Vx58VFN
	 oc75zFthnaULklyu1n9JCjrzm2WcAhczrqAeoPgELbwjM4z21ufi52LEXG5ZNquiMJD5N
	 TkNGN1lA2bOhQEWV/bK1o+8+bxAmDU8g+8dD/YdKMFRNhkSdOeNatVKqKQ4jDUKO+Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372549;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LRThWKnkgr89kfvwnd2sCr5fMwxsjKL2NiK6eI0x9k4=;
	b=BFiPHj72MPaaWKUTvnU1/iNuo6TbghVNrPAkIs53adTMrT9ChSj1BWkvzbujDtzQi+ZU
	 MscTZbYomGp9pMPZzg/vKCdEs5XaVI6r+YNAIZsXgOIrqmQ0pNNtyK3ySjLolVHInU0FW
	 XuTEEJlZk1Tjg+g0ctRGPTaHTU3xk7+g25/GiLR4ULX6bG+xChY/eVHEeIMgJSqV2loMt
	 Guudp+rx0T3ElTD787cAl3gXIVYUeiXyyCEBBeg6O14WVCt5JSf6nji8v5C3hxMusUg+/
	 C13rmDKbjAB70xXQByQe99Vg75m54wbzJB7er4K9l6b3f00puPQ9xbx7hSE+ygKOVaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IvCKOdhH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48727606A329;
	Tue, 15 Dec 2026 22:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IvCKOdhH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95E001F00936;
	Tue, 15 Dec 2026 22:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797372548;
	bh=LRThWKnkgr89kfvwnd2sCr5fMwxsjKL2NiK6eI0x9k4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IvCKOdhH8TqCW3rlvfH2VMaPdWiqyOUfoPc73+jVpENP7o7ztBhRios1goNnLWjkk
	 ACWeuvtj4p91ftbcPe2hLAIEoRXawuJkIHx4gZriKmO8ZAt8sg/O0fGYFW5TO5CcWa
	 D/W+kU21bpWuyFEmz2v902GPynt8tzxuLIYb4cum4p4Amnxi981FSBm8/gm9ft+Gy0
	 Af5Tv20xWxlAPuEkBY5/mrnUgBkGt414bfKG2poQVz0FCCArJns+/jrTgVLdVS2+Wp
	 edgTaGIO3PtBYNzhFPL65yvc7OhngDzCLXObtVpPkDOT4Q2XmcSzkb39/Yvn3yScSq
	 o2/CxJ3ODxQjg==
Message-ID: <sashiko-outbox-271505@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 2/3] bpf: Remove inherited uprobe_multi
 breakpoints outside the target
Reply-To: sashiko-reviews@lists.linux.dev
To: "Odin Bjerke" <od.bjerke@gmail.com>
Cc: bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261215215837.43356-3-od.bjerke@gmail.com>
References: <20261215215837.43356-1-od.bjerke@gmail.com>
 <20261215215837.43356-3-od.bjerke@gmail.com>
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
Date: Tue, 15 Dec 2026 22:09:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bpf: uprobe_multi return links never remove inherited child
  breakpoints
- [Medium] bpf: uprobe_multi_link_handler() runs filter unconditionally
  on target hits
--

commit ffcf12afdd21a89d8623098f4c0bc2fa0e4aae61
Author: Odin Bjerke <od.bjerke@gmail.com>

bpf: Remove inherited uprobe_multi breakpoints outside the target

This commit makes uprobe_multi_link_handler() return UPROBE_HANDLER_REMOVE
when a pid-filtered link's filter rejects current->mm, so breakpoints
inherited across fork() are removed on the child's first hit.

Link: https://lore.kernel.org/all/ahNzlAfUnymDDGOR@krava/

> diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
> index a098307c63e1e..1cf56dce128ef 100644
> --- a/kernel/trace/bpf_trace.c
> +++ b/kernel/trace/bpf_trace.c
> @@ -3225,6 +3225,14 @@ uprobe_multi_link_handler(struct uprobe_consumer *=
con, struct pt_regs *regs,
>  	int ret;
> =20
>  	uprobe =3D container_of(con, struct bpf_uprobe, consumer);
> +	/*
> +	 * A child forked from the target inherits the breakpoint, but the
> +	 * program never runs there. It's a pointless trap, and we should
> +	 * have it removed.
> +	 */
> +	if (uprobe->link->task && !uprobe_multi_link_filter(con, current->mm))
> +		return UPROBE_HANDLER_REMOVE;
> +
>  	ret =3D uprobe_prog_run(uprobe, instruction_pointer(regs), regs, false,=
 data);
>  	if (uprobe->session)
>  		return ret ? UPROBE_HANDLER_IGNORE : 0;

[Severity: Medium]
Does this miss return-only uprobe_multi links (BPF_F_UPROBE_MULTI_RETURN)?

In bpf_uprobe_multi_link_attach(), return-only links leave consumer.handler
NULL and only set consumer.ret_handler and consumer.filter.  When a forked
child hits the inherited entry breakpoint, handler_chain() leaves rc at 0
and clears remove for the whole consumer list.

The child then keeps trapping on entry and return (arming
prepare_uretprobe() on every hit) and blocks breakpoint removal for other
consumers at the same address.  Registering an entry handler for return
links would fix this, taking care around uc->handler && uc->ret_handler.

[Severity: Medium]
Can this avoid calling uprobe_multi_link_filter() on target hits by
checking same_thread_group(current, uprobe->link->task) first?

uprobe_prog_run() already performs that cheap pointer comparison right
below.  Calling uprobe_multi_link_filter() unconditionally adds an extra
rcu_read_lock(), reads signal->thread_head (which shares a cacheline with
thread-lifecycle counters), and reads t->mm on the first live thread.

In multi-threaded targets, t->mm sits next to scheduler-hot fields in
task_struct, so worker threads hitting uprobes across CPUs bounce that
cacheline on every hit, and walk multiple entries once the leader exits.

Gating uprobe_multi_link_filter() on !same_thread_group() avoids this
regression on all target hits while preserving fork() and vfork() behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215215837.4335=
6-1-od.bjerke@gmail.com?part=3D2
