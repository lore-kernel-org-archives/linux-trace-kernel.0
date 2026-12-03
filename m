Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296799;
	b=OokD0g8lw9nXlOcf4GTXrHWWsp0UN7yyFEA63azE6OlRU4XD7myZM0mgmMpaiUCChBd1
	 6JmCK3d/jNj06ASvQfJEaorEtuUBj3dEmJdRnf/IiiWJ949OGNNVNHtC+6vRSW8PTMyyu
	 jvBLWWgkrHx6a7ers2I4uXGoTiZzxy2Jl6d61+eKpInSM4YWAmpaJ3PFwyDX/HcUq7HUM
	 NhE5t+YIUh8xo8DIqp86DKRvjvqFYGpulBYXeOwRVyd6Y/i2rbB+8Lv52b+tLB8VT/TqL
	 4M+f5ecgiYax8W/2mgk/0ByQ42P19ghHayVzSMdWiPq5qeAo72bHFD4iCtg/vg1O6PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296799;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=nCq6HCEaOmwacUpKQzAVNmGJH/V0oTLZXvt0XRNIfqU=;
	b=4n76mDLvvea/0Y6+OGrU9lIb4DKfNDIDWuuzeowNkNtWc29577v0TIwTI9toQHTXKnyQ
	 dPawnp4MsH0Q785cD9RrVkF1I/O2GNyK5oU6YyPG/x0gNpoNGbq0G+0aBPcoTDMuEmkCU
	 j2BQuvOszgZHbzm2RczMOV4Gclyw7LJDv0XhrzYLX/bobQbI+nKnaiI64AXlMIBNMCLoZ
	 xKn0m3k93qz9lUpq2tl1iwtTYY6KHOZ5Wo0mHbHjU+FHlLcs3TYmXpg7XUEKOXCFAVgP9
	 6/PXJhjGkyGJR4SJ25MzHP1kbB+EQdwCrLlErjRboXHhv+AJ42irFy7/rOpkpg5ccTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="g0Ok9lY/";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB82606A32C
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCB82606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g0Ok9lY/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796296796;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nCq6HCEaOmwacUpKQzAVNmGJH/V0oTLZXvt0XRNIfqU=;
	b=g0Ok9lY/dH/bO6jwSvKGJi+/zQazGUQcWIFhFuWx6PY81nxHFrPjme1ubiKOSkKoepwHCX
	Qw6hZ0F7WpyzwO6nTMxjGRfW5xJPV1AFx2rZ0PgnHM5sGPARkQMx2baOVsQmvzrkzLdwA5
	0EmQ5KKtXDMH4+hT4t9OHHab9I3TbSc=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-668-oLg0G41xOYOx45l4NBed3w-1; Thu,
 3 Dec 2026 11:19:53 +0000
X-MC-Unique: oLg0G41xOYOx45l4NBed3w-1
X-Mimecast-MFC-AGG-ID: oLg0G41xOYOx45l4NBed3w_1796296791
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DF7AF19055CB;
	Thu,  3 Dec 2026 11:19:50 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 06BEC1809B45;
	Thu,  3 Dec 2026 11:19:46 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Thu,  3 Dec 2026 12:19:50 +0100 (CET)
Date: Thu, 3 Dec 2026 12:19:45 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>, linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH 1/2] uprobes: Add missing read memory barrier in
 prepare_uprobe()
Message-ID: <axFQUZnsv6VDEjBJ@redhat.com>
References: <179629192497.2709886.2379669650835098449.stgit@mhiramat.c.googlers.com>
 <179629193610.2709886.11297976479121076597.stgit@mhiramat.c.googlers.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <179629193610.2709886.11297976479121076597.stgit@mhiramat.c.googlers.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: LmPOXPPeN9cKaZtG92zGV-lLdwVAgSScC3korOZ90dk_1796296791
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On 12/03, Masami Hiramatsu (Google) wrote:
>
> --- a/kernel/events/uprobes.c
> +++ b/kernel/events/uprobes.c
> @@ -1101,8 +1101,17 @@ static int prepare_uprobe(struct uprobe *uprobe, struct file *file,
>  {
>  	int ret = 0;
>  
> -	if (test_bit(UPROBE_COPY_INSN, &uprobe->flags))
> +	if (test_bit(UPROBE_COPY_INSN, &uprobe->flags)) {
> +		/*
> +		 * Pairs with the smp_wmb() below.
> +		 *
> +		 * Guarantees that if we see the UPROBE_COPY_INSN bit set, then
> +		 * we must also see the stores to &uprobe->arch performed by
> +		 * prepare_uprobe().
> +		 */
> +		smp_rmb();
>  		return ret;
> +	}
>  
>  	/* TODO: move this into _register, until then we abuse this sem. */
>  	down_write(&uprobe->consumer_rwsem);
> @@ -1121,7 +1130,8 @@ static int prepare_uprobe(struct uprobe *uprobe, struct file *file,
>  	if (ret)
>  		goto out;
>  
> -	smp_wmb(); /* pairs with the smp_rmb() in handle_swbp() */
> +	/* Pairs with the smp_rmb() in prepare_uprobe() and handle_swbp() */
> +	smp_wmb();
>  	set_bit(UPROBE_COPY_INSN, &uprobe->flags);

Acked-by: Oleg Nesterov <oleg@redhat.com>

But I guess we could use test_bit_acquire(UPROBE_COPY_INSN) and
smp_mb__before_atomic() before set_bit(UPROBE_COPY_INSN) ?

Oleg.

