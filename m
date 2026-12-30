Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635999;
	b=njkV+5Svk1iH+cYuTMiX1BL1d9VdRoWppMPU4yHvvekMwEmYA0HM5Qhjrf6Fr8Bx/i60
	 4FnZbnOWdTeduI+K/mLmTftOjjgShqlRwqdYV8M6XZLtE+NT2fHfaYCZc1jtPS8+hE2Mi
	 FploGQiQNUwgSoBERNYeLOdNCgei8BOcFc0DDVxvYKwuz+tsxDkWfR4fFjRnCBLvCpPV4
	 4IDyAwcLkTEt9bwqZhiGERRgVxyth6wASLREC9pu91/JZxP7jy6q+a1EDfPARW6SkTztB
	 +C3hNKjc5Xp01ADM4FdmYgVKohW7IzgJhYOerpCBmUMznjveEyoB0KhzEapt1lcz4HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635999;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0uUFBU8vOYOi3wIntruTjc6z/TukZzDAjwHSpMNYnD4=;
	b=nuu8qw1QqeJGWEaCXlpshOGFPYVkHwctq2n2k+MeyaNYL0Gb16W+e1/Enis4RkVhVfSF
	 mFF8IheKKGLvl1aYC54h+EWGRIvN6HhhiLb/713FchQ2Pf1NRewFaHejNtMaF+W4tLXmx
	 ba0RAUDdIxwERVthS0MmZPjSw2EVvogUD45XdYXeGplcoHxCir+jvV2sYbpAPuK+dhDaB
	 icDiRi5aB+pIIzxsIuIYK4/Wb2ziyZB7w0ZH1wPiLys5l1zlTeudu34WUqcAQQbbok+cM
	 HTghOjvmEzxGyZXf5sgwKHQQmBswgWIrwbVDO8ZqYc8psua1feq/Y71ysKwkqOnBhgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnntErDI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2355F606A31F;
	Wed, 30 Dec 2026 13:06:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnntErDI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E48741F000D9;
	Wed, 30 Dec 2026 13:06:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798635998;
	bh=0uUFBU8vOYOi3wIntruTjc6z/TukZzDAjwHSpMNYnD4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GnntErDInS+61Zu3wxJwDO5X8T1spOKIa5Zzvp4tB9FeMnR+ZnFc4guoCVb1uups+
	 aqYk1jgt1fPzBobGV1HEH8DCtlApvSW+5ugubpH0XDqc0Kjw/zA5JNgzWFToGjqHNB
	 w76Z/GXyKrBV8SieoS564sMXcx//OUkB8rycRNtUaD8jFeDb9riQbdNN11abBS0p8p
	 hFAQVWyx1fksyIDtI8fC1zaG7OvqqwirdhBqO6WAGXTxQHsjLkxp4F32mofi+Wucxc
	 vr/UmDPktxDjd8MgM2GkKsZigaLhAJuv+HYbACB7zl5mjHizgwasw/xnP+hYsmDfYu
	 rvbCPL09/JcMA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH 25/26] selftests/ftrace: Add fprobe module unload filter leak and syntax tests
Date: Wed, 30 Dec 2026 22:06:36 +0900
Message-ID: <undine-1798635996128659592-7802fa41ce293b6b@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-291904@kernel.org>
References: <20261229155540.78182-1-mhiramat@kernel.org> <20261229155540.78182-26-mhiramat@kernel.org> <sashiko-outbox-291904@kernel.org>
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

On Tue, 29 Dec 2026 17:13:24 +0000, sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] selftests/ftrace: mixed module unload test misses leaked
>   filter hash IPs
> --
> 
> commit 4bb1604d441325498cf54011251697144e025703
> Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> 
> selftests/ftrace: Add fprobe module unload filter leak and syntax tests
> 
> This commit adds fprobe selftests covering module unload with mixed
> entry/return and wildcard probes, deleting return fprobes with the
> SYM%return syntax, and rejecting a bare %return address.
> 
> > diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_module.tc b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_module.tc
> > index 89660a9adf445..d1f202b759857 100644
> > --- a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_module.tc
> > +++ b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_module.tc
> > @@ -89,8 +89,49 @@ echo "-:fprobes/test2" >> dynamic_events
> >  funcs=`count_enabled_functions`
> >  test $funcs -eq 0
> >  
> > +:;: "Add mixed entry/return events on kernel and test module" ;:
> > +modprobe trace-events-sample
> > +echo "f:k_ent vfs_read" >> dynamic_events
> > +echo "f:k_ret vfs_write%return" >> dynamic_events
> > +echo "f:m_ent foo_bar_reg" >> dynamic_events
> > +echo "f:m_ret foo_bar_unreg%return" >> dynamic_events
> > +echo 1 > events/fprobes/k_ent/enable
> > +echo 1 > events/fprobes/k_ret/enable
> > +echo 1 > events/fprobes/m_ent/enable
> > +echo 1 > events/fprobes/m_ret/enable
> > +funcs=`count_enabled_functions`
> > +test $funcs -eq 4
> > +
> > +:;: "Unload module and verify both ftrace and fgraph filters drop module IPs" ;:
> > +rmmod trace-events-sample
> > +funcs=`count_enabled_functions`
> > +test $funcs -eq 2
> > +
> >  echo 0 > events/fprobes/enable
> >  echo > dynamic_events
> > +funcs=`count_enabled_functions`
> > +test $funcs -eq 0
> 
> [Severity: Medium]
> Can this test detect leaked module IPs left in fprobe_ftrace_ops or
> fprobe_graph_ops.ops filter hashes after module unload?

Ah, no. Let me add a case that checks leaked module IPs. Thanks,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
