Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799392;
	b=wmJnuEoAU6kUsv9Ck7wGNInfaE8X+CQFQ3AL5Md/gl4gSwMqQj6WZylg45ENnaFLxebR
	 B5HnAdXi45HMT+kiRGqF+TmxVXifh7NDiVVWWuNv17fT3P8+c8wH0T8qKTj//ut3XFgQv
	 MTx6EuDY4W6DqgTpRtT6QgSnJMeU8SBkBJVqXB0lgHeaylanNlDnfO0tqitFHfvTzeGlC
	 /7injmUqXPzSxEERwPDyKYz3P2JJn9t+qXidfEdB9x2IwUTJuPErFRNCOP02AymxK2Tq0
	 WWr/nkEhdvB3KhMLUy2VqPgbdRFixvzXOM+qe2cxWLT92lfJd/GSmyvFo6u43g/TVug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799392;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sl9Mv+gzkH5xkwn1y4RIvUNfTkv2CfAW66hqtTwaJ8Q=;
	b=0MtzD6QzdgWgEOLhTeKJUoMkmGmra57f0sRZGwKKXj3jpLUw3MUXgwsgsgt3TbJctEKX
	 16UdNXzfxGTcVFqev5c93nG7S7VibPsq0MLwCOlEr5hh+unqUDQNnvtTLyb4BOf0E9GC6
	 l2RTAjlgZ6EDmDIDfMDX0JQOpCX4cVUgonYffV0OMlmrn/Q8hsxNGHRDfAqSrZ5SCbOat
	 fLocMk6jWje9qR94kRvcIscoIS/94YImQE3EeVbAU1KU5XFzKSTNT3CnOvwRnLaqwWpvN
	 0sMj5N7hquBKcbhPcSVbvDNyO5L0GMFZF+k52qyTRW0r7XaZ4IxXDYito0PT9nV+KCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Br4Y8sha;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E0D606A31D;
	Wed,  9 Dec 2026 06:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Br4Y8sha
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A598E1F0092B;
	Wed,  9 Dec 2026 06:56:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796799392;
	bh=sl9Mv+gzkH5xkwn1y4RIvUNfTkv2CfAW66hqtTwaJ8Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Br4Y8shafIRAVdLpYlfloTLUEdEPPJHnbyYoEEY8gGZJCm5+uByw4Xnd3iUBpow5N
	 Xc1drTBRLCLvGYJCSrMTg4/zuacKyxxlbdKkEXhaYHTPZIQvKdqEwuEUjABQNmYxHM
	 q7I5G5eAv9rPeHB1kYsGSsOabLJuTbDPLUXGEVGQ=
Date: Wed, 9 Dec 2026 15:56:29 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Matthias Bertschy <matthias.bertschy@gmail.com>
Cc: stable@vger.kernel.org, Steven Rostedt <rostedt@goodmis.org>,
	Mykyta Yatsenko <yatsenko@meta.com>,
	linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [REGRESSION] 7.1.y: BPF programs on syscall enter tracepoints
 only run on CPUs with a perf event
Message-ID: <2026120959-ipad-lavender-f393@gregkh>
References: <CAJr6hDTZ0-G+wiwctRzQ5Wed2Pt4Qr43+54pUDnnE6ueWRWGwA@mail.gmail.com>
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
In-Reply-To: <CAJr6hDTZ0-G+wiwctRzQ5Wed2Pt4Qr43+54pUDnnE6ueWRWGwA@mail.gmail.com>

On Tue, Dec 08, 2026 at 01:51:33PM +0100, Matthias Bertschy wrote:
> I checked perf_syscall_enter() in the published trees:
> 
>   mainline, v6.19, v7.0, v7.1               OK
>   linux-7.1.y v7.1.1 .. v7.1.5              OK
>   linux-7.1.y v7.1.6 .. head (v7.1.13)      broken
>   linux-7.0.y, 6.19.y, 6.18.y, 6.12.y, 6.6.y   OK (no backport there)

7.1.y is long end-of-life and known to be insecure and should not be
used by anyone.  Please just move to 7.3.y now.

thanks,

greg k-h
