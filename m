Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217713;
	b=q7UMrzsS5JE4ZaQklryB8mOidvU7GH5UEeuxU8A5ht2WGztvJ1ss7TNMteDJ4SniO2Ft
	 pJuGMzoCOub93fOj0odNT+texT3YfOTpN3+b40jOorXMJcv1A4U8PWDN5bp9LmGFlk78G
	 5QHxhUUw2AXkWA3hmaah6PCEvmd7VZ/Y7TMTviBxa61DyR3BoXO7T0L4I29XjDVKMeXsj
	 f+oOvaLVs70XgMi8BCYt+icnds/SxoWSG1z0vzbajAUR6tofCQlVWe19VxZs+Hkw3YmJP
	 SzQ6v1kTTIGlIo6eDijE4WTeYE6On+H+VFa3aSxT5y8LodJ93MbCSayAe1N5RVhVCUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217713;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=KrH9pd01EYVc0g28MaXwmGSE2BVhBgxep+NXbqo6CuE=;
	b=s0EH+7f45oLobg4g1X8/QC1cd/xLiRxcZi/E3XSnawGFzIiiElkSRdlU7nM0jGYLD4BD
	 +sPwovsCEZaWZuw2o2/Jqf7dJFoDIppO7eXIFluV9PZYLRQjlpCZZpZi60v30aaX0Nhgz
	 yvO5t6+nhYA+lk82tm6JImFB7KfEtvd80oZg3bXDF7Hir1AkAgyeg84yneDad8LQJbiRB
	 12NLQnQKROBIAhOU8xqNl8bHky+5C2V0vQdJ78X4bVKqEYarYXOW6RYLIv+rFzkr8YUKw
	 tOJxnHkUG38Dg2XcuZbWW7lR0lAxgjMW/pR+GgX3fLiGEjec56zWl/z9jLnym9UKvpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=6ntOGUdi;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D6D606A31A;
	Wed,  2 Dec 2026 13:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20D6D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=6ntOGUdi
Received: from omf16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 50B8D1A02E3;
	Wed,  2 Dec 2026 13:21:50 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf16.hostedemail.com (Postfix) with ESMTPA id 3CCEE2000F;
	Wed,  2 Dec 2026 13:21:48 +0000 (UTC)
Date: Wed, 2 Dec 2026 08:21:46 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Peter Zijlstra <peterz@infradead.org>,
 Thomas Gleixner <tglx@kernel.org>, Song Liu <song@kernel.org>,
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: Keep preemption disabled until the recursion
 bit is cleared
Message-ID: <20261202082146.33d91078@gandalf.local.home>
In-Reply-To: <aw9xHDH3z3yI3sRL@gmail.com>
References: <20261113011333.20813-1-kmehltretter@gmail.com>
	<20261124111425.487a2ec8@gandalf.local.home>
	<awymd-hlDBuj_JRD@gmail.com>
	<20261130113108.293e4d1d@gandalf.local.home>
	<aw9xHDH3z3yI3sRL@gmail.com>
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
X-Rspamd-Server: rspamout06
X-Rspamd-Queue-Id: 3CCEE2000F
X-Stat-Signature: uf5zhh8cgsiiada7gk53hjqkjhhoh1j6
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/Su9KF3XisSv+5z/iZ7mHWUjQFIMghckY=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=KrH9pd01EYVc0g28MaXwmGSE2BVhBgxep+NXbqo6CuE=; b=6ntOGUdiVxlOtqhZx8KJrYMcQ3IHRnZZM9HzD5UFNFOJlbS7A0g92PZf5wmHb+P+muzYKXJxzOFgvxeX0Qb6M6uW9bS4hX+f2ASRc/3EEs1P3LwaLQnvUQxdnFaRb/ovoO/rR4F4IRaGQFDjoMx9wRBw2TgOBE23i3CMD/1aqjg=
X-HE-Tag: 1796217708-15119
X-HE-Meta: U2FsdGVkX18oPqpMQd//sMHj8JV4ecMDuvLesr1z1GMJK0SivnLLhEa3weyUDoRuIf5b3aU2dqMtKZpSUDq3dIX1BwVcWX3vFKcHnv9biZsJGey8IZD4spR793DEBDPxOw2e0C9BYy1ji63f9vvy+0YxCifLSXmzrYXe7d/utxivev3hN0vYECGvcrmiGAdP6TgqGL90HA3bnJDqSYRKER+G7Y/3jJUlZDJ/YfW1CZmn+dvdwY41J8bvrK4hZ7tiFyaqpJs8MRGte8Q0N8widTAAqX4uVkt8Yvzxp8XvAzuHoxUAeRFRP023cKXOLEvcO1Oo+JJnoonC3O+u5y4tGFHs9H6yAE9d

On Wed, 2 Dec 2026 02:18:28 +0100
Karl Mehltretter <kmehltretter@gmail.com> wrote:

> On Mon, Nov 30, 2026 at 11:31:08AM +0100, Steven Rostedt wrote:
> > > Would you rather drop the patch, or go with one of these?
> > > 
> > >   1. Send the partial fix above as v2 (keeps your check, fixes >99%,
> > >      leaves the two short interrupt windows).
> > >   2. Reorder as in my patch using small noinstr helpers for the count
> > >      updates (closes both windows, objtool checks noinstr on x86, loses
> > >      the runtime check, adds a helper call).  
> > 
> > Why are disabling preemption before the checks anyway. It's not the checks
> > that are causing the issue, it's the setting of the bits themselves.
> > 
> > Why not this patch which disables preemption *before* setting the bits,
> > which should give you the same results?
> >   
> 
> This is simpler and avoids the preempt_count updates on the rejection
> path and gives the same results.
> 
> That said, your triple-fault concern still applies here, since the
> recursion bit is still unset when preempt_disable_notrace() runs.

Bah, you are correct.

> 
> I tested your patch on x86_64 (with and without VMAP_STACK) and arm64.
> With the transition bit disabled it matches my patch (~90% fewer
> recorded recursion sites) and the ftrace startup self-tests pass.
> 
> On fault injection, a traced call right after preempt_disable_notrace()
> is still caught by the current ordering. Your version hangs with
> VMAP_STACK and triple-faults without it (under both TCG and KVM).
> Keeping the transition bit does not help.
> 
> On the other hand, switching preempt_disable_notrace() to the real
> traced preempt_count_add() hangs the baseline too. Paths like
> preempt_schedule_notrace() already rely on it not being traced.
> 
> So if you're fine relying on preempt_disable_notrace() staying
> non-instrumented, I'd rather go with your version.

Yeah lets do that. If we end up tracing preempt_disable_notrace() then it
deserves to hang ;-)

-- Steve

