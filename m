Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246680;
	b=UFi4DI+XKQ/cZ8QZBUgmYTTotviz6ZvWLlMZcGjSvq/f3NIu5GH7j9alC9nyLRVz1StR
	 T2vknQECrb/jxmFGYejJLz4QXYVPheVffP6Kj4PevtS2yIGJsbv4NljgnXZnlyEYX5Ei0
	 IYfNqBiBodC39o8x93dCDsZ2DqROG9e7smH0DzNFv/Hkcte5HKimfO56bHwiTxGArY6sm
	 /r+zO3KEFZJafRDWEPyvIiqJU56o9P1P3R/pMLMmONWdfLoYCfvTtEzVmGFtdlU7HlPlf
	 0B7Sjy1hvcV/8Ojxcg8jeY80gGPRFtGsdesY/pIo/C8PyjcHgPu6RIu4mzITL1icw3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246680;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=f60cErMcNV/SGvZIohPJaKq7RyrozGCwe6o+0UMosio=;
	b=vyVTGbyh0MpAubRGlAPsKofgU8qHyJ/BrIEENOa/X3fcvyThNnWQG8tIbuCyP/Ci0016
	 F3G7NGQevmwh0HJtTiXUr/YCXwnIAQ4kh2QTD5nA6rsJiC46KQaVr0/YhPb/y4Xwdq2YO
	 +kXfVC3XMuRBZ7ufQf8TvGnf2BVegaOvpJksjplgivuIkcqOdYcTjo8M/L17ry+Eh8pS4
	 pSjwrFIqfKid9rdG1vgt4KbPWoprxG4KfVHszE7JvFa5bQAo6Aqv7nh1E/FM0QF3Itkr1
	 OXZcR8D7vQAjCjF4zNOD6erC6ZLOq4ZbXl3mel86wa/Th0Ez9oOqqYwS6YbEXo0ybrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=KtgQ34Lw;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C802606A339;
	Mon, 14 Dec 2026 11:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C802606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=KtgQ34Lw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=f60cErMcNV/SGvZIohPJaKq7RyrozGCwe6o+0UMosio=; b=KtgQ34LwOPs0GDGUQPRxg6Ow58
	HmhH+rlZbXm1s3XaO0J5bJdzd/zyOo2Vij/9PPgMCZ2F/FG2SfUJvEfLi8YNutBxvsOUb1LHkIOc/
	TzqxVaOXzz+Tr4mBTG1O5yU7ACGny2SWiZMPxp+9nbHi8rp/dZHw87r3IIEA32bIWLVy9mgnMA1pK
	Rw70PrECr/O0NS0hbv0Cs9IbxLW8ZpnccEhsPGwBfpCl8hmA221B0Ksy/V1550NFUILGgX3OLUJPg
	+1vWjzOr2KekUnF4hCtEYu1dariloI29NLBm28dVKbT3Nnf5s65ocIqsmDitfvRzMiyEAGnqfuFVJ
	+jjlnuYg==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3xY-00000004ZyB-416A;
	Mon, 14 Dec 2026 11:11:12 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 56814300462; Mon, 14 Dec 2026 12:11:11 +0100 (CET)
Date: Mon, 14 Dec 2026 12:11:11 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>, linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 1/2] uprobes/x86: Emulate ENDBR as NOP
Message-ID: <20261214111111.GP2668804@noisy.programming.kicks-ass.net>
References: <20261213-uprobe-endbr-v1-0-fc7927b91c41@s.mail.nagoya-u.ac.jp>
 <20261213-uprobe-endbr-v1-1-fc7927b91c41@s.mail.nagoya-u.ac.jp>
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
In-Reply-To: <20261213-uprobe-endbr-v1-1-fc7927b91c41@s.mail.nagoya-u.ac.jp>

On Sun, Dec 13, 2026 at 08:02:19AM +0900, Zhengyi Zhang via B4 Relay wrote:
> From: Zhengyi Zhang <zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp>
> 
> With -fcf-protection, which Fedora and Ubuntu build their packages with,
> most functions start with ENDBR64, so a uprobe on a function entry lands
> on it. branch_setup_xol_ops() does not handle ENDBR, so every hit
> single-steps it out of line and takes a second trap.
> 
> User space IBT is not supported, so ENDBR executes as a NOP there.
> Emulate it as one, like the NOPs handled since commit 610f6e14c29d
> ("uprobes/x86: Add support to emulate NOP instructions"). Commit
> e7ed9d9bd037 ("uprobes/x86: Emulate push insns for uprobe on x86") made
> entry probes cheap for functions starting with "push %rbp"; with ENDBR64
> in front of the push, that no longer applies.
> 
> Check for ENDBR here rather than in insn_is_nop(), which is also used
> for kernel text, where ENDBR matters. If user space IBT is ever
> supported, uprobes must not put INT3 on ENDBR in IBT-enabled tasks; the
> comment notes this.
> 
> trig-uprobe-endbr and trig-uretprobe-endbr (next patch), M/s, KVM guest
> on an i5-1240P host:
> 
>                     before   after
>   uprobe-endbr        0.38    3.15
>   uprobe-nop          3.12    3.15
>   uretprobe-endbr     0.34    2.03
>   uretprobe-nop       2.02    2.03
> 
> On the bare-metal host (Linux 6.12, unpatched), uprobe-endbr runs at
> 0.90 M/s against 2.79 M/s for uprobe-nop.

NAK

https://patch.msgid.link/20261112080406.GA2668804%40noisy.programming.kicks-ass.net
