Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798268016;
	b=s+b50jla8QO8wIkz7nP8ZQFE8KDLKJQa96iTDANV1/F+HbzGTgB9ffk6cI7cS/OTP92p
	 xY1w9xXLGYI0FivmW1cjjpLp793tia7VYLltetNdNHlzowfP/Gkz7agt4bP2Z/l7i7Kq9
	 iTC/EVbHEmuoQ2wm17gL3BAdZ0gtZCuZkP2/BaEYDvumlWBMBHpayOVOQk9OPYxsPbWTI
	 dYbGeXW+p+gYem8a+BAVMNYOaSfoYu/uaOauG9r/pwCgPtE2W05on2lZTtdl4UQG4snBn
	 1XGdTFrkT0EaUihiwWHcwK+LJjkHBvMHKuu6vHndlM0qWZzKRCqDB24lNfUCsdDqkUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798268016;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4Nm8EkcKEiNUZSI21e2sZl1W15BgUiZr7MT+4KuTNc4=;
	b=G89AWt9RiKbcFgLqT9H+hKgnoubuSatVKfTB8pSScBzqOYHKR6kjifJ8u+jRhapV1IE2
	 KSoP2Y34ExnXiIRjdwHZIM5DVKnrYCJyMeIAwm/WRPv4Q+3k5xNLYX+Pmmt14vJwIEouY
	 c611rSQbp9qcjA2lBIRs3Vt9xHQzWRBjvUrPDSvnycVL6nlWRBP6LuPUlaixuagDB7Uuf
	 u4rHzkRklFQAYPD2SaTX16X/UutTH469Nxm03WyqoDp+46z1OYauG1X0Y7neL36WaN8MU
	 X7rrEm1/wU2iFv48nfjY/3XZbbsfy0S6M8UIT81+TYZfl82KK5wr+/xCy0HFlO4JQbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPbNcNiS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 408F7606A31A;
	Sat, 26 Dec 2026 06:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPbNcNiS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8CD11F000DB;
	Sat, 26 Dec 2026 06:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798268015;
	bh=4Nm8EkcKEiNUZSI21e2sZl1W15BgUiZr7MT+4KuTNc4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FPbNcNiSX79GVPUbp1Gkrbf/n6VxRTUF3wDB0SEpodNjOuEjElgbNSTq2mAWiWaUM
	 t8ad6sEqwCsrf/ukVfpnufBgZo81ULAH+YmoDmkV7vOjmtmGVmYbF4eA9+lyF+BGTK
	 YMa0JtUUVo0IX6UJVGwjjpOxRDKATm11tX00ouowL9O1EHcdBx7NMjEf2/mwQgRF60
	 NefQXnghUZdK+BvSV4YETBWZ7nu5ATNq3ABK8CVtPoLaGosFqHbMcrVoTV1j00mUfG
	 5MLkj0xa/iOu10AiBzUQnO1+aY8OYOFjgxEFR0y46/xeU/7M+i+lDLXgQSuQdAywX0
	 Md3xk3DvhkxSw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Cong Nguyen <congnt264@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC] tracing/fprobe: syntax for filter, notfilter, and symbol lists in fprobe-events
Date: Sat, 26 Dec 2026 15:53:33 +0900
Message-ID: <undine-1798268013055130309-dd9171ee83321c1f@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <undine-1798267645983382098-f6e5c6f87fabc804@undined.local>
References: <20261225081812.364728-1-congnt264@gmail.com> <undine-1798267645983382098-f6e5c6f87fabc804@undined.local>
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

Ah, sorry I mistyped to send a draft message.

On Sat, 26 Dec 2026 15:47:25 +0900, Masami Hiramatsu (Google) <mhiramat@kernel.org> wrote:
> Hi,
> 
> On Fri, 25 Dec 2026 15:18:12 +0700, Cong Nguyen <congnt264@gmail.com> wrote:
> > Hi Masami and Steven,
> > 
> > In kernel/trace/trace_fprobe.c, __register_trace_fprobe() currently has:
> > 
> >   /* TODO: handle filter, nofilter or symbol list */
> >   return register_fprobe(&tf->fp, tf->symbol, NULL);
> > 
> > Both register_fprobe() and fprobe_count_ips_from_filter() already accept
> > comma-separated filter and notfilter patterns, and single-glob filters
> > (e.g. "f:ev vfs_rea*") already work in practice, though they are not yet
> > documented in Documentation/trace/fprobetrace.rst.
> > 
> 
> Actually, about this feature, 

there was a previous work series here:

https://lore.kernel.org/all/20260205135842.20517-1-seokwoo.chung130@gmail.com/

We discussed the syntax already. Please check the series.
So you can take this over, and update the series and append your
signed-off-by.

Thank you,

> 
> 
> > I would like to work on adding notfilter and comma-separated symbol list
> > support for fprobe events (along with fprobetrace.rst documentation and
> > ftracetest coverage). Before writing the parser, could you confirm the
> > preferred user-space syntax for dynamic_events?
> > 
> > 1. Filter / exclusion syntax:
> >    Comma-separated patterns in SYM using "!" to mark exclusions, e.g.:
> >      f:ev vfs_*,!vfs_read,!vfs_write
> >      f:ev vfs_read,vfs_write
> >    Positive entries would be joined into filter and "!"-prefixed entries
> >    (with "!" stripped) into notfilter. Or would you prefer a separate
> >    token/option?
> > 
> > 2. Exit probes (%return):
> >    Keep %return as a single trailing suffix on the whole SYM spec, e.g.:
> >      f:ev vfs_*,!vfs_read%return
> >    (rejected if combined with t: tracepoint events).
> > 
> > 3. Auto-generated event names & BTF args:
> >    Require an explicit event name when SYM contains a comma or "!", and
> >    continue rejecting BTF argument fetching for glob/multi-symbol probes.
> > 
> > If this direction looks reasonable, I am happy to send a patch series
> > with the implementation, docs, and ftracetest cases.
> > 
> > Thanks,
> > Cong
> >
> 
> -- 
> Masami Hiramatsu (Google) <mhiramat@kernel.org>
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
