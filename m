Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262300;
	b=UwPkMANpo1euJZSOmOQIGiitvsSsCa4EBiIQJPbOypnh1Yklra8jL5sCy/AUP9uQNiFA
	 +B/lRN9fqF+LIh/c0LMCav4cUh1hUhS9iCE2yFxI3MRcv+dsQiz4cJT+mBZEwM4h9Ttre
	 Gl8KlCzaJdwf2hyVds2bVIKdGAmuvyT0smpxNf7HCtovAbemx16kgfpsQ+D/Vn2usb+1G
	 vqfh/nOsClFqohgFWVvEbpVi6xTzHhKqX0hLP50G+3XYXKhdJofdFmbmEpXAm3lJgvT6W
	 fjHytzjmY35+B9V7fBDwIqpJ3SXiocXq8VIYx+oC3kqKXzQgl8WRC4f60C4HGQ1lo6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=Q6HElhFRzIDtj+90iRcSgyDIMkEgdd52gVGd2rSFluI=;
	b=UChltNsLc0Yr1BPiV6a8YZiZdq1WkBi7NMbwEMmX+OSk4YZzomOYg1E0LFa2Kif2Ogf4
	 vKJiuIP/BHfVNVsj3sTTYieajqzdtcjRnAr/8q/B+AVbEwxzuIzOwQeFrjIMSJxo7VKuF
	 9H6RZt4iQUIi7AD+tw88VPcy32IAw5ZKYBTBYbAsXtWxW5Ul9uUcr4ACYLuC2D72ESKjk
	 PCRlPpXWUlp720jtS6H5cD0OYnLRM/idbKYGF6zb2r4hBOaceOzlSwM1E3NfppEF1x/L7
	 GTvpE5t0L7nwjgkGQos4mnN7etcuWfW7zCmEdNLFqXPrTafCUjt+XRWliAKLPYEsmVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PlZc9YQS;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E74606A32C
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82E74606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PlZc9YQS
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so10927036b3a.3
        for <linux-trace-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796262299; x=1796867099; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q6HElhFRzIDtj+90iRcSgyDIMkEgdd52gVGd2rSFluI=;
        b=PlZc9YQSwNPZIQDstGYRW4Sejb44GfF78cCkbIdbDq0F/H66ZUiEGvFU+8RxaQE9vD
         3NkO/D+kQCxjHjvBhsiA1CVg1pb46CK/ciYhNSTHadPZvTrPYb5k8OaO3nclb7D7udkM
         uNjXStIDGquKvIAFzWExC9WGXJadQhR4CQ2SDO/nScwGj7RJ2SQjmhH3xvJkyvv8HIQn
         G/0eK2JPwO6rYhBF591fFL/Q5nS6+mzpTdk/+okDiqd90CEIL+oYtA/lmHzYg2dH7dNs
         nJg+yatwThHfjdXf0cCXjDe828FwWtj44Zk7Ot6sLZQEoJ4HsVYSEBcMGscQPLbVj+md
         1PkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262299; x=1796867099;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q6HElhFRzIDtj+90iRcSgyDIMkEgdd52gVGd2rSFluI=;
        b=QRfLOADeaDU0Q9RObnwp8Ysefeb0h6DT2WSeFYSR1OrewXc3oNcOYvOm9gIrDBxZ/j
         A8lxOM/tAVPTtUEGcSZay0ywOq8lLdHpWshXdiizXE/gZimpu/+VW2vXFs3Mr9qKJzZx
         mVSmQfHMH7AohuhjXN8q57Fov0tdkpnkt9tHiQSk3izRCXrv726F79j2v7UmGfEc4/di
         //m8wbrQ5twL3z7bSCJMux3K5VyH/YDWJJehW7lz0csJXyURFaCFIOkN+xchRMyioU4R
         I7QfTdd9DjkvBNOYv5dNeUVYz2dSWvrZ4NYfJNueNGqrQvyG8svHh/s3T9aMpBUKoSm7
         2zKA==
X-Forwarded-Encrypted: i=1; AL+hErE3oflNFEjBxSbfCuRvhLt9eDQEQO3czL0+hWunTaw4bihDrUCPLI3dJLEQ4g7RILOpUcrggwJfAJQa8+IlxsNNKiE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vBZ9ZvYjZl+7APefZWj7Qy0S3sx/wxkZkihAjwZ7g4yzkMCV4
	AQAI02hLh5D8o+i+v3PE7QEEwDPBj9N16Q1PQNT3j0NyT/ymZyB5Nwpu
X-Gm-Gg: AZFdTZfDcmR4F5RB4F3dL/2J5OZUC/iXV+9rRTDBNVgkgyTeOOtPLQS/eZqLlyrlECQ
	UKwpRbxY6kz5FLnIsLa+JP5c6qhTwDdSGUa25fUPhNZyBdDRI4wz4z+blNK8CKXcquRE2hSp/WR
	NVpDq1cuUYlfl5cDR9tZs7rdRSCOOeVLwOrtktU/4LuyumTvzsrNXhvmxl2RJdiwlMQ5AIWAMya
	vAFh1/5ev+muiwqgbI2bip0ZyK2um6g7LFHpvl5+nHbk+lWjO7doy4mQRkaEoO0jUUn3NKvqT/A
	P19u7zx74sROXC19MAXFaV3GtMODicqGv2EkMVJ9ILmwRpaME+al66nB9OczkuUEH8J63n++nn1
	Q1pzMnkj9dpwbhriHBHg7lY2Pz6aVI0I832H22K4kL9XL5zSjKfcChLaxf4S+vk5fDdcBH4lnUX
	Xamas/Z/wKjB2IK55F+MZKmff8XxRQcwGK+POCJpXsRNQC27D4SIKCjgHgRlhoeH7rSuI+8cuNY
	kzwa3cp3k1n3QORvLUEx3sepm9v0RjIORbwZEonLmzBvAvD6E0iKTpTPXJphUGe8B3bwv9MBJa0
	Dd8o0XUzFqyQ/x5GGH9oJqn3j0gqkv96fkq7/owE915peTzvcf9v7ih13EEMeRErRlz8fKC2rzN
	BPM77JpeJuMq9FN/VQK/PR8Sc8NsFbBt/Psfs3GtDSHmcjPBRdNyzlyc=
X-Received: by 2002:a05:6a00:1485:b0:887:1bcc:3c25 with SMTP id d2e1a72fcca58-8c87d32ae7cmr43699446b3a.51.1796262298466;
        Wed, 02 Dec 2026 17:44:58 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343fe6csm23127980b3a.37.2026.12.02.17.44.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:44:58 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:44:57 +0000
Message-Id: <DNAPUBI5JFNS.I5B7K2RNSXA7@gmail.com>
Cc: <mikeba@sentinelone.com>, <bpf@vger.kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "John Fastabend" <john.fastabend@gmail.com>, "Emil Tsalapatis"
 <emil@etsalapatis.com>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>,
 "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, "JP Kobryn"
 <jp.kobryn@linux.dev>, <linux-trace-kernel@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3 0/4] bpf: Check recursion per task for
 preemptible programs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrii Nakryiko" <andrii.nakryiko@gmail.com>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261117-bpf-preempt-v2-r2-v3-0-586376ec3672@sentinelone.com>
 <DN38312WXPDJ.2KLUTCWSDFL3P@gmail.com>
 <CAEf4BzavErcSOZhGobqEo68d+2bCnJ8vFxxT_vqb+oQw1j1d7g@mail.gmail.com>
 <DN3X5OIRXSWR.2Y70DWFMPDXQF@gmail.com>
 <CAEf4Bza2on4t-L8KnbK0hr5HjRgTJOZxnBY-roD+DMWJHzxOyw@mail.gmail.com>
In-Reply-To: <CAEf4Bza2on4t-L8KnbK0hr5HjRgTJOZxnBY-roD+DMWJHzxOyw@mail.gmail.com>

On Wed Dec 2, 2026 at 5:29 PM UTC, Andrii Nakryiko wrote:
>
> Took a bit longer with holidays and travel to finalize and polish, but
> I've switched this to the bitset-based approach, see
> https://github.com/anakryiko/wprof/pull/170/ if you are curious.
>
> The was one bit of interesting "regression" in terms of verification
> complexity (from [1]):
>
>   slot =3D (old & 1) ? scratch_slot_get_slow(mask, old, depth) : zero;
>   if (slot < 0)
>     return NULL;
>
>   hdr =3D bpf_map_lookup_elem(map, &slot);
>
> If I change "zero" above to actual "0", it causes 3x more verification
> instructions (which for the task switch handler gets me over 1mln),
> because verifier starts tracking zero const value as special branch
> everywhere, with eliding NULL check after map lookup, etc. zero global
> var mitigates that.
>
> If you get a chance, ask your AI to check if there are still holes in
> that logic, thanks!

Ohh. Interesting. Thanks for headsup. I was sure that all 'zero'
workarounds were addressed.
Will check.

