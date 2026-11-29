Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795926548;
	b=ITY9x4LrqEwH93ZDxGyKhtx6/iYljmB156BuXgGCv1MlLemQu5RAJ7+ST+7gsot5xy7/
	 1CbO7j+5XGZoTfrNkFhnCtZAAFmiD7fyeDHzzipZTt1BCEwPXinenYeySPvGATQuXShIm
	 qWzyVMeDaM3iXkBQfO62E4IQQhw7XqfLOuo+GqwpKkZ3fSd+Ilk+KDJxEzWUpKP8UpBTi
	 YfmVUDLeRRFGIivWsqrKf27kK7jIyTiCKvpFP/E4JrttAiCYbbeB2MUQYQH23mJjvJaRZ
	 BUdnENTvVoq4G6oCxMaxY8lfDOSAmdbF2eBVULlpP6pQqQoElwkf4+pm6k64ti7j+Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795926548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=vwc9ylwkU+jYXo4AIKK4eBXUYl3jI/byQQbzMCUxBwI=;
	b=hjVrRL+8rdFadEvgRmVrXFqkCQItnacD9ftPsItq05yh8li43GZZJRapGfJqHgO3Qst7
	 4YRaktVlWTBRFk1Wwz7ZCKeLFkLF2bMIcgIt1Vu4AyBeQgNmo4laTz0b+SZ4HM8BxrACO
	 IWvaoPLDusl2epKkV68/gzLmB56zQUis41ZwWg+4sfCh4SEyoAMh/2v/EYnZ9hXVWlBQp
	 J52dwTG4OyV3nH7gxNbxjGg7eOO61EwUKU9O538D6OZxRHn8Lz7m0LHzD2pXIeKKorxUc
	 iVVXYcUUbVt9SMYNgcm88wFEwWDIaKocAXxUzLM03k2ghLCV/1IdP1NP1a1mXZsYs+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b="Bp591w/I";
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E90E8606A324
	for <linux-trace-kernel@vger.kernel.org>; Sun, 29 Nov 2026 04:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E90E8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Bp591w/I
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c51d016c75dso343031766b.1
        for <linux-trace-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1795926546; x=1796531346; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vwc9ylwkU+jYXo4AIKK4eBXUYl3jI/byQQbzMCUxBwI=;
        b=Bp591w/Ivqj81DKR4isc1ngY5sy7urDklQLLVT7ICF9hKorP7DKaHVvJlFEgBdqTA+
         Z6wf6VKAaAivigxee4lgA2CuGJgsRTCv/DzjXklW0HunUMTuFOMKQKTSLA90zqFQ2adb
         Q1VqK9TiymPe/yaAK7NzF+8FY6Nd293W5Slg8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795926546; x=1796531346;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vwc9ylwkU+jYXo4AIKK4eBXUYl3jI/byQQbzMCUxBwI=;
        b=pFkhLs8lEFSDZOIb7QthE72TB70R7g54KUU9k3axgP7dCuJhsRgGfkyPGyl3QXJS37
         UR9SjDIlbBz3GNO+YQE75E9JbXpWNJH8yzRQDg9IPsS1hJ2W+gAOCGEGWvosQXqzBgoW
         e5R5f2RRXysdVBLaEFcKS+qlvBWhic0bR6WYow/VhfPyYgIhe+M8S8WWYqlRujJ4BtEs
         sgGIRg1oka6eNzSUzsik+00PgKQoI5phHl3q5+l77RNys5fnwx7Xmn+/CrgNMUUKCGDn
         8qn8shNccFY3ImWYVIDEhqB0NGX6ILSfV1DIlFurHnVKEtg8Mp7GZ07dnCKSco8p3lBC
         r0SQ==
X-Forwarded-Encrypted: i=1; AL+hErF8jF68EjDj7RQrC2loy/VD0kfNfpn/DxheFEgLekQOJB6jtvROLapo98O4abv836t4jpHU0NjrcIO75mFg8AMuF+A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XLN7MatePhLG4r+9CFIGWm7j8V5w+6R2T3uqcAjlUlzDAjqNE
	Fjg04bDf0gyaUcejP4Gg0YFz2r0SctaDSV77lB5yT4DOmSK5S6D6zwvyQckMm00REILZ0+/l0EY
	F87cgFgk=
X-Gm-Gg: AZFdTZeOww6+RJaA+HIgsD2ntgHykeb0MwYohqnOXuxk0Y/UXD+LWL0y/7R/5ylTs9P
	W45r2EsYcyqw5oAn6qPxxT7QxzMbNJF4+Oo5ijzsecIvMBIKlgeACqMQkL0POfotVUOZI5VjhCp
	iZTXaG8mxJesCrb3YEQnJ48m2zuqAUgQH0E7n4nuDD5+cfmE3t2IJA+lSOWZrDLhg4Gwki2fg2b
	3MS//YlyPNG2VOhMjFdxLRIW7ra9p0kVlw9N5rocNvkkgvp4t6kE2G8ay1e9BM/4kGPqPBg1eSW
	tP7wkRsKtcr6og6WE1eojWWGJ9dVlHxgYq0tsCcnk+9zThbWcyX/wGKvSlmBK9F973YRogxd4cY
	yk36iryMRBk9+v6Cu3bJhsMhKZuv0xMWkVwAh+bBWqcw20687IbLtUCFj5v2h1Lzos9cNF3TOPk
	+3xxJESv/07++cUStsovxOHjSXAzB3yRg24d2I/GSYcqH10qsxXTTr5KDHcRLTCm6+p9+Enem8y
	HdG9iwglN1gs1aE9hFzBO108k8c53WNMSJHLwam1U/PmH1n7kTc4yKm6iLB2SEDhaA20z4S7ONH
	vcVdRuLJYuO6iEvhei9OmBNcbfPRJrMf+Ek3cMjAjqDjRu3qdMQC36eA+tfN1q7C066RRSG/6vl
	2sC8=
X-Received: by 2002:a17:906:4750:b0:c3f:dce3:20d5 with SMTP id a640c23a62f3a-c513a88a462mr1882670366b.22.1795926546270;
        Sat, 28 Nov 2026 20:29:06 -0800 (PST)
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com. [209.85.218.43])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae9f705sm1027518566b.42.2026.11.28.20.29.06
        for <linux-trace-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 20:29:06 -0800 (PST)
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c51d016c75dso343031266b.1
        for <linux-trace-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:29:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEZunDlT9R/nVj6plvMzdxUAan65MxiKIxbjLzaBdMsAno5mxrJmi4Qc2chvqv0v6SqoH2kUY4GLPFiXSIDLune/Ao=@vger.kernel.org
X-Received: by 2002:a05:6402:ea9:b0:6bb:57f0:6912 with SMTP id
 4fb4d7f45d1cf-6bb57f06ee9mr7437147a12.41.1795926133205; Sat, 28 Nov 2026
 20:22:13 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127230128.111933-1-ynorov@nvidia.com> <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury> <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
In-Reply-To: <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sat, 28 Nov 2026 20:21:56 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg-yRn_ZYHMnG1FrWKfoD5_W7v52Nz2jdAUUxxPgdvF7Q@mail.gmail.com>
X-Gm-Features: Aa3M54pM1vyMhwS-Ru4hoStPt4tsT8sVqtyni4KzyDf6TMpNajHzoL8nMtDqZ44
Message-ID: <CAHk-=wg-yRn_ZYHMnG1FrWKfoD5_W7v52Nz2jdAUUxxPgdvF7Q@mail.gmail.com>
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Yury Norov <ynorov@nvidia.com>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, David Hildenbrand <david@kernel.org>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Len Brown <lenb@kernel.org>, Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>, 
	Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Yury Norov <yury.norov@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Sat, 28 Nov 2026 at 20:20, Andrew Morton <akpm@linux-foundation.org> wrote:
>
> otoh, I'm sure our downstream have considered all this and have good
> reasons for these configurations

LOL. No, I think you're giving them much too much credit.

Their configurations and complete random noise. Some of them used to
just set CONFIG_MAXSMP or something like that.

             Linus
