Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803978;
	b=ZvoiI6NIzg6SvS402mBkmqs/u2l82U+GjYjq4yD/K1FtVL5TRRnEwYOaKg913YXNtkS/
	 NFU7ygu88mUu1jKeZYjHwayx1Bl7x8gnK1yKQQBIonyg26wdRshlBntE4cHLIGk9nt40b
	 1pibPtok1PaTrsgH/HgQ7OpopNhgmTZc8R14ywWHuNqPiIjr99fvMf/fWxc0VM5g5CrZQ
	 RP14wUoonDAjHyNW5Fh+PXKW7bgNG1R3pWwd37izDSMRaqVOZnfS3T5keUJ6ZvBLb88KQ
	 HVT3JFYIbsOl/WpU51/kFsSRCAyzJNqMQRa2LK94Fb+CyptTnNnsMpJxtYlBAgKnl3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803978;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=wezGbT7ZcbLY2STkg61Ll6O0HG0NSfkGVMxAsDTKxpE=;
	b=fIsDfLGdhZGdmZsAi+zMsJzRFNAZfYx6/rVEGDuquhy0c89lpTfWl1okv3ysoaEq0hUr
	 ekITiMYvto/bICLDOhvUXoz974z5pORiqi5QMJrxArbW4U4/8M9UB+LtUPgBiIvVzMTQ8
	 ISoxwHKxZPiPYaCiGgI/QhiKWKosYAtYPBtPcQsDX3NGzDl7WNQttSWXTiz1fP+JQff6B
	 Yxc1LtLIPBqrXPT8Xoy49G0HHsMv8/3SELPQzSreVsJcw/Z1O1tsirpHmxUHvZDDaLCou
	 lRJrG3evXmDgSsbtKXKVqBtBs1uF0nWRxxRnlZjlFWuCuG6nvsOqOn1BCD/vGyxXHBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cgJ4xTq4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13BDB606A31D;
	Wed,  9 Dec 2026 08:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cgJ4xTq4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FCBC1F0092B;
	Wed,  9 Dec 2026 08:12:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796803977;
	bh=wezGbT7ZcbLY2STkg61Ll6O0HG0NSfkGVMxAsDTKxpE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=cgJ4xTq4Twn0LigEUC4grmsBJ/3/LL06leqas+xjZF5ku8Mk/bM8LOf5PMmWyDkxc
	 eHEAslbtMtmeWlAnqJTHIGTFWcz/afkS60sLbbCHrCjFNJypCwkbmk10iz3cp9Yr2P
	 gfS/G5v3MeKxQqbqiTLSZdhGD5RAps6cQPDwYFMiXF7AMIC2pZGfyNDUzezD6zYEfI
	 R6eKjrYOm5ENfmwLyMijGFYG2anDc6ZU/DAOqiFtwgwdANXxbTS73HdyOOUPQe0WNz
	 8d+/x17u8keLi0E8tLUiDUP6RrMbSZlhMekP9OWpPeWrw2bNN2bGlFHN1MWpusMgpy
	 fHUPU3N0dowug==
Message-ID: <4e129edb-089f-45d9-8108-27ce52313b83@kernel.org>
Date: Wed, 9 Dec 2026 08:12:53 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC bpf-next 05/31] bpf: Add bpf_get_btf_vmlinux_inline
 function
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 Jiri Olsa <jolsa@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Masami Hiramatsu <mhiramat@kernel.org>
Cc: bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org, x86@kernel.org, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Quentin Monnet <qmo@kernel.org>
References: <20261202123035.10335-1-jolsa@kernel.org>
 <20261202123035.10335-6-jolsa@kernel.org>
 <DNAPYFJQ1J08.3UN9PFKUN2OBX@gmail.com>
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <DNAPYFJQ1J08.3UN9PFKUN2OBX@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 1:50 AM, Alexei Starovoitov wrote:
> On Wed, Dec 02, 2026 at 04:30 AM Jiri Olsa <jolsa@kernel.org> wrote:
>> +	env->log.level = BPF_LOG_KERNEL;
>> +	btf = btf_parse_split(env, "vmlinux.inline", data,
>> +			      data_size, vmlinux_btf);
> 
> btf_parse_split() does kvmemdup().
> That's a 2nd copy of vmlinux.inline and it's never freed.
> It was 9.2 Mbytes in Alan's numbers.
> The original stays in memory for both =y and =m.
> can we parse it in place like btf_parse_base() does ?

I think we could in the case that CONFIG_BTF_VMLINUX_INLINE=y,
but since the .BTF.inline section is not SHF_ALLOC we need
the copy for vmlinux.inline delivered as a module. Similar
to module inline info, where we also need to make a copy
due to relocation of BTF ids.
