Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517192;
	b=DcWjd1KIe+pQZc3zFo9sMNiAg7lcRaTsryZB+wSa5EaBfxynJIB7x2w14Z5YDejE/YvM
	 61mc0qQBqLiUIbpW/YmiJL8VDTuhmkz6Xk+gF8WXpLJZZujdU3a0QlAv9vjf33DcBI63Y
	 X3A8hj4wN874KngvrWKUeuq90C6JNcITxOn7wu1aeeablv7xTQk2+ELmCrip1uQEsFdXY
	 vqaNCPm0j+i2fEoskuu6Rn72xUkgVgfwn5/QoGDiPizS71CaOV2zh7TTyfO/bkHgWyzqW
	 P1bVXu3sd/lQUhvJKZkEdOJbtPd/bnvvo0i3eMBP3drO9mx050QymmUU/T4q/OC74Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517192;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=s/InlnDgmX0Mx+QilmvgzKtvJltd3PSUGxjsPMfARtg=;
	b=Ax5dYV8dVLmUIm5oHWkP4kSDo8tK1AfGO5Us/4xXObl4BSXXPczMXVhz0ryCdUFCZosD
	 LWM0rFqYbOTopvPXetGOC0fVdazgb6JfducHhtW0xJAMwFQvxscF6KSY+Tk9Nc+jwz5Va
	 pR7w0tSjWd5xz+zN2KKopMljM8ixbZuApep6GSPVE6cGAsuQ2KEnwQlx0qxvv38mYqm9O
	 oLY7iruOM/Mk+7C3Feyxh+MfSnMZX5b1/Pkvl38aNfL76GFF7+W35TDSliTVDuJwqXbHZ
	 OvEJE62xmJig2zftK5np3YPJ2b35LD8g/FPv9zsBVHuKuAXVD8g/IfjwDR0OvVscEYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=ZrKOkxyn;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA8E606A329;
	Thu, 17 Dec 2026 14:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEA8E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=ZrKOkxyn
Received: from omf13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 26E441202CC;
	Thu, 17 Dec 2026 14:19:50 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf13.hostedemail.com (Postfix) with ESMTPA id 444A62000E;
	Thu, 17 Dec 2026 14:19:48 +0000 (UTC)
Date: Thu, 17 Dec 2026 09:19:47 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: David Laight <david.laight.linux@gmail.com>
Cc: Liu Zhenlong <dragonliu2018@gmail.com>, mhiramat@kernel.org,
 mathieu.desnoyers@efficios.com, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing/filter: avoid redundant strlen() in pointer
 string filters
Message-ID: <20261217091947.7e5aa026@gandalf.local.home>
In-Reply-To: <20261217105918.08bd82eb@pumpkin>
References: <20261216073122.72937-1-dragonliu2018@gmail.com>
	<20261217105918.08bd82eb@pumpkin>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: 444A62000E
X-Stat-Signature: j8souoooficth9p16xqumauduusqtyzt
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19ccgrqAXVrhTKrspZ7lPlU/LB2yWJjpK0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=s/InlnDgmX0Mx+QilmvgzKtvJltd3PSUGxjsPMfARtg=; b=ZrKOkxynGVsKLtQ/gkTlK5MiCpRR4EsicEIE3+jDGlITzn9rrRz5CPUHGkVLVT0FRBPRIQWGIi0xkcqk9CR+OPkgeGoEa5cXGamTYxFbOyn2M3nqTISo5fi2mf+gf52DLgr3PHsg0PNBK2fp+SJwi62YRqdx+CLJjRrNjc+NWf4=
X-HE-Tag: 1797517188-507629
X-HE-Meta: U2FsdGVkX18bm8J1Ufx2ldRpelzkUjB/FKTdvT1Y3/ljRsS70Jr4M/0v8fvd8FRh7kxjrVIofVRprn7u9dxVzXs9lB13uOGFNkgpDQ/twOxfArTg1ZU4+wUbAabcLQ76faakAY4rFoL5HbaomD7V1wJbac/OYmquKTN+gxPKlHkMZTuRJrV8VcheQCKPfR2qwBiranoxz4C7M3llPH1AFOr0vJl/zLHvFnXzMx942v5PI8RK1OUtn9rmATeJaaDg2fUSWbbv6b94vL2pOAqLRONpJV2Yb2XDRcOE2YxXXSAFAtEqqxfZzSwA+XrX7j2OkgLUhxxJUv6PPZzeuwlfWh1Mxyqm5whj

On Thu, 17 Dec 2026 10:59:18 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> On Wed, 16 Dec 2026 15:31:22 +0800
> Liu Zhenlong <dragonliu2018@gmail.com> wrote:
> 
> > Pointer string filters (char * fields and .ustring) copy the string into
> > a per-CPU buffer with strncpy_from_kernel_nofault() or
> > strncpy_from_user_nofault(), and then call strlen() on the copy to get
> > the length for the regex matcher.  
> 
> The comment above the call to filter_pred_fn_call() says the code is
> protected by either SRCU() or preempt_disable.
> 
> I don't think the former isn't enough to let you use a per-cpu buffer.

Thanks for spotting this. I believe the comment is wrong. Trace event
callbacks are now called with preemption enabled, but the code that does
filtering requires preemption disabled as the event it is working on is a
per-cpu event, and needs to stay in on the CPU while the filter logic is
happening.

I'll go fix that comment.

-- Steve
