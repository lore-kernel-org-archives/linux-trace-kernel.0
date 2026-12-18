Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637554;
	b=rI947E4aCmOkfk8AbKa5KsJdqjJLZ6CjcmrgNg878zCzXOq0IF0eRQPqYZS/u/VJySZ7
	 7CkAI3Iu+U1a/XEY2lDgmQfEBNswBjc015j+maxYshkf60IxE9uSGkIVlahstIXMwqIv+
	 VIdSWgdh1cIrhYfuJojSVNlBtYUP11UGA6x/QKSH+b2W3gi7TZBTlh3I7+CuWD883sg7m
	 ArzxJxBQL6AwfmONQmAgE7KFuhhOCAyERZP9oG6hEOgVdgh8aJZmpoZI8eBlgliBK401b
	 CXruX3d67QdJeh5PNnJFAt3vPxJOMq+r8T/3iwEEtmulUiJq7uNHTxRkEf2uzTEC9Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637554;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EP+4jU9t9ULpcgCzjfbmGJ6oxzwZ2HCvTWGv0HOd9ZM=;
	b=v43U5kprUHXKhLK7jG22vFsVW7MXAAYkmXJ/IT3UB6UXmBSs2CJiGr5CLARFHktrSjY9
	 CtSfVxgZDkww9de+JRkpNLFFDVslt04EqbQGqxOuxhwmFmO8FOgAQwE1AO/wYQMcRkwyW
	 +qb3Tal5oA1mNTUsSANXaoGiWEZFwLLNhkiVsQAaHHbj/Y2WVDaRiRwGOVck73VueJffO
	 mDxPiDTx4CMWESe59J03RKTfs76dFnO4t3BhJwnIMpchal164wrz1GiSlzoKil7lWT2eW
	 GaEaN1+yrZ49oTSrngjdRPU4gto0h3IxJwxEPZS1CnEBSjl6/Lail1JtkrKAakdC1/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUdbZPSG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE84F606A32D;
	Fri, 18 Dec 2026 23:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUdbZPSG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 353A31F000DB;
	Fri, 18 Dec 2026 23:45:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637554;
	bh=EP+4jU9t9ULpcgCzjfbmGJ6oxzwZ2HCvTWGv0HOd9ZM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cUdbZPSGqHp1eFSV+c5Nu18BNCO77iYl58Gw+kkUml+kejehV0tXZLchfEuSDVb/4
	 ZiV4LQmJPsPMVMN1TYMPCVdnhevqj3dgdBqHZTKwlgihmRXnKKXbWN8+pmjjYeUC7k
	 cRh/cYCNfk5aX2vHWXAqmPvFvLgW24QoalHdmjA0mfphkB9mnxHWg/brtGJjz8FJRO
	 vkMDvtYfH3ZlPW/zlcjtNCeXIWrMyy4l/Jo+iTaqOPtEBmSZRTcDUeCefkmK460ViY
	 EqEf+Qmx2LV/Q1tzWT4MeqhN0ZuKtsBjHqYr5Xkc/0RZu+xWrzFBCZLdaIvoTjX4H0
	 t672ZG3H9PASA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: kees@kernel.org
Cc: Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Heiko Carstens <hca@linux.ibm.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: fprobe: stop when the address array is full
Date: Sat, 19 Dec 2026 08:45:51 +0900
Message-ID: <undine-1797637551224298551-2bffe9b18e75d972@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <1797516113.9737ff66ad5e012c@kernel.org>
References: <179362071771.29269.16527354623976202893@stu.pku.edu.cn> <undine-1793843821596761836-0942d0cbf5c03fd9@undined.local> <1797516113.9737ff66ad5e012c@kernel.org>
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

Hi Kees,

On Fri, 18 Dec 2026 12:13:34 -0800
Kees Cook <kees@kernel.org> wrote:

> On Thu, Nov 05, 2026 at 10:57:01AM +0900, Masami Hiramatsu wrote:
> > Thanks for finding! Hmm, but we should return an error so that caller can
> > rerun it. Can you make this return -EAGAIN?
>
> It can't be returned right there, though: kallsyms_on_each_symbol() also
> returns 1 when the functions of vmlinux fill the arrays exactly, and if no
> module has a match, that's every time. I had an LLM try it, and no fprobe
> event on a function of vmlinux can be enabled any more:
>
>   # echo 'f:xt/dup cmdline_proc_show' > dynamic_events
>   # echo 1 > events/xt/dup/enable
>   bash: echo: write error: Resource temporarily unavailable

Oops...

> How about returning -EAGAIN from filter_match_callback() instead, when
> there's a match but no room left for it, and letting the walks go on until
> then? While a module with a function of that name was loaded and unloaded
> in a loop, 3 of 406 tries failed with -EAGAIN that way, the others worked,
> and KASAN had nothing to say. Without it, KASAN reported the overrun on the
> 34th try.

That sounds good to me. And as you tested, that happens only very rarely.
So `echo 1 > events/*/*/enable` returns -EAGAIN is acceptable. (or just
retry several times in register_fprobe())

> Yifan, can you send a v2 with that? (And are there any fprobe selftests
> we could add the reproducer to?)

For selftests, fprobe event tests live under
tools/testing/selftests/ftrace/test.d/dynevent/ (see e.g.
add_remove_fprobe_module.tc for module-related testing), though racing
module load/unload against a wildcard fprobe event may be easiest to add
as a new testcase there (you can use trace-events-sample.ko, see
add_remove_fprobe_module.tc ).

However, if race conditions occur only rarely, it might be best to avoid
testing for them using kselftests. Since it is impossible to perform a
deterministic test to verify the occurrence of a race condition, it is
unclear how long such a test should be run to be considered sufficient.
This type of testing should fall under stress testing rather than
functional testing, and my understanding is that Kselftest is a framework
designed for functional testing.

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

