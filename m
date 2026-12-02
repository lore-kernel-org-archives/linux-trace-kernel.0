Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206392;
	b=L1uD+iE8H6Vivi+sZiG4qjwLJH+JNOiXhQ3CCGS1sOL6AoqWvZRDwkXTlAZytll5rGg0
	 O4ReybzSQh30nE7xzYFGCrokLJjxlElq0RDJjCSNUqXV4pWPs/mjzsbVDLP1enWv/NUz/
	 D9wBYdxRYqH6WTx0SuZ4fuI2OtnJMTl/H8CyJvd1Brkz5ACfQyk7J5gTMDIh1QWFbn/Hf
	 6HWfyv8SF9yFQ50DXGLI3dJbKsNrEtiNvxQbyt1lFhmgjcfqCfWZ+lGOI6imAlKmPmi8k
	 EUCdxdZ8VsBLib+QzOp6XWziWEwS4yWyjS4rTZ9GZYHj5U0P7lMUkktqO7dgCBVxLiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206392;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=4riRNexaJ9OvAhaqSVW1jxJvgd9E7J3DQgRvlFnexO0=;
	b=nHRi8/mLABOBpR5LXIDvnqLvQETZW8UX1e2rz+RBbs2PheALHhFn4UY2jGiqwAJKr3mQ
	 yvr2nXK1X7kksv+SocbXKWuw/6X/mwc5H+rivndUgRUN81QdzGLJlTkDkqALWv3OjfqSg
	 qN0KUgh+wo9CwlfiYAZK/DvYvpKec87AAfwL9A/iFPtxO6iIbjWrLL71OBijlnJBRYcu+
	 Cfy+BiVChIRGcr6f/rQO+1HrvEDJnDGyvEVBvV398DF37MuMvL7sMYBodqIpMHv2V0EpD
	 OAssyP0Wd7zFgmn5+RXd2y9D3pKMs5xmt6KUSN14zi6rWstfFhg48g3QBv7qCNlOhRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=gnbHeKTq;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=hz8+q713;
	arc=none smtp.remote-ip=202.12.124.139
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED93606A692
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED93606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=gnbHeKTq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=hz8+q713
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id A42BC13000EC
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:13:11 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 05:13:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796206361;
	 x=1796213561; bh=4riRNexaJ9OvAhaqSVW1jxJvgd9E7J3DQgRvlFnexO0=; b=
	gnbHeKTqZmOWzLCc37QPjlg8rMNQ00TrEitYQuZRxJckZHJFdtpNsiZklUNTyNTr
	wNJkzMmghIxXXFAAF3+jVnsDNespZX9r7PQb5UbzdzmiWQzAv0ImIYWzIN4MXVzT
	auL/N+5jvQ3UntNzvZ2/mwDJfK20OGqeIloBYwvRZ/O8TG0BgfhJpwbh/vdsEg17
	Mo4KarDrtlYFBWq28v3CVzmquw1Rq68fJRm7cAdLjO5K7p1/j5kjgVHH1F8JC193
	puW3Pn+psBCzUwo8QuaBZz9iIWrzpkiafvwVoLV6pMJxsB55xko4i1/qO0TftR25
	rP/jlZL5w6hdF5SMCQ2+8A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796206361; x=
	1796213561; bh=4riRNexaJ9OvAhaqSVW1jxJvgd9E7J3DQgRvlFnexO0=; b=h
	z8+q7134oPP8mw7Xo0HisMMNGOaoh2At1/hYoplbAU+I9pCE6POgAa49sKXyylOK
	Aipd3ussTWI2hh/GZplZd7XkcSXg/EX2JwflerOfMx4OibFRkVZOaHinR7T0PgeM
	5KMlRV0+fvPH3XKzFhJ6kKluxKXd0hfnAhbBDERuMXgrmYp6pBQ5P8pGy6g8O1ex
	d99bGHPqEK6TevM8+YfnD/kuhpJMwayIveUrDtzkFwIWUCQ77f7+qTThj7YUzE+q
	NtL6A1q2dhgFUT569udzJHwL0Wx51+MwWzGz/50IrYZqyoRdz9wyw8XPsr9uWhdQ
	MGtEjOYd6IgQ5gx0GM2Rg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796206361; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LXRyYWNlLWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:u6lsg8AxUV50QjQTrJNNrtuiOMaLM3e+rNzI/973kL3IjeS
	pp1EccEcrNDR7Do3qRDOq7KR9vS9QvxY1YSpIWlCmtMaCtszD1El2g/Ja4GGpWFl
	pJhzRWrmtiNlVBGQAbUXrri39kZ48ixdpNqpUbKPtqItjW3MT9MV2SAuB+tRGJeR
	QUnTcaWDp4ELt95n1bX2kY/JrscfzpLPOlscN5exp/PHNL2z46UqrgxumhedFu/M
	RNtSDcjToIlhN/v/xDm2n5YqoOZomGL7Tk+0SSESqCsUer5O20FLXMRxIP5mNIxx
	p5LM7kB/a0xfJdVamaOrWUEOXXWfjgsqTAjXtNA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:CVm7yMYDeSSwHulXY2PBOfZncHrSlEZvGtLfpUsCaqQ=:4riRNexaJ9OvAhaqSVW1jxJvgd9E7J3DQgRvlFnexO0=;
X-ME-Sender: <xms:De8Pa2ZpYo0iXx9Oj0VUWWZdEqlRaLIvPo56F2RP-ozs2mrF1BlgPQ>
    <xme:De8Pa0NYLxc_0SOvSu8IltSSNIiakeE98jG4VH2XfRCmHQnZvMCtzZw2ORaoPG0ep
    OlSAKP6hmvibbXAHEQXPJNxBTtxO2Ti7_x5GhfzEw4RaS4sxc292QlX>
X-ME-Proxy-Cause: dmFkZTGBEQlhQB1LyXve94kGK5Hk2HEvNuzuza5zv0eZO8CrHj3HRzih/OjIvt8jiyMkHp
    CEMtWzRtMax8lChOT5lH8aU4uGEDwhR7qfUBtYeYtd/20352VgOnn9FdxZ4Y0xRuoEUqew
    cktea6zh7YVQZPz1bNf360H4GnRBOKHg1jsu+8mWRBHzNzHHz8FOFyal240jFFNC7kwKjt
    kIWRJrp170dFtWNEe7MbYP2uH0IKemVDkoKxf32wBrStvvZ4vGit3XFHrSEy/Wi9noBmBF
    eH21drexfjdd2L8y8BwyEJMz/FgvXl0v6JZ48UIP8Za4T6CLDQwGbIPUwVTTxIQWzbpHj1
    89hjrEOU4UebyY2nuYLWQv6AfNU91s+RN1kUqi9AoB4arandGbWImP7btjxYWxkj0tWJJ2
    yORRu6p6G2dPXcyTODccL+loUw5ZMTJBy2iFo3nl1lhNbAgATwVHxKraOAgVYVdVaXb0hb
    CquIdbVenYjZeVM+IzHPljftF+/nJQ5LvT9w1d6//HHcGmBVVNhCUEMVI6NQvTGlbTF3vh
    qmr+tDi+tq37JIq1pp5WYKVf1YxXmdHLaMzO/cWe881EhlljMcWB9TvQ9uMtG2KWiGZhew
    m0ukph3Nt5T4P6XZnkJ9VTndvRTMUx0zs3djL9VwC1iaVcPh63uKwfHPdXiQ
X-ME-Proxy: <xmx:FO8Pa_ljqTI8U08EIa76nQM1mhz4fzVnJ0Pc8kCoRS03tC4tVY21fw>
    <xmx:FO8PaxF38bCpS54AirFJWIKhSS0VNn-uBjwqqXoBJ3Pfcgl1LKy85A>
    <xmx:FO8Pa-zvPWjhKYFwq0rEdf_jKB3KQdm-JHuuQ12UUmpRu2Pj91M1Rg>
    <xmx:FO8Pa4xZEmtzTKb0UkDk4xO_TmPEYsnyjgM7UUkjY-SHDU-Hz2Jl4Q>
    <xmx:Ge8Pax79ydBshHxt68FItWu0YtwUzUaJt29Va2K0yGVxLDztIBzbsQ8Z>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 014A832A0099; Wed,  2 Dec 2026 05:12:28 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AmLOnDnrtCF7
Date: Wed, 02 Dec 2026 11:11:58 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "James Houghton" <jthoughton@google.com>,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: "Sean Christopherson" <seanjc@google.com>,
 "Paolo Bonzini" <pbonzini@redhat.com>, "Jim Mattson" <jmattson@google.com>,
 "Jens Axboe" <axboe@kernel.dk>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>,
 "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>,
 "Albert Ou" <aou@eecs.berkeley.edu>,
 "Madhavan Srinivasan" <maddy@linux.ibm.com>,
 "Chris Zankel" <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>,
 "Dinh Nguyen" <dinguyen@kernel.org>,
 "schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>,
 "David Sterba" <dsterba@suse.com>, "Alexei Starovoitov" <ast@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "KP Singh" <kpsingh@kernel.org>, "Matt Bobrowski" <matt@bobrowski.net>,
 "Peter Zijlstra" <peterz@infradead.org>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Namhyung Kim" <namhyung@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>,
 "Masami Hiramatsu" <mhiramat@kernel.org>, linux-mm@kvack.org,
 Linux-Arch <linux-arch@vger.kernel.org>, linux-fsdevel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Message-Id: <6b1c50c6-9f10-41d2-b92a-100e6de84274@app.fastmail.com>
In-Reply-To: <20261202023920.595207-6-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-6-jthoughton@google.com>
Subject: Re: [PATCH v2 05/12] perf/core: Don't unwind the user stack without an mm
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 2, 2026, at 03:39, James Houghton wrote:
> get_perf_callchain() only checks is_user_task(current) when the regs it
> is given aren't user mode regs. That's fine for perf events: a task's
> own events are torn down by perf_event_exit_task() before exit_mm(), and
> samples from CPU-wide events go through perf_callchain(), which already
> skips the user callchain if current isn't a user task with an mm.
>
> However, BPF's bpf_get_task_stack() (and bpf_get_task_stack_sleepable())
> call get_perf_callchain() directly, passing task_pt_regs(current) when
> called on the current task. Those are user mode regs for a user task even
> after it has gone through exit_mm(), e.g. when the helper is called from
> a program attached to exit_files() or to the dying task's final
> sched_switch.
>
> perf_callchain_user() then unwinds the user stack without an mm. That
> access does not reliably fail: the user half of the address space
> belongs to whatever mm happens to be lazily loaded, if any, so the
> unwinder may read another task's memory. This affects e.g. arm64,
> riscv, loongarch and csky, whose perf_callchain_user() doesn't check
> current->mm itself.
>
> Check is_user_task(current) regardless of the regs' mode.
>
> Fixes: fa28dcb82a38 ("bpf: Introduce helper bpf_get_task_stack()")
> Signed-off-by: James Houghton <jthoughton@google.com>

Reviewed-by: Arnd Bergmann <arnd@arndb.de>
