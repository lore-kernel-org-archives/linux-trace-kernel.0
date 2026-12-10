Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862661;
	b=yXjut3OZhQl9dP6udbWBPjXzcnfePaYWgimiD7XohrPEk/i7jV5yKNkR4fToXLUJScoQ
	 XACp4gcvkqpsZpgJ3OtByTm5Iubvlx6YTsTQSK6svK0kiQhux7U70GLjQYX4dASUMxvp+
	 E1/pFmuDbcr1mkRZ8tWnKifnBNQt9z2+DXKzKAYG0REI2kymryfGpBUvj+4KrYAgkPcLw
	 21zSC0bpvGeNyO9/uDXcIJOZ+OD8R7HYaZlLCxep0+rBGC3BV4O2ovfg09jIYscEzHXKs
	 wXpHkFgchpWv9PQqBI+20rDOy2m3fO327KFE8ofzqCQNP16lN21Jx8iBHPcfUQwzQFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862661;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BjgUWAQR9tvsphgjcYDeWR9bQvrBUErKYS0jL+OBbac=;
	b=yI5apO4GcvtIiHWuA30hWWNRjiTH3N6kYEgpftQATlTM0P0RgPQzaZnz7EkGha1sEOFk
	 Joy0OwOknCNvIYKNutRDLm9bxsbBhz45u9+JG2WymoYzueRTrw5IdjBG8EfA9TSdpkrFq
	 Btl3cxvv/spDVvvu29V6NqBu3XGAaaSty17SOxZGzq2eJVnr+V+DKbPpLyKJF0YDJEke7
	 RxRTbGLkYFwbdL1fL5dhr8emMWYdn8Bhb5S29TnFPepm+h1jIIOPhrw8dkul9czLbyMzM
	 TZ5eR45VMePwjOEQRkXuIVI7LzhQPubty1iOQHXabu6GYS9mhsgYSj52OtyCjlYmSlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DP65mHfB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73CB606A31A;
	Thu, 10 Dec 2026 00:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DP65mHfB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 819891F0092B;
	Thu, 10 Dec 2026 00:31:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862661;
	bh=BjgUWAQR9tvsphgjcYDeWR9bQvrBUErKYS0jL+OBbac=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DP65mHfBzNkm/H04SfjjZIsIPilJmes0heyc+0UnQcLnB0uxhvF8DrBxnIl0EFwbG
	 HoeR9P1n3sxcoBy3Uz+xD7QTzS6dxsRKdlubMkymobmiwO79LC8zuRILzH1LsnfejA
	 smBX5yZcpClaP6lffGNfWvMKwvZBIOEdOKPBfbdWqeIO2JJ7WOz2m5jXTofPy3Dvne
	 NEC10Vy4zmQsWBphBvwfruY5Z/JDtPZAwzw87mwWKg6nwQL2WZodDi+m3EnOw6qpuy
	 /HKhuAP+hAu8iS4UYk8+aMBUpx24dBlfymKbu7IToopCoqaVUbtvgSVlynockn8UAL
	 WP76KYCwZ7onA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <steven@rostedt.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Antoine Tenart <atenart@kernel.org>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] tracing/probes: Guard kprobe and fprobe dispatchers with tracepoint_srcu
Date: Thu, 10 Dec 2026 09:30:58 +0900
Message-ID: <undine-1796862658715462113-d5ba0c2ab76b1139@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261209143108.6bb9688c@gandalf.local.home>
References: <20261204161150.21170-1-mhiramat@kernel.org> <undine-1796462574527977604-0da2a90da49a73cd@undined.local> <20261209143108.6bb9688c@gandalf.local.home>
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

On Wed, 9 Dec 2026 14:31:08 -0500, Steven Rostedt <steven@rostedt.org> wrote:
> On Sat, 05 Dec 2026 18:22:54 +0900
> "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> 
> > Hi Steve,
> > 
> > Since this patch depends on the fixes in tracing/fixes branch: 
> > 
> > >    https://lore.kernel.org/all/20261201155010.3f9d268d@gandalf.local.home/
> > >    https://lore.kernel.org/r/20261202162333.168965-1-atenart@kernel.org  
> > 
> > I think this should also be picked with those in the same branch.
> 
> Hmm, this patch doesn't apply cleanly to the fixes branch (which has also
> been pulled into Linus's tree). Can you rebase off of v7.4-rc6?

Hi Steve,

Let me confirm, did you apply Antoine's patch at first?

https://lore.kernel.org/r/20261202162333.168965-1-atenart@kernel.org  

This patch depends on it.

Thanks,

> 
> -- Steve
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
