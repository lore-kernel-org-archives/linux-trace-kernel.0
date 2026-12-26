Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798267649;
	b=UKnV34ex/0utL78gJMJzJIB3G6EGymShlQBljRzU9myZHPMPIFby6V6SD3DafrGj/apA
	 HhwYPlWxDOo2gYpLrVbRFuVocJtMSt7HHlXKRorJtelyjyQe6sl8yphV96g/YJjJlUS9V
	 kkSQN0ocu+a3sOGf6iqKPRtauHi53F0F1Zbk09y9efSVMiTqPhH+mpr32UP8ON/e1q2B4
	 hxgjpdEbL3bwZhJGhNq9/BJsax6UzW5OfT4Q6FBXHTBtu1QuyDxiccLM0d2aKRn1aoaTD
	 7owTVA+qYa0EIcQxq7CC3pu+uZ9MR7gryDdHlbBkcsZp9zDPkfHBPqryfflzIfApiMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798267649;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=boOHstsuMs4bvH+gZnkV1fxMy0NAZuKJuPijyW+Lqzs=;
	b=fd7Y9WDP8IRWFqS3vyT5FWw5u8abZ7s4ipkAKeWm7BLRp7eZrhW6y7wfKL2byZc7SjUL
	 mHZS/zgjYEZyOquMdn1xXmSztDIakqQQJqRAobOsu7ao1s/Q04oEzGAU5uWn3vtX7ya+m
	 CwXNtJ8J+afLETdpQJPZcTgV25IdGQ5gPawN8/gtqfA+mxFIxNg2kAVBfB5A9HG5Lwee/
	 WWzEnikmthFCpY1c6QtAL2fQFxhLKXFodvrbooJKH3D+HcxcPCVxk5HpWOZu5yivXV75B
	 Vo6N7t6MNMPmP8EApiL7OCjMXnAKpuIWpd+L7oXKvoiNo9gf3FG2C/7CG3iwrji7sCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BEyw1NMf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E6C606A31A;
	Sat, 26 Dec 2026 06:47:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BEyw1NMf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B738A1F000D9;
	Sat, 26 Dec 2026 06:47:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798267648;
	bh=boOHstsuMs4bvH+gZnkV1fxMy0NAZuKJuPijyW+Lqzs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BEyw1NMfTI1zQ+pbxn7xMMMijASZN+5Bje9dUTDNFxDMiaRKZHXoNlkFEVZTmlGsF
	 gPSEU3N50ylPe04rapFob4W2JWi5z9ZGnmY4hzlutBx5YLY8bCiI6RzMPzFODjrRXp
	 aLrM1Sy0GmJte3u7nGvN9hZNjrmX2OV4HodEy/YKz/CPx9GNXVdN7R9Q5qj+e/tduT
	 sqtAhpvsuCPndD74i+4z+MeGWSJefVRM/zxnLN8ZFVuOiM53cPBc17WdEi6eu3ncBS
	 VEnXbZhARdu29yxvhCy/V1KuwshLLhAzGvbdkvn3B9zPAtCAsYYvbiMfubA4CWzWLL
	 fce33n0SClUtQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Cong Nguyen <congnt264@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC] tracing/fprobe: syntax for filter, notfilter, and symbol lists in fprobe-events
Date: Sat, 26 Dec 2026 15:47:25 +0900
Message-ID: <undine-1798267645983382098-f6e5c6f87fabc804@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261225081812.364728-1-congnt264@gmail.com>
References: <20261225081812.364728-1-congnt264@gmail.com>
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

Hi,

On Fri, 25 Dec 2026 15:18:12 +0700, Cong Nguyen <congnt264@gmail.com> wrote:
> Hi Masami and Steven,
> 
> In kernel/trace/trace_fprobe.c, __register_trace_fprobe() currently has:
> 
>   /* TODO: handle filter, nofilter or symbol list */
>   return register_fprobe(&tf->fp, tf->symbol, NULL);
> 
> Both register_fprobe() and fprobe_count_ips_from_filter() already accept
> comma-separated filter and notfilter patterns, and single-glob filters
> (e.g. "f:ev vfs_rea*") already work in practice, though they are not yet
> documented in Documentation/trace/fprobetrace.rst.
> 

Actually, about this feature, 


> I would like to work on adding notfilter and comma-separated symbol list
> support for fprobe events (along with fprobetrace.rst documentation and
> ftracetest coverage). Before writing the parser, could you confirm the
> preferred user-space syntax for dynamic_events?
> 
> 1. Filter / exclusion syntax:
>    Comma-separated patterns in SYM using "!" to mark exclusions, e.g.:
>      f:ev vfs_*,!vfs_read,!vfs_write
>      f:ev vfs_read,vfs_write
>    Positive entries would be joined into filter and "!"-prefixed entries
>    (with "!" stripped) into notfilter. Or would you prefer a separate
>    token/option?
> 
> 2. Exit probes (%return):
>    Keep %return as a single trailing suffix on the whole SYM spec, e.g.:
>      f:ev vfs_*,!vfs_read%return
>    (rejected if combined with t: tracepoint events).
> 
> 3. Auto-generated event names & BTF args:
>    Require an explicit event name when SYM contains a comma or "!", and
>    continue rejecting BTF argument fetching for glob/multi-symbol probes.
> 
> If this direction looks reasonable, I am happy to send a patch series
> with the implementation, docs, and ftracetest cases.
> 
> Thanks,
> Cong
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
