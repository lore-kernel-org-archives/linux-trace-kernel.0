Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343114;
	b=CxgLhacfZ8oJE4XPfX73eGN2f0fWb/asGg1Wuk498sxeVe9OxvvBuGd/uki4/GCT5xRg
	 XnmSs3T+KlfZGnsnJmMAlTfF60UnTCdCMMlf1NrHICiygMEt+Ox4RfeXZcD45RyBez0e/
	 6n0pgJZYc9ehznHSgCGjbBk7F2w9NjcFFHkmJcoIB7Mm2mEXblJmv625FwDiZJd2Kkyuf
	 SmeP3vBY7ZfsfTI1ymOQdOatRjsLoUalD5sFJKhoL9LEVjzv+jtnlQv/QUU31NmLPn7hC
	 OHy78CQZUMM+Qcugw+/B953UZLEYKxavaMMWdtvI0JZqW3P/f2mFU3LnFHnX9Kx1rNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FYLfThYI6V0EaHAenAwczHhbkjzk91UEj/Josp3nVjo=;
	b=EFTCquXwc5pinRXoMcJmHEhnLUq4g5rulEA9OyL/aWUsK9XLPIVD/dlJetH8uCg/zvDP
	 Yd657QHPknnoAjQTCFjdq1G9v9iDDVUIyLyNOXEgrr733kBaLEgHDuAs8WsIaiQnq9as0
	 ccMpvP24MtqmVwQnw2gZUlUZhLh2lwL7au05bY2BLR4oqbTeb1VlbMSY6W7OhMtJeMm8X
	 MebR8lowMo9o8zX9+YOYbnpInEbKv1R3/uj47ROfVFBFywk9d0Dv80uiRlrVBGxFhlL4I
	 3GkqHE/V+5u0SRponj6zIEMS1WA9+vayXxzkCGgsJvN5H/b0KEnIfTri9ersj1wG7tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKoiUx3f;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E4F606A32C
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1E4F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKoiUx3f
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b6b22be970so164544b3a.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796343113; x=1796947913; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FYLfThYI6V0EaHAenAwczHhbkjzk91UEj/Josp3nVjo=;
        b=HKoiUx3fXnNbFqp4lyxCH30gvyPPMy5YvV/WGfznF3C0d1f/7XL5oSDe7ixuxx1kjA
         I84+xQ8NzoRwpPnOk9ZZJZ2oUX4WAbe3o2LOXpZL4OuU+p2l6QoGhidd273jm+OEUbGF
         kz8Gj+YVDc6hBYX8mLv8X65fpgOvm7MmCm+lftEXqSpIwyNVbzPljMqFDSwldR7tFsIb
         oakXVHEuJwH5Xz0hlv/Rg0IM2U7C0GTxFBPt59rAkLMCG2uNqIPIL6taPXQg4HKQywXq
         9YTtJQKjgTjSe0TS0+K1Mffc51Xa3o4tzRZVuFiOseZFjtkrB+tBITGE0urj5LjU5eFX
         EO+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796343113; x=1796947913;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FYLfThYI6V0EaHAenAwczHhbkjzk91UEj/Josp3nVjo=;
        b=fmBAniu53EpmSqpH+laNVp6vIxJPsteRi9F6l5JEI/1K5bUQNUzFm5zNRc22QWlYN5
         KH+WJJyxvOxV4pe2rgBdukiEpR6k8xIooGnRiDp9U2Gncvd3P7dGG6jZsc2UlicNuYwj
         5+n9S3l8KKjjOMQiLjj6JPqK/+SGXohexTomCtb/24A+PHg6lBMNGEDfvJ9KzzYyznDW
         IAjzSnlhpgJQ4wCAhkeVh/j8eFAaCwvqrTyaFxhgOFuLIOqAOkKtnKbewhYNo0RjdlPr
         +Xv/xWin9vNK7EC4tmZMJUQRL/f4cLkflWobgX39RCpH+b57nV9z46dLcGeZ5uCMotEE
         xTew==
X-Forwarded-Encrypted: i=1; AL+hErHIb84t7aL5XCJNwxBs1z+Ntknt5fo2363tPN0sHpH374b/5K5BRz+vH4vgWPdAuOffC+OizR5kfKBdupcQQAPLLAA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LTANYVJBBy01c6tlPLdIZvHAOjmB+5agaFQIa9ZhlKP0l61pZ
	PIIZqlW0RDp7gnRe5TqBx+4q1GXEKU99VnYPYtbceSoBL/CnHdY9UGK5LNcjC2Um
X-Gm-Gg: AZFdTZccO0ee3acmrey3yBHXzfHpMgobIE2FWi/JZrypuKGy5JQMOju4ZIk1Bp21kGm
	Py79qzzCzs0XpZRW2KrRZ0GA84cIV4lHLkcpsfzERnU2/e1OecpVlAyeHrLMhuVCHlI+OH+QQz8
	k5Wt3HRMetYq/0n0zVYGgmpCBMK1MXbrPiIFGy9sAvUGoMRC7SbucUioQaptIgZdZsr3UEewbcg
	sC7WC6w3A7Rsm2rN+I578QSC5kkdcDms0yycfE/71oTocptTdN80EQz9AWc9NSpDE+ufwgrNx0S
	0iv3QuO8g+ThOlW/H+9OxzGge6onyfONVn95/vpB5DJ7lcGxaGivhj299btmQmmN0bH1XIyJpAR
	l6zeERh83qnjTfxFDwDk7ru1ODDuuZ5Ah74RtvtiIk9lt1hX4uqlsd79fsR8HCB8hnGOFKqa2gW
	aLziZJGdYcGVmQMpvA/n/myCr4cVDQTYngCHlVrWvFG03xd0kLi3A8VpxaMqOhtqH8bAOeZoiGT
	J794yrthI95VbVRgvNBqDje57Aen3xVcFlmKdGDtSc5QvCthwP9y2ahm4r/xZPuEwERBodlvCaK
	YEeLePGoDET6RwSqfujUnK+AFlhkV9GuwRkbJgxKWM2w9EGmwE6qtkoGm9Ms0/q6BljvVg2/hzj
	lAvYDO0hyQtNZNvZa0G8=
X-Received: by 2002:a17:90b:1c87:b0:3b1:832b:bb3d with SMTP id 98e67ed59e1d1-3b5e06a76c1mr149144a91.57.1796343113027;
        Thu, 03 Dec 2026 16:11:53 -0800 (PST)
Received: from localhost ([182.216.53.174])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7962452sm1796115ad.60.2026.12.03.16.11.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:11:52 -0800 (PST)
Date: Fri, 4 Dec 2026 09:11:49 +0900
From: Jaewon Jung <jaewon8868@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: Make event_enable_count_probe() count atomic
Message-ID: <arefjnvfhjyhkt4ffqk6ekjy6etcnqec4odtgmpeamxvsdgxjp@t2jnwobwfyju>
Mail-Followup-To: Jaewon Jung <jaewon8868@gmail.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
References: <20261203025249.2117813-1-jaewon8868@gmail.com>
 <20261203045851.2243395-1-jaewon8868@gmail.com>
 <20261203083300.7c042643@gandalf.local.home>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203083300.7c042643@gandalf.local.home>

On Thu, Dec 03, 2026 at 08:33:00AM -0500, Steven Rostedt wrote:
> On Thu,  3 Dec 2026 13:58:44 +0900
> Jaewon Jung <jaewon8868@gmail.com> wrote:
> 
> > Concurrent callbacks race on the plain count read and decrement.  This can
> > lose updates or turn 0 into -1 (unlimited).  Use atomic_long_t and cmpxchg
> > for the decrement.
> 
> I'm curious, do you actually use this feature. It's been something I've
> been wanting to deprecate.
> 
> -- Steve

My goal was just to fix the races KCSAN reports, not to make a case for
keeping the feature.  I'll follow your lead on this.
