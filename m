Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955539;
	b=0ucJbF8uxi4DcsQUnE3mONYptYzK5MxwG93zfgfBbC7s8sjng+NgTv/wO1GQNKRWpNgw
	 4AAFElZOoUg3sG+X5IGEoSWYpXqJ2kBlqgjPdCG1EnrW06KiOpmyYJi1rjkuUttwKfICw
	 AIJ1DUPLCcY1jGuo1b51Cs5UZJPvF9xoqGIoBglB/RGC1kM7ja03JMgzcysXVsX+ldBgB
	 ozzCN9ulG+LnqcvFeVAscOJuEzHKG0o5cqkbKC8v6wlNA8Bqiaj42QhDaZke4cZlt8JBX
	 7m9aLiSyerkSZ0b5VPHEAt47VB8sbMsbxW5RMFlAAf/6CBoTwfFRB6aeR8Q1Te43B+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955539;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:MIME-Version:Date:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=F1g7qWc9n0HipeyyTMZRF0rStKIqGGTiBpS1+DbgQTU=;
	b=RJufPFdlPmyK8IDflP8PBpr34jgnLutrrSM0vfWcgRLIivwIrvBanTGdBuIwL8vpEdd5
	 h3IH1WKT8fWYc/nlJ8Y73XEB5+dr3DWJoqxq5NGztYf5YLViXjFBmRO1Hd8JAcxgd5VfX
	 kroTQ2TPp4/bkEPjuTJjND52Den/zgWJOZRAxaq8mfi1aSjxAmKNi4hU4XWJ5J/tvFf6W
	 ThDLDQXE8gE1RhwA16vqD9iP9vAAgn+RYNocCYaHAAJLkrfVAIDgIGlF6TcNFJOzmhG8M
	 WWJZ3n0MTjFDUtbri8XQ/6uftDC+jKhHwtpRPjKrgpRCnie3S4clJiO+6KlWXzRZjrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="OHEVasu/";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC10606A31A
	for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:05:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC10606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OHEVasu/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797955537;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F1g7qWc9n0HipeyyTMZRF0rStKIqGGTiBpS1+DbgQTU=;
	b=OHEVasu//vc835OrE7J61t3sZJ/+WNLdWlGTbA/HyHuRQodcPeDnIVl2U6G/0W7Kb2dszR
	pmIOE8gPKCrw5plEoc4fDME57r055X535VJ6fkbwrSx6rOpArqr7gQYE2hUls5tXbSVJHd
	3PnTEIv0DHQ7dbSY2+rxWeGWBq2/DEQ=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-96-ub8UemgEPnm03i3S2jU20A-1; Tue, 22 Dec 2026 16:05:35 +0000
X-MC-Unique: ub8UemgEPnm03i3S2jU20A-1
X-Mimecast-MFC-AGG-ID: ub8UemgEPnm03i3S2jU20A_1797955534
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a0284121c6so13862595e9.3
        for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:05:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955534; x=1798560334;
        h=content-transfer-encoding:content-type:date:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F1g7qWc9n0HipeyyTMZRF0rStKIqGGTiBpS1+DbgQTU=;
        b=nHNm7riAz5c997HVkDhAxX2qpebQh0QXjUR8YPl6iHNFvKbNUtScD9bNKSTcUqzyTa
         7hmFuc56ee9NUTIjatlZAgOO61+5Sz0es+ng+cxz8G9a2dowkr3qG2hqypr3UlHS2pax
         QsVfX5Y2+lUsdxvyyFUu/YDJqW2eF5WUGyQRA+cm+ZW1oKb2RdBYnAhtzUd10R1i0Klu
         AKDH/6M8ySx4bT+k1GTUBG/oF8S9JYC1G31kB4CeXaXVel6MBcFuvM4H6IgofqCd/I31
         IIIhvS41UjdI/VUTZodtw3rLc7ZQXkuIy78jduQ+HgpIiTM6OhLyxe0/UCxFkdpvbXid
         bTZg==
X-Forwarded-Encrypted: i=1; AL+hErGtJAaqFjPNKluCnDeMRHiQKCqy9/2Y7yHbUedKE2LPLapIUqZPLyg4X0ps+ClMd+lh6vaZRghr3T1A3Od8iZxepUY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHp6//MwKbzZgJ7HCmTNUOW1F5hSfeD802FvyQvp8i8Z+BEXdPD
	jSR26ynDfQe+Og0tV1dbV8ESmbWxFQFujqAc1+rpa2zgVc/CobCevkwKG49sEfsxJijDJxTdtRe
	kpjwO7jwgx1JXHmRspT6YOscDl3nyqfYFNAYz6fYLQtZMUHxQNgG0WJXd30r0A6lTSdBwl/h4Jg
	==
X-Gm-Gg: AZFdTZeorj4OMjpK8q5WAmMf9wLiwqQWPD4wRmm3UjFr76/7VGr8FbFt7CBOLrRiqQf
	tRXsFLWsFQTTMgpVgnipAqshiNIpeaYNY3IOkvekpupnr5c3P0kcEEr3T3bG37KyTT2jkbmb3i8
	CTVc9r7aMyclBCtOJovZcp6k1N0lLxuKn3geMJni/K6YSn1v/DELW1b3s3sfnMjh4PIL9F4IiTU
	F9HwjJ5wLJBkJuX+2Osy+lwL8xSYDeOExN+wDuwGeZD3slZ1zCNZR9m7NjAaykv38tbR19xYPoO
	9JfQOHaTHO3zHa4Wya/thcdY2DYe4vgcaR+lQ8GXA5HQjQvbHzsT88zU8e0nqTUv0Yf8YNw/azp
	+pBh219fBUaEC1TL76q++9yYJhJmo/uhbvMNTIAqd6t6iT+nxUZ2DcahxVQ==
X-Received: by 2002:a05:600c:e551:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bdcf8c0f65mr38167725e9.13.1797955534279;
        Tue, 22 Dec 2026 08:05:34 -0800 (PST)
X-Received: by 2002:a05:600c:e551:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bdcf8c0f65mr38167255e9.13.1797955533894;
        Tue, 22 Dec 2026 08:05:33 -0800 (PST)
Received: from [127.0.0.1] ([185.168.96.228])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm3713081f8f.55.2026.12.22.08.05.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:05:33 -0800 (PST)
From: "Gabriele Monaco" <gmonaco@redhat.com>
To: wen.yang@linux.dev
Cc: "Nam Cao" <namcao@linutronix.de>, "Karl Mehltretter" <kmehltretter@gmail.com>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 01/15] rv: Represent uninitialised and dying DA
 monitors
Message-ID: <hylki-i53XVyUyY7BZr9XFvd@redhat.com>
In-Reply-To: <c268ae54bfd30593df25d0d4114f79aadd496671.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
 <c268ae54bfd30593df25d0d4114f79aadd496671.1797263673.git.wen.yang@linux.dev>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 16:05:32 +0000
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Ua6NTpFq-lUHzJOyqmT7TV7OghKpVHXS0BMkhTYZhw0_1797955534
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable

Hi Wen,

On 14 Dec 2026 at 17:29, wen.yang@linux.dev wrote:

> The timer callback reports a timeout only if the invariant of the
> state it lands in is violated: a timer can outlive the session that
> armed it.

So if that's the case, I believe it deserves it's own patch with=20
explanation about how it can happen.
Or better, let's discuss how this can be fixed. I'd argue it is a bug=20
for the timer to be still running when the monitor left the state with=20
an invariant. Unless the callback already started, but that means the=20
timer did expire, so it's ok to report a violation.

How did you observe it?

Thanks,
Gabriele
