Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999347;
	b=YFwp0AoCuBCrwO/HTRHbEf3tl5uoorgGJlaVN7BtO/cmOkgu6ctT+LvnJmT7rxORakha
	 TkrV7RoX814eiVdvxLKzdGobSlfKTAPwyC23YDlYC5N+w0brCX3GkyZf5VBhtO9emsHeu
	 DA6WVLCkUQZdVe2cB7B+iLAfHZX/mDuINGTa64pkodcWA1EZtCI2X0dzWpVcsBW3H8zy2
	 8cIzKkZcNSPSvIAAIotgvk34vYehxDtxj6HdZ8mknbQF2fmZNI0jm7DijMn36Fqx9wYxv
	 rynM2VS9C8uHy+hgIWtUT0HUdVuekNvV59/tOsYBFkJQ8CdFWRknBZ1AOwL3piPx9Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999347;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=XG+HF7prpPqodKBoE9qSXF29J/en0Q04jWgzFPBhrVo=;
	b=RktCJ+1bu0JWQm79xbMo0tOVMSTjFs0EA3rnaNoJ94Q9+7Zgm0syCj7rAEr6ej9BU+0Q
	 iLryVgkkRRnhnxat5XoPOeuAxW1qSfEs58IDdHBxJZrIiaQyqKqmUO7uvdT+XgjaAuUG2
	 Wm9EvWOJVx7GNIBwe21cZ79AuWeUOyZbc4s7ZgG6LYMRylb55S4x8qcAw+II0nILrhicz
	 m1LThTD4AbclfXPm4nsta56sM1LKq1Gqda9XCib46tkJoaaqydddkDaOa/31JhAgXw4aJ
	 yFWxqqElhm3JIlCJ3AHpPi2dKK4GP0ZvdTteFyd3Q1+LvuvInf5wB7ux8QTFhAR+MGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=T+PzGW30;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=V0BKi7Df;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06C7606A682;
	Fri, 11 Dec 2026 14:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A06C7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=T+PzGW30;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=V0BKi7Df
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796999338;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XG+HF7prpPqodKBoE9qSXF29J/en0Q04jWgzFPBhrVo=;
	b=T+PzGW306cTJ8ggyxqHatTA7ZqHuIoFBJVnyt0clQRbtRM65bdXdOKksaq6wWbkSYfY4sk
	cOZxct+Ixe1RfEV8bzten/GkG+1Q8g6JAydDRT1OHnkwhEIXnHq05aLJNO8oVrZx8Jq0A0
	tzRHPrRFCJofHymOCAu0EVzzbntLlGEU9HOE4m6x6GZc/jOAqt0zky/0L7mGmSuGryedXN
	wuXqBTkmnWgLck9VxGYd5AwXsNdJqaHb/xcUgsgTu1z8nbUY0VoXnuHEMBQeXbiN7FNQo4
	WBzBSiB9puWX8oqBC1A/PgM33QD0PnNYN6mXXjdBx3tk6lb/iPl2w5NYebwIMg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796999338;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XG+HF7prpPqodKBoE9qSXF29J/en0Q04jWgzFPBhrVo=;
	b=V0BKi7Df8ulgiTLRTfhciZsEBUAGmc318Ej4ZAlpDeTn5khjNp9PSR9/A6r/E2Ic47DTCa
	e70f0X33QG19mcDQ==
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
Date: Fri, 11 Dec 2026 15:28:56 +0100
Message-ID: <87wlpf6gd3.fsf@yellow.woof>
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
> If all monitors can have a tracepoint printed out as "from x event -> to" (or
> whatever more general for "event"), we can use the same generic tracepoint but
> the kfunc calling it can be different (e.g. using const where possible).

I think I was a bit asleep reading your email and missed this. But this
idea sounds nice. Different kfunc for each monitor type, but all of them
invokes the same generic tracepoint would be great.

Nam
