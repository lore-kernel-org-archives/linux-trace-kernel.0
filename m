Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262621;
	b=oRX/IS1lQf3c4gdJDTv5UYQB8b3YfWtI76mintGcXJd8tuLyBstDpnb7JI6g22MEmBlG
	 3K8ajkLkWZJwlgfrIA4Py4JgtpKo9kTdRsG3q/0mxK72MIdVVzgnlnGFej8fkydW2ptsQ
	 uZTPlZN82erhqAYQDpb6MYHpFODRoRJZcdjbnKsDELDbqpcqHHeI4953BAM8gOvcP0H4h
	 CwyvbewHntLZrnIcDqod4xhKiAhtETAIrgRf4Nmw8JJ2ghPeVvtmDZdthQ1/sR87/Mg0B
	 lmCTC0t8b0xZs3kScOwoZMDxbTViBDsc91v3wkAacadhGweztM2DohaMDO8g5aKQJrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=HH02JO6fVJYaQZ0UK+Xtjbu2ntx7UGaxFh/ZYexmuRg=;
	b=eXaYQopAqvgYbj3BqcR7ZibbMWNy2sp72rYffY6BvCiAqndGb6SKrWhg9jxn+aItup3F
	 pGe6lGy72ZrWkssstlbD+AU9B1rZVnwOBq14BVmjo0fzsQpdvGEzzBGQrXDnlv7KuRYB4
	 ClU+Sbo4VTDXFJCaqTccdsf83UERP1IF7VwqvtE62l2QDWj90t1FrRudxAGitqeadt/po
	 BOOOWySmuSpIhr4NfA6Mz6y7uHcDT6GRjDWoFPs/X0VxyF/i6NXQRPPe4m3Y6Yz+SbQgV
	 J1YFeHwVshjDrQDS+qk/2yV9JU4N5jxbehsv2j74hAaJe2Uluk1R9X9I66z20MNBmUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eneZvuOQ;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D676606A32C
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D676606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eneZvuOQ
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0621eec70so100419365ad.2
        for <linux-trace-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796262620; x=1796867420; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HH02JO6fVJYaQZ0UK+Xtjbu2ntx7UGaxFh/ZYexmuRg=;
        b=eneZvuOQHHzyIAhTGsy33c8v+dv29LgabUI1q0BigRreGjTcV9P+B+NS2VIIi1IAlL
         B69mPQqwFHLtoIayez5herT5XRiQJvFDrB7NbMdOkAr9yF2r/5exktuY7sl1cz8uvLhr
         kjlDpit1CEj523DfxllP/RRvplCtrdoBWUrTf3ZjCsZN7/6GpOpYqt5juK8TUWOzfzKZ
         IenMT6VcJ0oNcQrMm7Y+IzBpAgNDF1zEVyCe7RCHHGsKe0z1XYJTiADX1RUIgd95w80k
         1faidqarEjOmsZ8IdH/D5efj1GYKJJzThk0lEmw/JnOyP1J9ROAX9eewaoPfqajSkJn7
         28/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262620; x=1796867420;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HH02JO6fVJYaQZ0UK+Xtjbu2ntx7UGaxFh/ZYexmuRg=;
        b=tyd/a8h9EJ4cd7cXoM2NCU6tXtOkbCwFqT9vmShNmTK21+YmQn8V88egk91xNpSze6
         CaHH72LeuucrW6bosfaDzzVTvMEdXM1OuNIpTknY3FJveJKmI2fbJIGHcTNPMDu+3bu8
         IZIqLJvK3OVOx5xDcCucPZ+i0c1Yn72OI/lOI/WduME50S2mI5luK2rorR3KCyv5lhKU
         oXbQPnuB3Qfw4qCe/xlHsYNSqtYI8oBaX5buK5cZiHtSnCezHMNEOlFFgg8RpAPZmS7a
         nD3c++aZ6w/4ZyXT0rEVGrXdQnBRHDHf1lLcCrIdKH8tP0kKW96TDrkBHcIHrCQlPWN9
         HeOA==
X-Forwarded-Encrypted: i=1; AL+hErFCw1m1+J7acuavSsQXrm9joxinfIR+My3RGwvRgLj0+3wgylKs+DyJBZlgz3SmPuQ1ZJEnqEUc3TiAurmo42RUsdk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9GBXBRX5gH3GqLQYEnOaJsnW2U15qxJNNXbLcCUKX9QX5F1XFv
	ufB0RxxgvDSDqFM7QW84/EYJjQwZqyhM1FtCegklH5jMfHfX0HUvN584
X-Gm-Gg: AZFdTZdj8FpB1MTDIRrY9/ErCqVq/DfmX2ezOhrQNtjGIw/5Mk9Uf3HN159nNvClbes
	9zYWxX5ub6YkTBGFnRtXd7zZEy8ElLqABknt4uBR2zeoDytCjzSKo/h1T3C5oEEfjNNtosoExR+
	Za7qTVvvUCZwlPdp434/8RORTvfdxTEl8H1zH4hRFSlUYDG6D1Y9UigMhjAiiPb7OArcdqrJ9G7
	Om4Fzn+wM5/bwswmnYdMMHm4t0CLNE/mq67yGOm6bWSaCn+L5qYQNwcwFqOGKdpy1rIW0AQ+iFq
	I0ACQWXU6LHsxLui8DFpnpXIcdiE68yPpkP/FIl1kw2SL7rP3go2iXUTAZChr7APNe70PVNq5Y0
	5qkJCu/3AnXZR0N5kbH3aciBJeZOLLSnGIDkdlBcmOcqfkSa4T3iZ+yrvbL1gYpQMEbP1gWWbpy
	1Kr3QmpUx7i2k8hqj33aq4CdW0eyaiIpBvpqNXSMhb/ZKbbKnOmwnfcVA36CRKWc2IT4BMOaf1B
	G02vcsneE7D20wodlvoeWmkPTaDh+TuKG7KYEE6MTL5xYbzmORmCgvSpV9muHFASSF2iOQSxZnA
	9rVQR03tbWmzwB4ZgP0udkpJCwGXl7lu35k0fXm8415BezVoHI7JuPBsH1cjEXafZy+JOlVfgxn
	kx2PvApjw/DSzlmZepzR7cmNRFMUWRdSghw==
X-Received: by 2002:a17:902:fda8:b0:2f1:1420:24d3 with SMTP id d9443c01a7336-2f1142025famr217539125ad.52.1796262620347;
        Wed, 02 Dec 2026 17:50:20 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1f2csm212378275ad.22.2026.12.02.17.50.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:50:19 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:50:19 +0000
Message-Id: <DNAPYFJQ1J08.3UN9PFKUN2OBX@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-trace-kernel@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <x86@kernel.org>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Quentin
 Monnet" <qmo@kernel.org>, "Alan Maguire" <almagui@kernel.org>
Subject: Re: [PATCH RFC bpf-next 05/31] bpf: Add bpf_get_btf_vmlinux_inline
 function
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jiri Olsa" <jolsa@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>
In-Reply-To: <20261202123035.10335-6-jolsa@kernel.org>
References: <20261202123035.10335-1-jolsa@kernel.org> <20261202123035.10335-6-jolsa@kernel.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 04:30 AM Jiri Olsa <jolsa@kernel.org> wrote:
> +	env->log.level = BPF_LOG_KERNEL;
> +	btf = btf_parse_split(env, "vmlinux.inline", data,
> +			      data_size, vmlinux_btf);

btf_parse_split() does kvmemdup().
That's a 2nd copy of vmlinux.inline and it's never freed.
It was 9.2 Mbytes in Alan's numbers.
The original stays in memory for both =y and =m.
can we parse it in place like btf_parse_base() does ?
