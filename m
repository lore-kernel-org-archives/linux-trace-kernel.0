Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049006;
	b=v/WGaRPBjA09ugw/+8JeqR223DbgRE5k7Ujbnf+SJlZ24Up7QoN+hk7WRsBu9zmfA+In
	 HTMCw3MVFB08PPEmRAre4/CvSSGmfe52sdTFbnuV8e0r1kepL9i0YUOFFNBDU0ZTHKDhg
	 i/79ICi3gZSVIcYqHPI0d/do/pw3x3Pa2vd4mAAA0bKe2K/D+2JjYgEXEvnnISMpcSIKf
	 FYx3wB/IyzkfDm71wGP5iisWsUlqUP5+xm44CyocqSI9n8Hc8/yVzfBHOwmqhWgGEJscd
	 TcLh/ahEnKBMyWEB/lt9xU6on2hKyNBk6C48rZ4hN6/sibptq09a4uBh47iIa8QhyfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049006;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=nfukAfd2TyapQHlS93oQ6FdJHvYmJBVEG++i/BLqMzs=;
	b=Kw40ZRW3It4XawNm3FgITuTvTpl9/kxbW9T3FFDYu56FlN3KnoKUBfwJKSizxeIaifPV
	 1WqcvVOCMs2HPcoSZaufawPvcn9psDo3cc7gj7oAXYeCZUNjF3gnrHzY5UBEiLt3NnrVv
	 BRejbITJRLOpduWB31cxQeEIuCKiRb58PeN4Wld7Ph2wK6oVAAy7PrhJN6ec7YLj+Vw6K
	 v+mnRLNHOw/689LDIkAndMrsvMlB70CVxoveYGxj+s1FJI/Rvs6wzOK3PHlS+jRTLxzCE
	 eHEHYQRJuw/DD+GLi34UOxRZo1UnOTykxvxscsIdM2ZPDbVw7E0QAaaNz9Wj4d1PSqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V0GQss4l;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC5C606A68A
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEC5C606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V0GQss4l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796049004;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nfukAfd2TyapQHlS93oQ6FdJHvYmJBVEG++i/BLqMzs=;
	b=V0GQss4l6yltCa10ByaVxNX+g6ODzFrk3V8wNRwH3r8f6tLKmJV+psPvGKaXuUzfROMDtB
	NB4Ht7N6+QJI4+b3PD3iYC45WjI8mmYNyGoQHx6FY/43nUqGtIxeoML8ui0MSSg12skNe/
	elufF35YpfFRdFvUFQ2yc+QUs0Z4N3E=
X-MC-Rep: binary re single
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-29-uP1NoWeuMqGj0TCXelGGSg-1; Mon, 30 Nov 2026 14:30:03 +0000
X-MC-Unique: uP1NoWeuMqGj0TCXelGGSg-1
X-Mimecast-MFC-AGG-ID: uP1NoWeuMqGj0TCXelGGSg_1796049002
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so6759714b3a.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:30:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049002; x=1796653802;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nfukAfd2TyapQHlS93oQ6FdJHvYmJBVEG++i/BLqMzs=;
        b=s3cVAfntzXG6JS+d3980pHuxns0m1LolnkJvM7I/d5dj/wIiXM8FqLnPCVyS5e/jJv
         nySfE78Q+R1Ha9EX3j93MzhZ6Gg99NQw0SD7MSsyy+MGYrO6BfLZ4XqlP4iHxq1WqQN7
         mdLG8P5vSZ22bxzyXabF3LuimO8S3ofSgh4oTlqFb9Qt/LAgPPHeIT63zLuQtKGAc2/D
         osWh3Zee0avJJGPfAuI66qBPSJ3Pr53hhge4KLmN5PUdjxYjkqJo6nuM6z7SS6x+N97h
         NOtyIqcAvqu8Uf6+tPjxz+snVJarAR6he7Ma/WjNkUxE+PgP2JcRd431H3ry6tzfotcN
         rp3A==
X-Forwarded-Encrypted: i=1; AL+hErHMS05x2LR9n27mW/JtNiwN7n/juRiUaRZtIqYsZrpU1cy8WsRBK9f8Ai+2cOHaGQR6SMT/DYT6WtNjZy/mEwnGVAY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+g2QeiZEaodEle7LXKrlPCFxKgLxA+jczrhycerIoLvQXaaUP6
	HGwhN2ZEuI7kq8P+lO677kFroCw/yoqJyNWETE40LVHWbWN2yiDIhCdv3o/9ttMB2QSxdvYEOet
	MYLNo6j37nhHToMLNF5ZNsmTvUob1J6SwPQQXZDoV1Yu2C8oR5lkOyTwNkA60pzI2CUiQwmqF/Q
	IIeMRh/m7N+6+TD0KHUZt7dBlcx3/tBHlfrHClGs+D1X2zOLx+JyH09hqjfU4=
X-Gm-Gg: AZFdTZea4/kZLOKyeB7DruZrWggGVyGTw06qtybhCOgKe5h7hRT0EDh2hVH2ozjPXum
	ipQGY54sex7V9x3wWEtBYJLAhoL7JgUWmUOb8sm/8vS70iLJqrsHvB1/1/iJ7bvDfFlCtZSrDj2
	aKpVpZmt9jEfNgQbMWssMGGy8zG59CBkboxjiYK3EekUpdx8fBblwLXWL2
X-Received: by 2002:a05:6a20:6a06:b0:3f8:443c:4ce1 with SMTP id adf61e73a8af0-4014db57950mr39594541637.29.1796049001750;
        Mon, 30 Nov 2026 06:30:01 -0800 (PST)
X-Received: by 2002:a05:6a20:6a06:b0:3f8:443c:4ce1 with SMTP id
 adf61e73a8af0-4014db57950mr39594492637.29.1796049001255; Mon, 30 Nov 2026
 06:30:01 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795262546.git.chaosheng.qu.linux@gmail.com>
 <328ecfadb98649f317985124b6b49bae2d356bcf.1795262546.git.chaosheng.qu.linux@gmail.com>
 <CAP4=nvSFE95SAvysnn2ay880DgFUrqQgUY1A3pTcSTXagdiDNg@mail.gmail.com> <1795844918.22303.278378463762271@163.com>
In-Reply-To: <1795844918.22303.278378463762271@163.com>
From: Tomas Glozar <tglozar@redhat.com>
Date: Mon, 30 Nov 2026 15:29:41 +0100
X-Gm-Features: Aa3M54rNnDLEDkPC4Qhe2Wi0Uy0g-cPphWi9u7H6eenxGJDZHAVxEzQ0C7Y7tMk
Message-ID: <CAP4=nvRGiK1Riz3uhcROOrnnkfqqdqzsTsVBbi_2gQ5oPicmRw@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] rtla: handle SIGTERM during a run
To: Chaosheng Qu <quchaosheng000406@163.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: cqUxKQ4Ihw7JriMCNJpWR2aU0LXoL9-eWcT4VvkJs3M_1796049002
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 6:49=E2=80=AFAM Chaosheng Qu <quchaosheng000406@163=
.com> wrote:
>
> That matches what the tree does now.  osnoise_enable() starts the trace
> instances first and calls osn_set_stop() afterwards (osnoise.c; timerlat.=
c
> does the same before its own osn_set_stop()), so a stop_tracing_us left
> behind by an earlier run is already in effect when tracing starts.  The n=
ew
> value is written too late to protect the run, which is the reset-on-start
> regression you described.
>
> So I agree on both counts: the SIGTERM part is not the fix for that, and =
the
> Fixes: tag goes.  I would rather not send a v5 for a tag alone -- drop it
> when you apply the patch, or say the word and I will send v5 with the tag
> removed and the changelog pointing at c219d4ee1d6.
>

No problem, I will pick your patch just with the tag dropped :)

Note: for future patches, rtla should also use the tracing subsystem
convention of starting with an uppercase letter in the commit ("rtla:
Handle SIGTERM during a run"). I'll correct that for the current
patches as well.

> 2/2 is independent of that and can land on its own.  If you want, I can a=
dd
> a case to it later that presets stop_tracing_us before the run and checks
> that rtla overrides it -- but that test only makes sense once your reset =
fix
> is in, so it would come after it.
>

I think it makes sense for me to include testing the stop_tracing_us
reset in the same patchset as the fix.

Regarding 2/2, I still need to review that properly. I'm thinking
about how to simplify the patch. I have in mind two things: for the
option cleanup, the existing helper reset_osnoise() might be reusable.
For the SIGTERM sending, the existing check() function might be
usable, with no duration and a timeout of e.g. 5 seconds, then
re-check (for dangling instances and restored options) afterward.

> Thanks,
> Chaosheng
>

Tomas
