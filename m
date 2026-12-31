Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687236;
	b=f8SudEKQSDPbKaxU1K+J+zYR8t32Q1EyrVvQzNGvl5txXkdzx0sGTg3f4A+qIA0X4RbE
	 jJdmdmEld9K7RFRzZDnXaNgBtpF2PfpuhK/njjklqMhZ/molpuJBWyB2FLtJCRcrv747C
	 sEtlEqsB0X0SRbWlt0ndGvWCDpoe+s+imWsIZmp4y3tuiNJai6sfLQwOB6KTwKfZ0Mchf
	 sHck8TwEhftKnQDAhiIxhpcpU23afE8hxxEtK6ymzlgFYjwXjPOW6y93o2L/HaESJGIrY
	 3hONsL+7R3GEpfvGyZeuPZjFX/T/4RghJpFJvEMOkXj+vmfFR/LHfDunqtVP6klGI6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687236;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ujfD+EVSDu78zvP42usnErXhvsd/ZF2v5qi18WgrbIk=;
	b=II61k77Hk30Ix3VIVdpKaA0wSD+XN5YRsLqLN0n9r7KI7jMHtEyd9y4wGvoFSxHXcs8w
	 M4iNxAaX+S1vtMGuxBSCcfwj9v+m1j07K2g5UpqLqUUzOxcN054bIrKgyvBOrp28Xj0t7
	 svDW3tqSGEpfUBgxVdVCts0GSPEZF/iMl0P8VZI55U8fnhg5Mq1I0lzB0EUOIaQ5m75kt
	 beLZvPMRmJdtNTwXhwqJ+mIdMBv9eBxOzTnJKoAWscJYsei4uyheRoT4jFwWl23g6/jUU
	 PLqevC/IdelYdq1CCpxZCZ2Ai+jicaqqahhQexkVh4fOMHldW5yxQyjyIJjPmnv0IBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtPPjfOT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D64606A31F
	for <linux-trace-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtPPjfOT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDDC41F000DA;
	Thu, 31 Dec 2026 03:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798687236;
	bh=ujfD+EVSDu78zvP42usnErXhvsd/ZF2v5qi18WgrbIk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QtPPjfOTtbHR/BTBPagXC6LhE4O+PTt4KoBwV+e4MaS+hcpaun2Mdfn3mebNAuOpQ
	 IZfHpHigKRwNzVoiuNoDNfFYhvrK1c3y46iMLMXzbG8TbUg7be5enUIG26fFbV8X2r
	 945nRGvLUkziPMHQTuKZQ3dzCo7zaA0D/49sVWwbzR5GW3bNGc586qP51XIYrZ/MUB
	 q5tnxjQ3sD1/hxXuHKxMainuwn/1sFwl/T6k/3cIUejJD+S6lnnlCBCPsBtIW+9cWG
	 V8M8M5XcFDAD/VuBYKKW4SxNWT0tB/j3Qz3N6uZODa9dCsI/hPQA7f1OPkcNB5YwYR
	 S5HwTR1fiQ+TQ==
Message-ID: <sashiko-outbox-293525@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] function_graph: Check the depth limit before matching
 graph roots
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qijun Xie" <xqjun0315@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261231031110.515885-1-xqjun0315@gmail.com>
References: <20261231031110.515885-1-xqjun0315@gmail.com>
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
Date: Thu, 31 Dec 2026 03:20:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] function_graph: Fixes tag cites 12117f3307b6 instead of
  5cf99a0f3161
--

commit a9a8d850c86cfcab133bc562e06287fbaf16486b
Author: Qijun Xie <xqjun0315@gmail.com>

> function_graph: Check the depth limit before matching graph roots
>
> Two function graph tracers can share a call depth but have different
> function filters. If one tracer accepts a call, the other can first
> match a graph root in a nested call at its depth limit.
>
> For example, set max_graph_depth to 1 and set_graph_function to
> __x64_sys_dup2 and ksys_dup3. Trace ksys_dup3 and __x64_sys_fcntl in
> one instance and __x64_sys_dup2 in another. A task calling dup2() and
> then fcntl() can leave an unrelated fcntl() in the first trace.
>
> ftrace_graph_addr() sets TRACE_GRAPH_FL for ksys_dup3, but the depth
> check then rejects the entry. No return callback will clear the flag
> for that instance, so subsequent calls look like nested calls.
>
> Check the depth before changing the graph filter state.
>
> Made with an AI coding assistant, reviewed by the submitter.
>
> Fixes: 12117f3307b6 ("function_graph: Move set_graph_function tests to sh=
adow stack global var")
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>

[Severity: Low]
Should the Fixes tag point to 5cf99a0f3161 ("tracing/fgraph: Fix
set_graph_function from showing interrupts") instead of 12117f3307b6
("function_graph: Move set_graph_function tests to shadow stack global var"=
)?

The cited commit only moved the graph-root flag from current->trace_recursi=
on
to the per-gops shadow-stack variable without changing the evaluation order=
 in
ftrace_graph_ignore_func().

The earlier commit introduced the side-effecting flag update in
ftrace_graph_addr() before the depth checks, where an interrupt hitting a
set_graph_function root at fgraph_max_depth already leaked TRACE_GRAPH_BIT.

Citing the later refactoring prevents older stable branches from automatica=
lly
picking up this fix:

  Fixes: 5cf99a0f3161 ("tracing/fgraph: Fix set_graph_function from showing=
 interrupts")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231031110.5158=
85-1-xqjun0315@gmail.com?part=3D1
