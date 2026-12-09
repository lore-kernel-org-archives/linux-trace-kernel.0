Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849577;
	b=Ys96IBbjUkQdtNSqc9yFAyypjT9iyRSDLPoKnQ1OVXAz8Unj4K19JhJj5PlP8jmdFefB
	 kMznTs3+BBYUZ30yu6bM1ix1ohI0ZI6Yrs4pCKkeXR73qhfw1kkbJgAduMCgEIT4AtemV
	 NzKufKTLetqmGu1buUvgg6LlFHsrCZfMksvpY3bzeCA2DbutDjocddXGTQ+Xz2knzwzf5
	 ZyeWQBvsiPxP3/aiMOYoOavmrwk028G/Nu4UKLiwomz12S/OIKTPubwD8JCYwDViBj/7W
	 kfCy/HyvIpsGBUopU+hmuMAU5qlYZ8LOplBMv79a3ww2J5u3QE2qskBPRRWTmtU3TPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
	b=AdRaR/bOU9nGSw5s88tWe3UAaUm4E7157NnY/vdX1+7hLj8559RUoGam+oCuf7QHwwbl
	 4Tb9+WztTnSAnEg+4UjLhmevvoL7boQVefif6GsRhm8ewu04tLvIdehaV42+z+5QJ7zsS
	 qYMSvFdW59FaKdIRmBJBnz90aNYH2ouKxn6OhtnT77pIxtby0bH2jtbUA8NiIBdH0SEy2
	 /wK2UBtS+Xqh6MIeto+pn1HxNAlHkNZvdng4UJWg99o2WeXbJKJtJGy/f/cjHganFTeoy
	 /+ecoxWtCNDRq5le8rwKAXEi2tXAsTCC2pYPvF1tu2DUGKLgQIug9wyvG2I1bLOKzPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ei6VN6te;
	arc=none smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6424606A33A
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6424606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ei6VN6te
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-99e0b348a05so405546241.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849576; x=1797454376; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
        b=ei6VN6teZqQzEGmRL21VlQjZT6EM8MswN1/YwmurYP2U8+xR8qDFKzftrZngAcVvmI
         3tnvLkCKKdY+aAI0vUg6+ojzdvGpjwROzQDQ4vtPhP2n+Qv5+5a8q+ek/jKragwDvgSj
         8nOrPVe00+7p9cC9wCI4mRhd1LNrKo377ncVOmEK5i3XoNb59j1svtqzFyAYlydDMoj3
         smek+KCDGqrUYvPFhrUeqR5BwY6bAqMCMLEB/Xxhskha0OKbVjcUs5biZ6RDUko4PpUR
         apNnWpRPsubXzXiuZbW1QpN0OgphzevUB3fVLjuvC5bI77qlyB7qoJvlhhHoaYViUPYO
         Aovw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849576; x=1797454376;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
        b=pw+qM2nQh6XUTsOzB9UVGMy3QTM8TbEASDCgfNl86HaTDOHSTAfflDbuIqPf7NKZ+C
         t/tNwSdZhmDZ2X3rlOD4fpoONEZKjp9KwSZ3yy4uRVsDE2oIF5o9BdqTTPlxgITNGt/X
         GMeuoZOgT1BwF/UM9cO/NuFmjW7s5ju1HMzS8y6U0+I2PBBSffkMkvZpzfhuwpPp7asm
         nom7KlG+1gpsQIPRmg3D+Nrmp5vlyKy1lEw73UJQfc9CUD/VHePwlJ3/+a9uxcsImF10
         idC7K01+/+LXpfJMw/GL0JXxOja8gdK4pzhbJny2RUkPVBGGvlOJitBaYHRzdpZFXcDU
         evcQ==
X-Forwarded-Encrypted: i=1; AL+hErGDb0v9MYpq6zfwQniEHijVkVL3ekXVJzLSwkEGPAXsiooFMjFFHpLbUVXrgALvjKpT24YkP2mmvsB+P/hhH+PnC4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHch4KISSKtIrXmRUs6X7R/4hfKyzauoFkIgfhNC00ARMfYm2Jd
	F1y0ahJ7JCjczCWKZ0lxP5h17vm1zlktEO+UpOikwo5IO6fWByQNweph
X-Gm-Gg: AZFdTZellU/H7jacH5PnxeqY9TN1yBoF6TIEcjyhE385/VZ1qy1hW8tWpdiqBfDnZ/z
	g5QC5WSw3MAhsgcKMGQlI2TP0HL3LgoiAAfjtgsStjDmAKeSwRlpb5V3kZfoJiEJ+mSp55V437d
	VNPsP7x00nRSPjF3MUfkK0ReSP6IZQHPWd3VH8eDHVFpQB6BiiUqCjI2cH4aG6B3K9NsL718IV+
	n3yXYjI+jtGSv8XL2BcbmSqmAKABJppxvOTr5zqJmZY6EhdwOIDlU9+WuMD/aaSeuB+nzOMKS6Y
	lFD2DOL2esT7bi74ZgcssGBMwY7dIMTOeNV3Uxm1JamU6sGqCNx1rAVlzY8mWvmZ4eeZJmKBhr/
	0qLuIHBdkeN0bHZ5AzSfrx/WTdZku/yYmBCBnB05GZbMAgsLzr/VMMvVY8z9oedP+Fz2LA15X1V
	EH07TttrohnTtFgcLBZlLhwNZXR8NMLcOkHKjLdx0T1TN2IuXyRpg/LpFZxnpBxskCI+AhuU/Ok
	QorLtq+yA4sDj1YK2fq5w7UwoQ+io0dDbh1FW3IX/o7+v9HgKZQu2SrMCLoi8r5YCzkLj6AgukY
	9JM+T40MM05imYjERYz+jyDVT6llbhGqKezXuUk9d70mUOPNF7JU8VYOPRUYIMWF8JotLOXQqVk
	LBsbchKzH9u6H+Z+ru5/YRKHJOxORXcaw5w==
X-Received: by 2002:a05:6102:390a:b0:7cc:b162:ea33 with SMTP id ada2fe7eead31-7db48f7e0e3mr1788188137.27.1796849575691;
        Wed, 09 Dec 2026 12:52:55 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db4851d5f6sm1290768137.7.2026.12.09.12.52.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:52:55 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 12:52:52 -0800
Message-Id: <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
Cc: <akpm@linux-foundation.org>, <viro@zeniv.linux.org.uk>, <arnd@arndb.de>,
 <seanjc@google.com>, <pbonzini@redhat.com>, <jmattson@google.com>,
 <axboe@kernel.dk>, <chleroy@kernel.org>, <david.laight.linux@gmail.com>,
 <david@kernel.org>, <chris@zankel.net>, <jcmvbkbc@gmail.com>,
 <dinguyen@kernel.org>, <schuster.simon@siemens-energy.com>,
 <dsterba@suse.com>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <kpsingh@kernel.org>,
 <matt@bobrowski.net>, <peterz@infradead.org>, <mingo@redhat.com>,
 <acme@kernel.org>, <namhyung@kernel.org>, <rostedt@goodmis.org>,
 <mhiramat@kernel.org>, <linux-mm@kvack.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-block@vger.kernel.org>,
 <linux-btrfs@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <kvm@vger.kernel.org>,
 <io-uring@vger.kernel.org>, <stable@vger.kernel.org>,
 <martin.lau@kernel.org>, <yonghong.song@linux.dev>, <mason@kernel.org>,
 <ihor.solodrai@linux.dev>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, <bot+bpf-ci@kernel.org>
In-Reply-To: <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
References: <20261209163830.476066-4-jthoughton@google.com> <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org> <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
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

On Wed, Dec 09, 2026 at 11:02 AM James Houghton <jthoughton@google.com> wrote:
> Thanks, yeah this is a good catch. I'm not sure if changing the return
> value in this edge case is a genuine problem, but I'll add `size == 0`
> checks (two of them) in v4 anyway, unless someone tells me not to.

Pls stop acting over every bot comment :(
-EFAULT is fine.
