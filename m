Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458898;
	b=3575iB/3tabkMxo0TzeeN/nJX1RM3nI/3W8cb+/JLwHqmkshKanJUMrPKRkTJP4xaurF
	 lg3DjgfOP/VPnWapyR1Q1mQJpWgarzuej2F1gD0Mjkdr2tfE2AYsw+xhfa4CepdWWZw7t
	 8ohfnoXdeZ60UCXZIwD9OVNkWtZFpXuctBz+vOBk9fozlH3UFg0O+uoGC5US/3/JnU6gV
	 Jbm3zZgrHsy/mzKRaF3vIPOor4SwU0m1X1OVTNTx64Pt8HeR3C8LYS4khmTzwey0VoC0/
	 9kudeJKfQ9sUvquxFoszxMr/wilTWQs4yTPOPNecG+W7kkrexE+Acf3lOtjfCwEjPLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=WsFdoj955IZxsDsV/aAG/wwCkg50KqFq3lXFdkk4lps=;
	b=RBqmf6KRXMNVbepb529ntdNhfaf4jF7aDLbO80PEekNG7UXw0f45w/TzKufGOGa412Qg
	 T5FKf9ikbNq+ma3262ARKvyJ+F7nlv0+9USR7ESMKfJb8h6lOLFcSL3PMWCWwB8LwYHM1
	 ghCvSEHCS9FpStNA1kkNb5hOQz7ibTXoQrzwKGPv4Im9smWWtZGAUu5wvEgj0WgUxBbNR
	 O8DohMrJI3i/Tot+GFeyS1nl40dJOwk+k8R/EFlGgy/FYgiIqQ0qFt8wzu3ub2Ga3RqiX
	 QrCOErzaBHvLoOnbfhvNlX4ZvoN3UcAEDNYIHwrN351sY2Hd6O3abjQVEly4MdFzYpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rCNKsD7K;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E44606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36E44606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rCNKsD7K
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f01145a64bso10731e0c.2
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797458897; x=1798063697; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WsFdoj955IZxsDsV/aAG/wwCkg50KqFq3lXFdkk4lps=;
        b=rCNKsD7KkOPdNGHeoFoNF7Ruv+KkcfiJoVDINGw2odplNW6wwsFCd+eb253rsxS+Bk
         XyzQ5dY+AhpAS+NKrgC2VlJ2phveTDiO4L7R4/JZj8YOEN8KGumTg7yLSEW1FCsvuxOG
         kb8a1petCytJR21AzALMQ5eh21gSeJt053NKyyBKequIioc+vzLJRAM0AbH5WRvyKdpw
         XEXIxFqxNVLNi+FTQ4oeEY9V4h9Ju1BD+nDhFYStHhRmUy06sN3ZglUGA7BPp+COXhdV
         sg8v2aMKbjCcgW7odQxqaUCItqaMsJxzLxrsAw9h0/dQyPMvZHa9qGO2gz5GNsMcFJ2Y
         4t4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458897; x=1798063697;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WsFdoj955IZxsDsV/aAG/wwCkg50KqFq3lXFdkk4lps=;
        b=gNW10KCn82fOLaJwtONekEDiO7CGsrn4AxXyic01AwCHoxSZAXStlnygutTkGUbHwn
         J8f2ssPt4gdndZWBP5pQM4TF+AeTW87gCxRlg+5avyN4pLkuLdnXw3LENdddRG3Y8/9J
         ZlydjJ05yyUZQ/eNBo1MxvSQ/c2jvWkV1A1xSrUdOJ9Q7Z0OUBPPKqygwWbvhHyZ6HYt
         G/QGRpx96u8flZ6E2IHNU7uBj6BNWgjxLTHPDTnQDdihf5zRvRpkPMLlSv3y1YmmthLU
         4nusEsCSjNTSGFalzA0CL1N6CND67DfMsowLNBX4W6tPwBZVcspdjWmFTxLv1tPRrQd9
         zMnA==
X-Forwarded-Encrypted: i=1; AL+hErFuhZCniIFNN4OYTyzrbU4PvH+40O9igJ7mq2MbTXCa1TTqf8eApMVXzIahO1fSMzAkj7xN1XhfR1u0LYASmqtiSSg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEm/c42hgF4WL8bW/zTTyQ9OLNUAX+qfLTxepexegJHRn+Yj6Ca
	u6YoRBTYsIiXRzBuYmvw6vjC1NUcJHe8ayT033S58A9kS6sRmCA7lOI5
X-Gm-Gg: AZFdTZcn8VbB3qD7Wi1zqS9MzttwBIfq9BB3BnAlBmzQ2VjukR1A8f70v2Wipb5kkXu
	LDHMm204eJnLdlOOWIcdbrhNSIZxyL7hpcZU79fef69ACd2vKai84zfYa18No+TEawWBmRH3ErZ
	hxT/e5/9snd45xBIYz9INNG+AdJtks36JkZbGzHSLNAoASKVQduP2zhcoU5Yswq+7SYdxWgoSRh
	jXd2b0Oj0bVynNxJg4jF2cH1On2/wKuBSh6hOv0N47DLLeoHil+ftfC0pYUQGAcLrsdLUI7cDkV
	jyx+ql3YmKILwwrW7sNefcQXyj5a+T1turgXbvntEuL2AUFnwOyQiTK9HKuCjChyOKWkeXHbs3h
	qTns5uy3Wp47g4AO3CgNUaMXmNIpevfHOegFTcaFNVUHhh4fzULK3EdmVrDG7u0CxcTorxQf4XD
	gR9MBMOR6puShUz7ALVI2r3Tmj+pZGT3oPnBQNbvsZaCgM4Bysy5J83/AM6+lD7t3qiy6a5lxni
	nJgyD5lU2KDjzFxS848zgR/w7W/1TglvBqE6fg9gjOreORuJ0sa0U2Xp+bQatvhymaXRPsgi5qI
	PNdDE0cphEvhddHUdBaDgeIWdDOg2NnwxmGAv48L1MS7X2TMjPLM2OcQsY2kp+h5Z2KbyK0BoF0
	AXk1HXqXtJ68jSwbxoRnVzlY6bnthT4BG1K8cT3YWdCR114KChyGmH5e9SL237MdBZJVhVac3Na
	ay
X-Received: by 2002:a05:6122:1c84:b0:5f0:4b92:93ff with SMTP id 71dfb90a1353d-5f1ab6d506bmr2248340e0c.20.1797458896949;
        Wed, 16 Dec 2026 14:08:16 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b013fbsm1766006e0c.8.2026.12.16.14.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:08:16 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 14:08:13 -0800
Message-Id: <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
To: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>, <bpf@vger.kernel.org>,
 <daniel@iogearbox.net>, <andrii@kernel.org>, <oleg@redhat.com>,
 <peterz@infradead.org>, <ljs@kernel.org>, <jannh@google.com>
Cc: <eddyz87@gmail.com>, <memxor@gmail.com>, <mhiramat@kernel.org>,
 <jolsa@kernel.org>, <akpm@linux-foundation.org>, <liam@infradead.org>,
 <surenb@google.com>, <david@kernel.org>, <vbabka@kernel.org>,
 <hughd@google.com>, <kees@kernel.org>, <mingo@redhat.com>,
 <tglx@kernel.org>, <x86@kernel.org>, <gourry@gourry.net>,
 <martin.kelly@crowdstrike.com>, <andrey.grodzovsky@crowdstrike.com>,
 <linux-open-source@crowdstrike.com>, <linux-trace-kernel@vger.kernel.org>,
 <linux-mm@kvack.org>, <linux-perf-users@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v2 0/4] uprobes: Don't stall fork() when
 mmap_lock is busy
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261216034126.786115-1-jp.kobryn@linux.dev>
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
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

On Tue, Dec 15, 2026 at 07:41 PM JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev> wrote:
> Just as v1, this series targets bpf-next so that BPF CI runs the selftest.
> I can rebase onto another tree if preferred.

Once you respin the patches 1-3 should probably go via tip tree.
Later selftest/bpf can be applied via bpf-next.
