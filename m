Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392001;
	b=nUMkkQ+nyAZcKZIY249rk+sr/HZvvgxcWOq6T9EuDvw7HfSPWEXQxJbsXNLX/fXD+xD3
	 7R85iQ+2vI8x2eKHACbPHhRCgxfggYrpCqwRq66Z/c1y61jMWVSWbG3f0e7UZ2Is2NWqv
	 YI4RjyPIE+jXaQBKNQKRaDEN/gnq6nGfLAUtn04JX6iqMuIPGZuLasoKJRq2K+L8xoX2x
	 bHPx8mUo4ZW/gxw4NQvpYmZnWW/0y2V5I3TmcavkS/H+tFnEPmGXttvKKEtNswDYxk4sl
	 ZqhIvKcowDbSgD0zdOuJuU1GGRasVvkXkHIORwZeCdtA80XoG2tGhAfLSyMVE0ATh/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392001;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=sKWpza25iiyEPm5E9928RQYChFct/557acmmgBPcaPk=;
	b=raVaD0Dr12wf6bpAHW+pB3JStNOWmJYkwkW9H1dzFLUzYkzAIOcuCU8SRsU2efypQ582
	 eUTBtp6ah5wSUOY5cTAJz7m5MPVAAIRnA2qbrAtmapHRpwnuHYLKig+IJYguvDmIUZcdG
	 yQfjTwN+mVZN4igvEFQG6CfiO08UMFcEjyDY26QA0W9jk4YlTFNb5FPNkxupXDWNxa8uI
	 tIFB2ms2RDrGy+/4zAho3u5SovzcolbU74VJuV1Xkz4DKRDqBWMBzw1RjyfgC5N6Ug5+t
	 alXUgNRHKOEHobYBPxtilxVmnwfehkct01oh9hcs64hiFAvZ+y0lmvSq+4tb72h4rBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=IVhNJMfg;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="/tCaNPmM";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B3C0606A322;
	Fri,  4 Dec 2026 13:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B3C0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=IVhNJMfg;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=/tCaNPmM
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796391999;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sKWpza25iiyEPm5E9928RQYChFct/557acmmgBPcaPk=;
	b=IVhNJMfg0oOMdzs39CVr94/yR79sdzHrlmaVA+x7fnj2N1eePH1YJ9lmn8Q50k9kz5XMoe
	rP6q8BGqN69sVYZcfLx8T2vtgTJD757O0dl02vib6um20nV2xj2rIqKP1n2oy6Q3dOUdN6
	dd5rrGAy8nOrIEMMMk8UXWiMP1ZM/F2os9C4uWKPPdM738SBLT9VILHnuuXHpXgDA/mxCM
	zoeGi8AYR5aJImfRPa8kPBbUV7j2kslUF2ZuoQXTp4ZT3uawF20hSsjaLvf5Gfrz1gQCTe
	OQt6i6dTvyZtvk0E/ESeRmKffj2E+5Bn8TdfDM7TABKFzEQpARd3IEYRtXvILg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796391999;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sKWpza25iiyEPm5E9928RQYChFct/557acmmgBPcaPk=;
	b=/tCaNPmMlz4b5DsOn++Q8kNyp365WK04Q3vW9M/T/KmetNEWJJiuR4l8YzRB5vmRuDsDL5
	bAbI3pN8wtY+ayBg==
To: Gabriele Monaco <gmonaco@redhat.com>, linux-kernel@vger.kernel.org,
 Steven Rostedt <rostedt@goodmis.org>, Gabriele Monaco
 <gmonaco@redhat.com>, Jonathan Corbet <corbet@lwn.net>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org
Cc: K Prateek Nayak <kprateek.nayak@amd.com>, Andrea Righi <arighi@nvidia.com>
Subject: Re: [PATCH] rv: Adapt handle racing preemptions in nrp
In-Reply-To: <20261204080908.129943-1-gmonaco@redhat.com>
References: <20261204080908.129943-1-gmonaco@redhat.com>
Date: Fri, 04 Dec 2026 14:46:38 +0100
Message-ID: <87jylp40qp.fsf@yellow.woof>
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
> As Prateek pointed out and Andrea validated, the schedule_entry event
> may be seen before the set_need_resched event that caused the
> preemption.

Can you please add a Link:? I am struggling to find that discussion on
lkml.

Nam
