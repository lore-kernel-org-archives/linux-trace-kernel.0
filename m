Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624815;
	b=gQcetcO8VpoXHSEZPrW6CZ+r9te7egfMPnJO0iKYNfsde+Uq2Am3E+HlbvQjYxVVt12w
	 mF5Ht2jAqKk43jhTF6XpCEpaztNWgYLphI3v2f13y8C4FDif//y2bA5ccNxXIHtO4AZV/
	 Zn4qBTcRFHlRi0dUfFH8aAJoN4OQFWDgiN8sdV75Y6Zd6Pz3K8Z06t5Vet98QwXfIXb0M
	 CJnX7PF/4KVg1GEQrnABAL85OZfa+qHSwyM6tHW8kf8Vd1cjqqxLSYwY9VtIpPgJ+Wb3T
	 2kE4a0TZ5Wka02hU2XQ77b/aHboDeNoIST+eLjvL5DaefYylmzfO+VKRj9pkPfLEWVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624815;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9yjlGnJBcUx+JLFub/HtPRpTVl9Rl+WkpfF0s6Mtx6w=;
	b=bN7CvskTtMMbahnqaWLE0K/MH4Xkoq59ws92XEy8xqhXllaMeFfH4KQmXM9bcWlxJuLL
	 UWMC/vHOYL+I/Qlw2ypfo2pBynk05mmoQUzaEueYPKGjzA9Ar5CBdp8/ABwvKbuuYF1+U
	 9STNHoLmV2J1JrxKxJe8bmoh+Wm56enujNu+gZo8EYzLcayxkNPoBh6BBQ2/r+PZf+Ox0
	 eKrSogVvozLlm0HY09FrOoTWK23ud7C0kuApCPr+dZs0SXyWJQSUQ5QtXyV5JSNjBuquS
	 trstBbAEobOiZmYj4w5nYLF1DnzEzVoP9e0ZTKAbcWEHaTO0Uy3Y1jGsh/ehCrWlPhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DR+HKcKm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6DD606A32D;
	Fri, 18 Dec 2026 20:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DR+HKcKm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FCB41F000D9;
	Fri, 18 Dec 2026 20:13:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624815;
	bh=9yjlGnJBcUx+JLFub/HtPRpTVl9Rl+WkpfF0s6Mtx6w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DR+HKcKmWO5dIfPcox0IeTMc5Yacut7zgEwcrcSbQmLeevtFyxRhYhIcYefKCYZMP
	 FfeSg5wArx5U3ZH+i06luXFNc9gKsBIMpenEkkmLOunS9h8RfJSgzISi1wpmNTVHa4
	 KyGJ5N1HBzfcAOPbRHqlbKkjeeS9nPK4RXvMKZDNxXaGb6UdPr42Ac6UlNV92+DdSG
	 /YNWLlT34xOzkcZZrzhHc2EFy55/D3eJhhhB3Viuu5aKWbm0L1hKS6uaMjZ3y+MMku
	 XNYzJYY7pXIuQIDFe7bpGQPBKqjOh9XYoVQmvnMDRnQWIjlwwgVUFu7f75znTzwFH6
	 s/ds2cjH5QiMQ==
Date: Fri, 18 Dec 2026 12:13:34 -0800
From: Kees Cook <kees@kernel.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Yifan Zhang <yfzhang23@stu.pku.edu.cn>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-trace-kernel@vger.kernel.org,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Heiko Carstens <hca@linux.ibm.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: fprobe: stop when the address array is full
Message-ID: <1797516113.9737ff66ad5e012c@kernel.org>
References: <179362071771.29269.16527354623976202893@stu.pku.edu.cn>
 <undine-1793843821596761836-0942d0cbf5c03fd9@undined.local>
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
In-Reply-To: <undine-1793843821596761836-0942d0cbf5c03fd9@undined.local>

On Thu, Nov 05, 2026 at 10:57:01AM +0900, Masami Hiramatsu wrote:
> Thanks for finding! Hmm, but we should return an error so that caller can
> rerun it. Can you make this return -EAGAIN?

It can't be returned right there, though: kallsyms_on_each_symbol() also
returns 1 when the functions of vmlinux fill the arrays exactly, and if no
module has a match, that's every time. I had an LLM try it, and no fprobe
event on a function of vmlinux can be enabled any more:

  # echo 'f:xt/dup cmdline_proc_show' > dynamic_events
  # echo 1 > events/xt/dup/enable
  bash: echo: write error: Resource temporarily unavailable

How about returning -EAGAIN from filter_match_callback() instead, when
there's a match but no room left for it, and letting the walks go on until
then? While a module with a function of that name was loaded and unloaded
in a loop, 3 of 406 tries failed with -EAGAIN that way, the others worked,
and KASAN had nothing to say. Without it, KASAN reported the overrun on the
34th try.

Yifan, can you send a v2 with that? (And are there any fprobe selftests
we could add the reproducer to?)

-Kees

-- 
Kees Cook
