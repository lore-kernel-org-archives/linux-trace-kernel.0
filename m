Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076267;
	b=dopWfNRc8mGAcJeKIyyyGr3fVkxazsYLbLurT5942ivHsrEv9NTdGptRn/1tgvjPQpnj
	 SqVzLU0wMMT6JA0lOzwmWgKXNZHR+AM4f0Jxgz47w77F+BbJrmllvz/edykhz7EeuVoNg
	 pWCDckEUde+MAovfQqJpQpGsp4sR1O7NAJdefEY66ioAhiPP4+n65/ot81tpRSe9/G02W
	 TbhJRdSNR9mchlkS4KPhTaeVHtHN5yfFHkFA09zK/zghMz85nLQAkF7ntJL5NTWyUtmwb
	 XK93S3HweHiL8QwfI5p6ZYQPhtLFitoEyHum8HQW/rG8G3mvoR5AzksJb/K1b0c9uyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076267;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hpjvP3tD7jPMxMQYYpDFINrrtZaO0MGnjBCzjcTMyWw=;
	b=4KCXr2J6KwJk4nFkdAI9WGGU1GPu2agipYU1tgdDLsK4oV7bUD/oJtaVRXZPbGFg9lPF
	 Cqn0JpCwA9j7M7FR4sQE2SsjLdpd0683luJPqGy3HYDfP6mBwVAkRw0L370v2MIiP35Ur
	 TiG6e2WANesQXZh+UQZgk6oSxOLweZNp77CCX/Q1JcRrk+ZJI3iicNqWMqf93gK3Tga7I
	 JKx4FuhOxcAG3B9OzlXJbkSkqUsSKN98yYsOdoF5l8aaq+17KwySaN6kDBGR7OARZCdVD
	 WrKKJgR7rTQXtuxb9rHHYnIzx2w/raDaGjiLHVVyaDdJNGzzmzgkWa3Fm3wYFJlc3ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Pb/5yw/t";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA87606A31D
	for <linux-trace-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pb/5yw/t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E2421F00936;
	Sat, 12 Dec 2026 11:51:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797076266;
	bh=hpjvP3tD7jPMxMQYYpDFINrrtZaO0MGnjBCzjcTMyWw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pb/5yw/tTe2pPDTrO0q/TuoMWxAGuVvael1VJumdRrHcNDV6y2Hrzy2kkPdYsgajs
	 LBcdldJKudU6fhZ5ukhIfuLoECw5udu11uj2ZZY2o1DZKQUuAnPOqjGhaImhAmueCv
	 N2YecSvW5WTRRcIRuYexx7rfJrNdAAHeT6SqxC+jaZcshNquf2xUrNRyGi15MXCvnt
	 OzhEbXWXwO/BTICvAfVMgf4nBWSK+DwLdlOgBe2XuM3nK+b+urPT0C/zPjbQDRKZzH
	 T+Cz6twx6UIRGsHaPZrxaLwieB7nDvhv7TaO0SUtTPu/4byVM8OWM66wfnKgcDZ4Nq
	 LDybMFUpTZW+A==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v5 1/5] kprobes: Cool optprobe when dequeuing from optimizing_list
Date: Sat, 12 Dec 2026 20:51:04 +0900
Message-ID: <undine-1797076264669695599-fb0898a96b6e92ea@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-263904@kernel.org>
References: <20261211154039.55657-1-mhiramat@kernel.org> <20261211154039.55657-2-mhiramat@kernel.org> <sashiko-outbox-263904@kernel.org>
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

Hi,

On Fri, 11 Dec 2026 16:05:27 +0000
sashiko-bot@kernel.org wrote:

> [Severity: Low]
> Should the Fixes tag cite a30b85df7d59 ("kprobes: Use synchronize_rcu_tasks()
> for optprobe with CONFIG_PREEMPT=y") instead of 6274de4984a6 ("kprobes:
> Support delayed unoptimizing")?
>
> At 6274de4984a6 ("kprobes: Support delayed unoptimizing"), CONFIG_OPTPROBES
> depended on !PREEMPT, so tasks could not be preempted in op->optinsn.insn
> and synchronize_sched() was sufficient.
>
> Preemption in op->optinsn.insn and the need for a Tasks RCU grace period
> before freeing optinsn slots were introduced by a30b85df7d59 ("kprobes: Use
> synchronize_rcu_tasks() for optprobe with CONFIG_PREEMPT=y"), which left
> unoptimize_kprobe() dequeuing directly from optimizing_list.
>
>   Fixes: a30b85df7d59 ("kprobes: Use synchronize_rcu_tasks() for optprobe with CONFIG_PREEMPT=y")

Good catch! Indeed, preemption inside op->optinsn.insn only became possible
after a30b85df7d59 dropped the !PREEMPT dependency.

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

