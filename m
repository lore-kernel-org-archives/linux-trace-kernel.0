Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178579;
	b=lw5Lmqp0OlpLzIAJXewc80OplImSptCT7zWkeCrI91G0bn8Xi84ekct/jJUQLfGfUgIG
	 vOEXNA8aDi3FHB6xIM+OdH0ZpMLNr2vS24m4UIdtMrlf+kQp4AEkNL9cJ/wzBRo4hrkWK
	 NoS26ZHOTU4ToU23MgQtTY1pmMJImUCM9MkAucitM1EW9O/t/ySCvX+xvpr2Xg0EPZprB
	 fT6WulGLwbaK2Lcisj28UaJsxiY8M6x6u5GLmgMt04kyoGPd0u60ee3dtXe2sWuyxVCE/
	 I4X5cKOS8bKkehqvsbQv1mPZlDo5XgnThTkdPf/WXSkScEdBo+Al2Nokr7OnGtI068Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178579;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QizeHDU7qiAzJ7vcT4rfkecbDLunU6K6kUETWYC6I4g=;
	b=Zk3107pPbXAZcT3dgs3kUze4OVy0gLTcQtV4zxFux7g/IfReR8GN7JI1FvcxX791eyKX
	 wUHw0biaZQ922s92BTU2VlrNnXeId43cwHPsSL9Uq08NkOwsCWno/An1T1VI31GdWR8sv
	 pDSZXrcmpF7ZxGZ/GDy2j+kCzYG4yWyCMFfMeCVDR4sntiOSKFFbwGRB3HzsIDp/z3zhl
	 ptAxS5qFZqdTid/RmLTof76qxBoUFUMNryBgW6Y6AIB68fEW/kmAYhcdStmm4rhJJ15D+
	 CQfMWC7GTWSj2zoSs2E+PZSbnRWUAsdcSKupxOv4AwvPzn92YyWfjV8hmo18PgLPQxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=fail reason="signature verification failed" header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgqX4Jtp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A26C7606A32E;
	Sun, 13 Dec 2026 16:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgqX4Jtp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63AE51F01569;
	Sun, 13 Dec 2026 16:16:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178579;
	bh=QizeHDU7qiAzJ7vcT4rfkecbDLunU6K6kUETWYC6I4g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XgqX4Jtp7/G/zgVCCA0Hxpm+KlwaCqWsQRwzZ7/K0thfJa6CHgm0X8+UvDtK/6Jjo
	 plurojzoWrXoB02rPjpXMy3raake7qZSKm0Wg1Ana6Z15XrT/YYs3kyeZZTeHH7Ntf
	 9i1O3c5EbvgYd3Ko7dJy7ufjhPn0RAIMqryWNUmyU0LYKO/p/OZrt89r3krUgVQc7B
	 261T/5AKTRufOUfMvgjOEC8Q8cSRRoSXZ5LEZX8cEwwSzmxUa19O6L7dYi+SDpDo7n
	 wXstZuEC7Y0CUAIaYCSIq6kQK/lTqNfZD1c9oJRv3+UNAsWu7+Hzc48jnFRSWTefZN
	 znBX09GaQIxAw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: ZHANG Zhengyi <zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp>
Cc: David Laight <david.laight.linux@gmail.com>, Oleg Nesterov <oleg@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, "x86@kernel.org" <x86@kernel.org>, "H. Peter Anvin" <hpa@zytor.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-trace-kernel@vger.kernel.org" <linux-trace-kernel@vger.kernel.org>, "bpf@vger.kernel.org" <bpf@vger.kernel.org>, "linux-kselftest@vger.kernel.org" <
 linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH 0/2] uprobes/x86: Emulate ENDBR as NOP
Date: Mon, 14 Dec 2026 01:16:12 +0900
Message-ID: <undine-1797178572571097212-cb9a69d0d3916ce4@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <OS7P286MB7762220945023E9A2207F47D98512@OS7P286MB7762.JPNP286.PROD.OUTLOOK.COM>
References: <20261213-uprobe-endbr-v1-0-fc7927b91c41@s.mail.nagoya-u.ac.jp> <20261213102315.73cf36b3@pumpkin> <OS7P286MB7762220945023E9A2207F47D98512@OS7P286MB7762.JPNP286.PROD.OUTLOOK.COM>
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

On Sun, 13 Dec 2026 13:40:26 +0000, ZHANG Zhengyi <zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp> wrote:
> On 2026/12/13 7:23 PM, David Laight wrote:
>
> > Did you consider detecting the ENDBR when adding the uprobe itself?
> > If there put the actual trap on the following instruction.
> > That ought to be a lot simpler and will work if/when the kernel supports
> > user space IBT.
> > 
> > I guess Fedora wants anything it builds to still work if/when the kernel
> > supports userspace IBT.
>
> Thanks, that makes sense, and it is the direction I was asking about.
> I have withdrawn this series in another reply, which may not show up
> in this thread: please consider it dropped.
>
> It would need to keep reporting the original address to users of the
> probe, cope with a second uprobe placed directly after the ENDBR, and
> make is_uprobe_at_func_entry() treat a moved probe as a function entry,
> since it would then see the following instruction.
>
> Oleg, Peter, Masami: would you take a patch along those lines? If so, I
> may give it a try when I have time.

Yes, basically putting uprobes on ENDBR is not a good idea because ENDBR is
for detecting illigal (maybe malformed) indirect call by #CP. If we put an
INT3 on it, it does not work.

It can be moved to the next instruction automatically as same as kprobes
does. But it will change the reporting regs->ip value and need to tweak
offset. (also there could be some corner cases, e.g. if a branch in the
function which jumps into the next instruction of ENDBR, and what if there
is another uprobe on that instruction.)

We can just reject probing on ENDBR, and improve userspace tools to point
it to the next instruction. That is another way. Note that the reason why
I made kprobes to move the probe address automatically, is that the kernel
already knows the function boundary. In uprobes, we don't know actual
function boundary in the kernel, this means we are not sure where is the
actual next instruction. So it seems better here to make the user-space
analysis tools smarter.

Thank you,
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
