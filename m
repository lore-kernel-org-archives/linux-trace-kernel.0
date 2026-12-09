Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796851654;
	b=31aKf6lKM3QLKncFdKx3BHrRmRdJCuKI+1pYODd1EorcH7p5dl6uBeGFX7eTAvpS9BcT
	 0mBHbNY1YJPUaLEXQXO1BvE8fqtkzEXcIYQJEl0gvMtMUWhcOL9gOKmrCzfFmeMwlb50g
	 zv/s2SsT1FT2nvZmGLxMasJNSTr+ocdsOUbINpvTf1a9rp+ucngI1eR0BL0L8CsNlf8yr
	 /I5/qkWf50mx6pYnAKD1JYwhPP0edyB3QRXSHm9vxU/ffbpmvNGUU/2N/ue8KjwN5NRal
	 Gf7vHGZyOVGCfGB4x0efQkux1pOm7MyC9JxvPdHKidMB5T3oijzKzDIQo6lwrkq6s2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
	b=Az86xSB1WpgBMj+WrKxOIAABpGW9XSHzpcxgsUM2lmIF+t3/nZIE9SswQJzlNZH4w8yH
	 8ORDjAGBNvVP6U2gU8mLpVmjTFQYRnTIjwBegZjGuItWV2Sk/4AoCXHOmEFFZ7TJjPGZ5
	 9z+PvCGvUztcjUXz49algn7865+WsLSRRXKBg63tftQVUoq9If6cTXBBsglMpTqryBNal
	 2XtKBgjwgSLDuPvmpxRnkWUiYZuxL2J/fYC9+33I9eGrXZmBnSPPi1SEo56JHhnzpqzKm
	 gX0ASsKS1RknNkQGkeR+cTD/JmuCCUXJoVLBgHAvpXwMQwk01EgSj+58++WidMVyC9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=awo68d23;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 955CB606A323
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 955CB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=awo68d23
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c553eed3da8so171749666b.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:27:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796851652; cv=none;
        d=google.com; s=arc-20260327;
        b=bVBSdbgSVc3j+w9R7/dTa0MCqOTeHrc+85iVUE4hUEnwGz8iNpYXcdl+alKd4u7W3x
         Ue6WJDDLcRcxFLARgvHfkeKKzXmgeqUbtZnflRju3SQEWAW9qOMNcaN7ZrixZe8UYyw8
         Se3FbVpZAZ944glK8Xc5wlLUaKqx+8gXuMH9JylSw+DrKttigOA1vokKm0ZGD0P5pMwx
         8idN9yhaICIskxaoZoR959rr2XamFFt+v06+x/iDx3Y71RvMz4MKOb3XhumnKgqAwd9n
         A4mD4l5ViuijgBxgeM0JXGIQnK9QPbeMIgFDfaO1Zu9M58qtY5Kl9XZyUgTITN6l/2jr
         ViLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        fh=c/5hhImd2wg8o6wgce6yvuLm4eCo4NEd8zyi7DTShI4=;
        b=WG20+Cpg7ugp8WOqdBCKvaD8IFZiE/pyliWr/kWuVu6j/RT9ILc56SnOTyHTrGMmws
         RZik4T9pYrS2QBHuM2Zy6j2DrEc9pghUHYroM+owUMP6eSMRiEwqe5a/zJXm6HnaSNKI
         Da3V8kNsJ2iqQPq8aU96JMDOUzrx73xbsTWWVkUktmrd1+k0yjqknensSiRwPqOCLDm4
         ja6jvxBCtIb0+2EQ7Czqdqgn73fgSH2hTSo2cAIYr5KL+hbkEfBkq5VYeX7OEDXpdEIp
         iTQBrQPTZ7e5I1e3XJpn0zHc+6jlxERoH5AsVs5PKdAKT/WREpvUa4ImgZmdrjsoo+Bl
         IdNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796851652; x=1797456452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        b=awo68d23DioApyIzeQQKANPAroLQbXfinc0z9Ws5mpQw6aZCYHcaurRu/x37LNRdIz
         0/+ydaRR0amLzgs3c0fe8AT3sp10+1nXTqotbh3Z1GBmVJpcqHCnQkkRHN1uxNflbkUy
         HJGejxYH6C5PB/KuNcRygFXLGCxWF7U2LopQM8VirGOua4yW3H0YPdRsDc9kX920pe7T
         +/VyjCT0JBFJlc0Lh26MS89kYaeljlCJZP0nRERtfb3ddd/gdgETrDRfVLFPyyYOpxdv
         lmaYWYyhLN7Lsr6pEQyKWG8zhvQxY7qFw40hdZJItXYZ+YEX3rtNjo1cqHjjkbUJW85t
         VD2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851652; x=1797456452;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        b=zU2nAjiZNLTY1tnX1MAtz/ltpyU3fbRdFbcM7uZUXQ4x2waVzl8EhXQMzEDEWtvrFh
         IqmLWldr7mjYjmE60lu/aSaffEJ7jEg8G4Lpq8ME76pbL+CrMMEHw8/qutPOyI4UsoQD
         1Lj1FnFmbvWEZWYjS+GloCpBqELa7Jz5ifN7kAooX7ifPIEpPk08pnADfNUchyz83K8t
         5znv4ESmA1FMs1gH5TQNye6WIKoS6UvVw/DWXDxiLwi9IObO79XnoyZ8xznyRyIWHe3I
         Xz+axKVD7oymfGu4hpZrZkZOHKI6qUYEQupDrfpaK5vJgb3uPaY/bXIb2t5yKjVUYX77
         YbwQ==
X-Forwarded-Encrypted: i=1; AL+hErEDN10xM7CThqUEbgBhxlmAW6BDEkzD0+3dLhsepjQ+V9Fr/PZvGkfzathro/9IVo+aL9EUVWuihMaBvX7GbhQMFxA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fEvoNAFi0fYkaaIUoI+0XMaZm9G0YIcwxjmtaktjRYyYVxs+i
	CMrmILz/ERGQF3q0XS3zGiP6S7CnKOui5yMcWa2ZR7stTGvHb7uN5qTfTs9sLcEBnjEoCpxN2ug
	U0CFPiwnAdcoCXPxJWF4lAmArFqloYekPMOOQPqnZ
X-Gm-Gg: AZFdTZf4lik6o6VqthXbwedl39w6RdWDtEFqqFqh0B9Gqsucb+E/JAd2o4FJGbPWt6a
	HIBkOARo88m1yu4vuRo/4nu6E7qLWe4j077M97KdHPkunabDYqVxkTQlW91sFrTwmPJhtxlzuuE
	jc6DTc4vn11YXYyyHEh4qIP6FlhGZZo6d3plU4v2rbxje/Vj3h1US/QXf/+ZEbkUgosW7/mKMNK
	FbpnnLZMoEcTVPRxdtB23dJLjORO9h6HznYKnVmkZFChTHfrLjity6p5FEULjWYFi/zqomnsW9c
	M5nPIzXQecdfXaCruJ4BbauOKSY49aEd4P5PckZ+XnAN52lQJ4cEnuOJBkQyORYN5iWjjFweX83
	v03IDuBggChFW2nffadROCoofPmep61fMo9ykGIizPdR36nwdXjpomiopFPuF0nXgscihod8z06
	XOTlFqCeTYOvm5+ULAtBmbNwVDmWA9/pqZ+G3x3q6Zvo8YKlJWOJB8C4Bf6NOxF/Dz88/GFmJnU
	s0Rh2Vx49k9Jr4eRTIO20YPJsuJpKTJVldq6s9Cdw06vkW0c6bt
X-Received: by 2002:a17:906:ee8a:b0:c50:95a4:d2d9 with SMTP id
 a640c23a62f3a-c5596706b9bmr321341666b.49.1796851651546; Wed, 09 Dec 2026
 13:27:31 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-4-jthoughton@google.com>
 <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
 <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com> <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
In-Reply-To: <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 16:26:54 -0500
X-Gm-Features: Aa3M54qiLkTTC_9kb1WwB_oOUDxHOLXcV6ADhg42TOZY_4Qzc67bGggvyeKPowo
Message-ID: <CADrL8HXs11TPmjPMoACAgwJ4x=3fFQF6fxJ7ZZJH5+Hke2jLXg@mail.gmail.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bot+bpf-ci@kernel.org, akpm@linux-foundation.org, viro@zeniv.linux.org.uk, 
	arnd@arndb.de, seanjc@google.com, pbonzini@redhat.com, jmattson@google.com, 
	axboe@kernel.dk, chleroy@kernel.org, david.laight.linux@gmail.com, 
	david@kernel.org, chris@zankel.net, jcmvbkbc@gmail.com, dinguyen@kernel.org, 
	schuster.simon@siemens-energy.com, dsterba@suse.com, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, kpsingh@kernel.org, 
	matt@bobrowski.net, peterz@infradead.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	stable@vger.kernel.org, martin.lau@kernel.org, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:52=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 11:02 AM James Houghton <jthoughton@google.com> w=
rote:
> > Thanks, yeah this is a good catch. I'm not sure if changing the return
> > value in this edge case is a genuine problem, but I'll add `size =3D=3D=
 0`
> > checks (two of them) in v4 anyway, unless someone tells me not to.
>
> Pls stop acting over every bot comment :(
> -EFAULT is fine.

Okay, I'll keep it as it was, thanks Alexei. I figured this Sashiko
feedback was pretty unimportant, heh... I'll try not to be overly
accepting of its suggestions.
