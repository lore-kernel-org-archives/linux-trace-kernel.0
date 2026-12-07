Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673444;
	b=PYWSoLAEagsP/yUR7Ys7RKR8QwhKuVGhgJZZ967pte6DSz93YehrV6e3cXYQbGYr2nj8
	 SLzZZOK+BiH8zanr651ziUMikdXQ5vWMDlFGlF0snCPDPFF9FG5lZfiwyIfCvjZWPb+m0
	 b5ZWiRyU23W8brbbopdTUKl0RIMZQrTgTaQWIicKb+SDykaF3Mdo4ODQkQBpPCdXDLBov
	 8ksXnPAqyteTfbmoJ2mgsur+1BACMKj/hF4W1KXsF076MnXTf9PWBi5ojpoTevNABZ/FM
	 vkv1az/9TALBVsRUz9Y3QItriKMI/y6m6mF8RKLFlJp11iTzBPOoZpbUGXehHW+calg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673444;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=KZE96/sK8E9MBypDFA0OYluqQAqh/8RLe1p19tN0xyg=;
	b=psPkHOXMuxuo1hEYK6LerAQz8rpzUM64X0TBBtqv8AQyKp2o5I33+zBPXQA4EzxGeoj5
	 jBRLf9oV2ZYmcK+xavL4tE5ygBijNGQCoK/7qBPLOGHyTPEZU+Hntvpmg+BEn//DKE/AN
	 bkm9cKhX3b/ZphnDR2XWmLYiMnd44KyhzgDeqIvS8I7lpUVaEFTnA0JfwdS3lOG887f6V
	 tQ0ftcsVwbAlJgcqk0xeWq8PNnyJjT5c54xv2/Cy6PKkq5ibwq4vCcZpgaA2r5/4Q9o1+
	 P7fM9CKBt5YjzEBV6KU1/96jIgp5XjqHtZS50zl1QrwPX23aTGfb6Ul1MP3Ks90N84Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Zp3qz8AS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BNEBMmma;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743AD606A32D;
	Mon,  7 Dec 2026 19:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 743AD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Zp3qz8AS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BNEBMmma
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796673441;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KZE96/sK8E9MBypDFA0OYluqQAqh/8RLe1p19tN0xyg=;
	b=Zp3qz8ASzc6J3jnFuZTKF50C8yZI6W1iJjg6Fw1K0/S6gY0UmAER24QQf7R7GgQRMv66pB
	QP1PWM8jaj8Xyzifwg68A973RxyErqmdi9yutz4kU5ehQ7cMFK3kgeOy79zmFGwfQ7USBH
	NNkLJ1phbOPwmNxehFa9v8QNhsGzaHb1RYYMuh7Blwco0uCeEpaREU/wyRAstr3yDjdl17
	S6ZOIx7BARJJZimB0Z8gkPhiH/2O+lWZ+R3dZIwSx6YTwO7ES2VcXUavipMC7gMZe2A4X/
	aSnmuaEPXJsIiazSwGcgjgiPaQGkAj5QHR4tudprHCsFNtuaLmTuNXlwtEYTEA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796673441;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KZE96/sK8E9MBypDFA0OYluqQAqh/8RLe1p19tN0xyg=;
	b=BNEBMmmaNAW+6joVgR79tZmyMDGbsSOe8qlrQ9Y+gwlXCn9s3o5DMjAgT0AYHk3MWNgmOo
	QFfuoCkP8kXe4HAw==
To: Gabriele Monaco <gmonaco@redhat.com>, Alexei Starovoitov
 <alexei.starovoitov@gmail.com>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org, Steven Rostedt
 <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>
Cc: Wen Yang <wen.yang@linux.dev>, Tobias Schaffner
 <tobias.schaffner@siemens.com>, Viktor Malik <vmalik@redhat.com>, Peter
 Zijlstra <peterz@infradead.org>, John Ogness <john.ogness@linutronix.de>
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
In-Reply-To: <6c37d10c13281d6d2bee7480500ebb54d7e14389.camel@redhat.com>
References: <20261126130004.127155-1-gmonaco@redhat.com>
 <20261126130004.127155-6-gmonaco@redhat.com>
 <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com>
 <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com>
 <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
 <08aa4bd5bbe71cd546f17fa9240154d7de32966f.camel@redhat.com>
 <DN9PPGBRV63F.21DUTL1IQVKIV@gmail.com>
 <7d3ff99e29991dadc6630acfb2dfef867334c66d.camel@redhat.com>
 <875wx6yyz2.fsf@yellow.woof>
 <6c37d10c13281d6d2bee7480500ebb54d7e14389.camel@redhat.com>
Date: Mon, 07 Dec 2026 20:57:19 +0100
Message-ID: <87mrqguan4.fsf@yellow.woof>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Gabriele Monaco <gmonaco@redhat.com> writes:
> What other types of model not fitting this pattern do you have in mind?

Nothing concrete yet. I have been having an eye on property
specification language for quite a while, but I haven't looked deep into it.

I just wanted to raise the point that we should keep potential future
monitor types into consideration.

> The error tracepoints are still fundamentally different though, so we may need
> to have separate tracepoints per class anyway.

I am not a huge fan of that. Suppose we have some scheduler monitors,
some written using DA while others using LTL. It would be unfortunate to
separate them due to their internal implementation details.

But I don't have anything much better than that to propose :/ I will
yell if I come up with anything.

Nam
