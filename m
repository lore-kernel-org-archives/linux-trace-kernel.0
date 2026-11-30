Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026439;
	b=vGdxlgzd+lrAZaRODGhzZ8QNYzWjBSlX9iHie21TDFvnOShliW8iW2ZopFpvhJ39B3UC
	 lBAh5G0BxQr/WCu/VwBRYThAadOVHPOehcl4yV/ku30fdye2RYZFxJ38900C+3YeeCX0Y
	 SKgt8SZk+zHNOvEFJOInxbF+0oqeJHSTtqIfIFYW0DsFIYRxwoeDresSEmAJD+iKsKViZ
	 nrZfGzPq3xdOQEu7UI54yzQqP7aTizg+Vt+bUOkiFNRWHRcS9k1GsO+e52ppDm5U3arcD
	 6XiEPSR+6zTwpDB0kz+RWjuyBhR4aJbZ4Huibr//5EZ5kee6ZUxBWrrcWr2b3UwQYNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026439;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=GI67NFo4gGvPtJJ63a155tiuImqQ5CGlBasl2fA6Bxg=;
	b=2NptjoYyICMF+6IBdorFhPm6XtDh7OM/oPVCgkpy/47lG3tEo5Sxf9nIlHX03NiEPJKp
	 1dQnM1aps54rLuQIZSrzc0NreeanVbzaxrTbAn0q3nVNGqC+Jn34a7DV00+TpIOIR2Y17
	 WhBD/KXmOqFkrD037q4DyeTV5M06F4tokuAlBixxQ1Ty1Y4uBjEG5UZhK/okueE/WUU3H
	 ck8FQmL149nxyrko9qQTQNQ38PJC9Kf7cFuMK3GsK+IscF6Y4IAfWbhBDmuyTzJMR/4Rb
	 sAEMlmOnj9Q5zyckNiZcULg96/c8k/lCzedQ+hiRm/RQBonxSH3/xvwHB70yJH8/+0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MH6LEeJP;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A4CA606A31C
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A4CA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MH6LEeJP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796026438;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=GI67NFo4gGvPtJJ63a155tiuImqQ5CGlBasl2fA6Bxg=;
	b=MH6LEeJPtJqACNHC4q/fxEdfAyqiLhT60S4Q8OUsX0yUw5thiv6FdSFNJzkntCX1oh26qe
	LsL1nW2f/sa5QcGVvAROq9qcPN1fqfnxurXHY8cswYqsA8qxDpYjkcVhCLHFMTMWyJCVLb
	M5a+LbVlfGssmFLRLNOszvyZXD5oO5M=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-509-AsBy2lQSNzy2hCSJby-czQ-1; Mon, 30 Nov 2026 08:13:56 +0000
X-MC-Unique: AsBy2lQSNzy2hCSJby-czQ-1
X-Mimecast-MFC-AGG-ID: AsBy2lQSNzy2hCSJby-czQ_1796026435
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a1fdde384cso73134255e9.3
        for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:13:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026435; x=1796631235;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GI67NFo4gGvPtJJ63a155tiuImqQ5CGlBasl2fA6Bxg=;
        b=lGZOXkicM8lhhh/Mw2QTnPDoInbnwfiUTh0uXjpboBrQookN3UPrDxh4UnOUQ0AvPF
         DsW3F98zP7ZcaIAxyZDJrQK3xXCT5zv2KUfxQ6XknAlgiQPTMnjxQKOq1uaRZvUgb/3j
         jo9ITR3BYj9uI8NehE8NIWQzTdSN6NH7q2ikazeKxgnuNGDmI2JVPQg/RPgNkIrjzv21
         iANzZzAun7GrtKuMSl2cpQg1viHPqRHY/dWmmzs+7WF7YFrXY9YXIwKc+xEYuRfrPoVB
         HReisaaDwU+BGzk+P2CPh5sKCsw/QQccDN4Ed3+o+YsJa1NamnkASJQ0nrafY9JjDg1M
         ZQZQ==
X-Forwarded-Encrypted: i=1; AL+hErF7OW4dJtqntp8nMChh3ivPSwtW3fcHNPKpPiWAD2RyFjI5EjGwiCNZ9+TXyikbTBx1fp2wSbPi2hgHWHmMRT3op2c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8SOmkFRTgZgzvmXTNaPOWGMkbRFp/YxmHCsdJ9ta6dgDFiHy4Y
	xF/fZQHyxY1mn00w3ABQPsdDNZL4XthJf3V+ZsjYB1cetdYnfC1i36mzIkswlCkjvyCfU0zjjTS
	iXxkj5IjfwCtK/NTWdnbTzyDzk3a3xcfuCP7Ik4QAPj7W845NRlZjpCcXiE0cGuci2ZojSiRx+A
	==
X-Gm-Gg: AZFdTZe1FUsm6DSHCi0Wva+xWw+i1yfNc7KGuOtyPVUGvk5K0OiJ5pYrO8Uy8+pMVBs
	0RKqX+XDKw8Zr/O3tcjg0+f/pk6YA24yrP67TjiDYXkN276iqGUvG2aH/F3XlATrsLyOr0/egqa
	l174x/2Xo4hCGy3TLyxG6hF8m8ehLTBZMZwq2Fq8Vxwt6V5JLQsnfansKUCBb9qG5/yGmSy4G5t
	1fNNe/o1Z8Naf016LwiR+DSZWekZhmPVaWECuqLG8U7SQrl1t3uVmJ4Pc/CJ2rqr/q8NFPy7j6v
	nAMDXDNJ5cucJklAIpUveT4INMlZ0UC/OYp1Rc/BqKbX0Arur3khOg8HmuQs+JG2qvNpN6/tAoB
	z5O9EJvShh4fDhBNXwfH5n2oljKRBDP9S46cotuzKwiplsqMpiH/wHXlva8IaYgFop2pUcgAooz
	rzSQ==
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bb8882445cmr608885925e9.26.1796026434903;
        Mon, 30 Nov 2026 00:13:54 -0800 (PST)
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bb8882445cmr608885615e9.26.1796026434571;
        Mon, 30 Nov 2026 00:13:54 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b2437sm1257726705e9.13.2026.11.30.00.13.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:13:54 -0800 (PST)
Message-ID: <97835b29ccb9f9d0e504d38e2b10a2a2eb123a30.camel@redhat.com>
Subject: Re: [PATCH] rv: Select RV_LTL_MONITOR for all LTL monitors
From: Gabriele Monaco <gmonaco@redhat.com>
To: Karl Mehltretter <kmehltretter@gmail.com>, Steven Rostedt
	 <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
	 <mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>, 
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Date: Mon, 30 Nov 2026 09:13:52 +0100
In-Reply-To: <20261130005328.11709-1-kmehltretter@gmail.com>
References: <20261130005328.11709-1-kmehltretter@gmail.com>
Autocrypt: addr=gmonaco@redhat.com; prefer-encrypt=mutual;
 keydata=mDMEZuK5YxYJKwYBBAHaRw8BAQdAmJ3dM9Sz6/Hodu33Qrf8QH2bNeNbOikqYtxWFLVm0
 1a0JEdhYnJpZWxlIE1vbmFjbyA8Z21vbmFjb0BrZXJuZWwub3JnPoiZBBMWCgBBFiEEysoR+AuB3R
 Zwp6j270psSVh4TfIFAmjKX2MCGwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgk
 Q70psSVh4TfIQuAD+JulczTN6l7oJjyroySU55Fbjdvo52xiYYlMjPG7dCTsBAMFI7dSL5zg98I+8
 cXY1J7kyNsY6/dcipqBM4RMaxXsOtCRHYWJyaWVsZSBNb25hY28gPGdtb25hY29AcmVkaGF0LmNvb
 T6InAQTFgoARAIbAwUJBaOagAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBMrKEfgLgd0WcK
 eo9u9KbElYeE3yBQJoymCyAhkBAAoJEO9KbElYeE3yjX4BAJ/ETNnlHn8OjZPT77xGmal9kbT1bC1
 7DfrYVISWV2Y1AP9HdAMhWNAvtCtN2S1beYjNybuK6IzWYcFfeOV+OBWRDQ==
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 13dExLL-rsr7tfWEXJcvzBBJ1yKtQXG595P8pJZ6Eco_1796026435
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 2026-11-30 at 01:53 +0100, Karl Mehltretter wrote:
> Enabling the wakeup monitor without the sleep and pagefault monitors
> breaks the build:
>=20
> =C2=A0 kernel/trace/rv/monitors/wakeup/wakeup.h:23:31: error: 'RV_MAX_LTL=
_ATOM'
> undeclared here (not in a function)
>=20
> RV_MAX_LTL_ATOM and the members of struct ltl_monitor are only defined
> with RV_LTL_MONITOR. The sleep and pagefault monitors select it, but the
> wakeup monitor only selects LTL_MON_EVENTS_ID. So do the Kconfig files
> rvgen generates for LTL monitors.
>=20
> Select RV_LTL_MONITOR from LTL_MON_EVENTS_ID, like HA_MON_EVENTS_ID
> selects RV_HA_MONITOR.
>=20
> Fixes: 6fdaab4e1636 ("rv/rtapp: Add wakeup monitor")
> Cc: stable@vger.kernel.org
> Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
> ---

Good catch, thanks!
Technically speaking, the issue was there way before the wakeup monitor, ju=
st
other monitors selected both LTL_MON_EVENTS_ID and RV_LTL_MONITOR so it cou=
ldn't
show up.

From stable's perspective this doesn't make any difference so your Fixes ta=
g
should work just fine.

Acked-by: Gabriele Monaco <gmonaco@redhat.com>

> Assisted by an LLM.
>=20
> Build-tested on x86_64 with GCC 14.2, CONFIG_RV_MON_WAKEUP=3Dy,
> CONFIG_RV_MON_SLEEP=3Dn and CONFIG_RV_MON_PAGEFAULT=3Dn. Without this pat=
ch,
> kernel/trace/rv/ fails to build. With it, the whole kernel builds
> without warnings.
>=20
> =C2=A0kernel/trace/rv/Kconfig | 1 +
> =C2=A01 file changed, 1 insertion(+)
>=20
> diff --git a/kernel/trace/rv/Kconfig b/kernel/trace/rv/Kconfig
> index 9bfd429ff..24a400b83 100644
> --- a/kernel/trace/rv/Kconfig
> +++ b/kernel/trace/rv/Kconfig
> @@ -18,6 +18,7 @@ config DA_MON_EVENTS_ID
> =C2=A0
> =C2=A0config LTL_MON_EVENTS_ID
> =C2=A0=09select RV_MON_EVENTS
> +=09select RV_LTL_MONITOR
> =C2=A0=09bool
> =C2=A0
> =C2=A0config RV_LTL_MONITOR
>=20
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
