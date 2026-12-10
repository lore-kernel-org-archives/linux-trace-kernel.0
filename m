Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907503;
	b=KZ/egp2Kgl3BVfe2ILlRJdjidKa023+RoNRElx6xPpUq4eGGm6UHqHiPjUkdhbL3J9Hk
	 i7sVM0e57Wv4u5fTHjR2VqqRBZY9OnEaRGk3+2AVmaR4N6opmWkKY1Nn315WW+TbMkkyE
	 lGZA6nGFt0TVfNcatUpbUOyStpWXuNkwE/dx16k7iLWCj2BS2E8I6vwJxTJZbyYyoxCpn
	 1h9ubTqa2LKZhjd+y/8JuFUEoLm6vAYym7M9zIXvO3TKdh8Y5CUNuJXssyRzxTt6E3kLq
	 3DT3plgREotcu6WQma120ELNfCNNEdoDM6x3MgHPC5URwj3gJsZwwwWvvmjcX3zF+ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=11ghDIP5Tfhhq9Xs5Sh54PaRX15SH+FsB11okgU5z14=;
	b=ftPaWtebinpXg4AGQbgBjYZzS4KBwwLKwaWHi3c78WrlIh9ul8SR+zxkrKrsyIQ0fcyg
	 3u4P3Wz2VF44QVN/m7fQ5dJGTTFTw9SllDoT336s5MfybsQj3dJGsxFR9hHnWfL/aez96
	 ixIM8g59E5K4tdwZk0rgzHZQ0s0AdCXfDTVN32my2+iF5ILjrSREqJQpKnh5KG2KMVBm0
	 wNtioJCGxgjnw/xggUM+XHAmxRydz5/tLmkgJ++oa7hp9euj1roN58daICfm6kjnxBjDg
	 4JycwFHtuqD51PTnj/17sTN99RXMPq6yC2/GlkNOGTlK5ovajDU0lmlw2hVRXP4VtOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXhc6T4y;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BECD606A335
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BECD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXhc6T4y
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so5744095e9.2
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796907502; x=1797512302; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=11ghDIP5Tfhhq9Xs5Sh54PaRX15SH+FsB11okgU5z14=;
        b=PXhc6T4yHp7O1/ElmaOdodOgXlDFuYq4lyz+u10j3mRzfGabAKmWcVwwOX68/jMyDX
         1MtOy+7Wp2K4mue3sA1pXdQgodx4RuXBfBaLkBxK+AeMktUeE1fSOcmNGxCz2IXBUeOY
         CqT9jXTEWTuH7gNRt2hFQ5egMtt4oE4IRPtO0g/KpTRcBoJQS9p4btjLowycxv7GSonb
         98mhmBAuw7PnCs3hEGgskzPIx6YtPGdlpTAkA0RmgyMHcm/wDX5XPhyhOcJSJeyl9HM2
         vi+bFY26o3MzU+dYA5EtNLwzPNTl9EMg6xogtgkV1FMbYdDaB6I5otO4Ot8o0yWGEAtb
         FxVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907502; x=1797512302;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=11ghDIP5Tfhhq9Xs5Sh54PaRX15SH+FsB11okgU5z14=;
        b=w2BVjbp8/4K6wZIo7AmguBa9502HnonPbII3KyFpzxTyAOhoKNm5yflJYn9TmaXdTB
         GQ8EKiBZ5ZLIF7inLqDKvBSNvM2lJFPA0Diydi6AV8ybVERirZCC1c5QmyNftPaJjmD+
         s6VVyLEKh85MynZHv6YJNUD+oTRx9BM7JWhTwipjSt0qFBi/nIB8sapW3Vei4531684Q
         QC26kC4PybbvvpAg7Ph378Jtog1XFNjMxOi3fUlAl2AnT74soi4VzJugrsqcAJ/4IA/T
         fTkXwv6o9DmjQzR+StdW2C3KN0qm6KAH9YIZEd7YjAAFvAa+KPMxrAc1GUn6oVgGp2G4
         6rzA==
X-Forwarded-Encrypted: i=1; AL+hErEQiHj+NAYV8w/FUdXR/GXQWK1q7eeZTGjHnCSMOh/4c0v6qQLIelnsfrovPfqtCyQeUtKSHX6P0CBp5GM6Puo+3lg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BeH4rGI61lHBFgDotip0Cdja56cNCK7OMOrPEVMWnM/ccfdsz
	dzSH9s42++D6Zov29ld6CP3j6CbJq07OM5TbYR8tthNEpYkr8K1f7zW5
X-Gm-Gg: AZFdTZf+/44HHqbPYAoKW6mT7y323QpO8LztYhtdsQ0JYys4003ASj1zjiaWlqVdmMT
	lBLs1pU3lMTgyYJIq2JQ39egJKQE9P8rF8iITopaGfzGPK7P2Rd2zYlSeGjapTP5uWWxE6v/nlD
	fN/YK+IZhnX6F2EUq1VcY5lmpTHPMgLlj6l9tjwiP9kwE76NDbyPYtJ2RbQoxhaANQ9PTj2U/xQ
	D8jo5v0lvVfJxrMkODovix9X33samyc4uimve7KQj0siJPcixEdtg3aXgBTnnCERqPVVVghuk//
	xPi6tpyHaMG9H1ogVamSTIU9VXCQTsvTSOc7QQLL22tt11W19x9zqUXkCSUsndf423l4z5c1aUH
	gp0BNjoqtHIORREoZoMzJ+NgY2ed5Y2JvQMbPxSVCEewyUia7QMMGsW5TlqR4M+PlCcMR9nLUhO
	COYkFLT+6K/G0h3+ULBjyeRFQ3uFagYawtxa5vJQi8PL3PuZGURu3SsEvmUxQJDt5Esv+PQDXKK
	bldnOxmxVIuuFla0aENOK4IXl3892bDRwhUC/V8mbEO3lRk3MzaQNIeBOW6D4eGDwm6DmHcWIKr
	eB8y6TUTy/1GMX/vN4IKiPc=
X-Received: by 2002:a05:600c:8115:b0:4bc:2553:87ab with SMTP id 5b1f17b1804b1-4bc25538924mr2161805e9.17.1796907501492;
        Thu, 10 Dec 2026 04:58:21 -0800 (PST)
Received: from krava ([2a00:102a:506c:e195:4fed:efc3:8a2b:e871])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9bccsm49842725e9.4.2026.12.10.04.58.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:58:21 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Thu, 10 Dec 2026 13:58:18 +0100
To: Alan Maguire <almagui@kernel.org>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>, bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
	x86@kernel.org, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>
Subject: Re: [PATCH RFC bpf-next 05/31] bpf: Add bpf_get_btf_vmlinux_inline
 function
Message-ID: <axqh6hdC4QJEtOyh@krava>
References: <20261202123035.10335-1-jolsa@kernel.org>
 <20261202123035.10335-6-jolsa@kernel.org>
 <DNAPYFJQ1J08.3UN9PFKUN2OBX@gmail.com>
 <4e129edb-089f-45d9-8108-27ce52313b83@kernel.org>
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
In-Reply-To: <4e129edb-089f-45d9-8108-27ce52313b83@kernel.org>

On Wed, Dec 09, 2026 at 08:12:53AM +0000, Alan Maguire wrote:
> On 12/3/26 1:50 AM, Alexei Starovoitov wrote:
> > On Wed, Dec 02, 2026 at 04:30 AM Jiri Olsa <jolsa@kernel.org> wrote:
> >> +	env->log.level = BPF_LOG_KERNEL;
> >> +	btf = btf_parse_split(env, "vmlinux.inline", data,
> >> +			      data_size, vmlinux_btf);
> > 
> > btf_parse_split() does kvmemdup().
> > That's a 2nd copy of vmlinux.inline and it's never freed.
> > It was 9.2 Mbytes in Alan's numbers.
> > The original stays in memory for both =y and =m.
> > can we parse it in place like btf_parse_base() does ?
> 
> I think we could in the case that CONFIG_BTF_VMLINUX_INLINE=y,
> but since the .BTF.inline section is not SHF_ALLOC we need
> the copy for vmlinux.inline delivered as a module. Similar
> to module inline info, where we also need to make a copy
> due to relocation of BTF ids.

fyi I plan to try to do it all in user space first, as we discussed
in the other thread, and let's see how bad it is, I guess we can
revisit this later

thanks,
jirka
