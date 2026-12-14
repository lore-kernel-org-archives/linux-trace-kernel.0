Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256285;
	b=2smBmd/bzz3d3wZ4iwiCLTGWOUp4RzqnWLtLxmak1XbVGD2o5MdLmOcseiKiRnlZMsia
	 rJ/zcr2TZ7s5jVSy9Cd1HmjJIVYFC2EoUpy/SNTSwAPs4O9vaS8N8NVcLEvcvknai1y82
	 JqQ1QtQNKGKCnSzvTjmM+YY3loqnOg1gCjzCTHB2PsJx8DN//nUTYbA12IAkT+tFf6xYd
	 88Ke/sYUHqyFC8fYstC6M5ZeIWw38dsahb9HvbXhQasdfwAuCi3pt/UmdM5ityCouVvCi
	 1hibXpYKteHRTNYwa5e4HzCnu/jGK2pQkgzUBugUjs6nIExxRDzCf0cOPJAW70ZkjaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256285;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:User-Agent:
	 MIME-Version:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=zZ7r2gfjsn4yKW2rva5GoOrcZxxeaZ0Q8zqzQOk/hJY=;
	b=kFNiOfE9IkT0PkDdaRjIt45wmK9Za1JaNL+932ygqTdIa1qk1zYP8bc32uOi1q8/J/F+
	 dE56jrPCvq9l5wo+C5kp9RIiflXG0wkoUtDByWqB/+3ki5w0neNMBUPA8vonLqvuUUj7d
	 Gak5KvQ08kXrcdhL6RwlqsXD2w+qP+3dnauNoqkREghpBBx1BTJXfDV0jbzqvHt8FwtYd
	 +ZQ+GVCtPCqHOI39GpS/7CppByY7f7hj2+LGHESLxvYUUSpdJh2BpMMaRy5btbaKjjqf0
	 Bp7nBsryqgLBjo4snl0i6KqZTFyLBuKhXl71677sy9Z8dyxndJlHunseQngPnNaBZ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ic4vj0s1;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94401606A687
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94401606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ic4vj0s1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256283;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=zZ7r2gfjsn4yKW2rva5GoOrcZxxeaZ0Q8zqzQOk/hJY=;
	b=ic4vj0s1oFMGPYEvTIbwIr1fS3WGuabnOFdcOWozUjkL6Knw73CyOg+/QptbiMI2LgQeWY
	XPlgvuWwzELdOSkUDE9J+Usggas5sJ5qCckUXw2juYt5fpzAtrXXbKHxSwHWKT+2kOUjN2
	UKG5Bo+1BOj3N3fzaZ3so7YQ6Vuh5U8=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-491-fQ8RvTHXNja6O8wS7np9oA-1; Mon, 14 Dec 2026 13:51:21 +0000
X-MC-Unique: fQ8RvTHXNja6O8wS7np9oA-1
X-Mimecast-MFC-AGG-ID: fQ8RvTHXNja6O8wS7np9oA_1797256280
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4e52422c73cso1019670f8f.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:51:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256280; x=1797861080;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zZ7r2gfjsn4yKW2rva5GoOrcZxxeaZ0Q8zqzQOk/hJY=;
        b=StK2nGVhjCoGOnJds7D9NGPCOs8iQ+yrJyhNegQFpEFqZ6gcSEzGpE1BJzowz7pap4
         G5qP3EMTgxFd9SMgnsvuZhXUKHZkl45lu74CdyPh0lGyG+jYbXFp3Ybkf5sXS3safvov
         YYOSEz3AuXbjxthNeX7lv78GA6YS3QB6af4omM4FTAo6cm7CVw0VyEu39AYUG6iEvEsZ
         agEO6MvZJ3MGl9+ot11EXCz8ToGU4XNHfcjjFn3Gra6l9MaHZlzBSP5OCYJ62pjHCz6H
         Cu9WMmKU9jizCL2dgzfBSeq0kmuBy5vol+MivwUatJcC1YVj0H2g6JOT7+rB9xn+0fXR
         3I5g==
X-Gm-Message-State: AB4q+uELxoaMR/dS20tPkKqpWA9sOSllN+KB9MjNZWHDBY3AK9gQK+xu
	SeIU9lULhlVUn22tUZLT2GRouw333cq/uFNxRwUztl6S0T1nJWvxxzJYv3MyHe22vFTujRD34Xb
	9/K5E0Rb29Fnj46Cg8XUg5H7/ReKkdw1RGreXRLFyN3sH/enigzvEbnDnMkHgE6M4HImWPgEe/A
	==
X-Gm-Gg: AZFdTZc/oRWvw3SU7Hj2YVkL6sBV0z/V718hHWfM6woI7kKp4PzvXb94cLPMov1bIcV
	M6aYS+ccOIg+AsRTm+JgyW9mdaF157pAfBnB4nTgwdy3UWHdhw9elW7rPoMu3P9fdW+Vcfdc0dM
	YvNS3ZaEEG/XZZLFc+Wan1UeWz+sHGW4vp4EfJgt1EBKtRjKvLi2I3OjKnfnkMKxhfGixNEXn1t
	TL17mP9HD2G6qlYQGZzAEQRbXq/gSFiTlJMWeiRa5AoWWJ0ErBieZH7NdMv1FTWu/kbYYhaRtbs
	9ZMjPtEKWbNp6ETT4ePR5WnkgHudFm2QFhH1ZORUjloE5wJ1+ZOnZK1zO3063g39SxM404ZNRLz
	7O+UA1rulzYtitC16RHwrEA3T1zFHE3Rc67W9HhnCrfwScm4Fdr3BERyiXaj9vtl6SeAXvLXeFb
	IJ
X-Received: by 2002:a05:6000:481d:b0:4dd:66fb:a17f with SMTP id ffacd0b85a97d-4e55ad9a0f1mr9754427f8f.23.1797256280021;
        Mon, 14 Dec 2026 05:51:20 -0800 (PST)
X-Received: by 2002:a05:6000:481d:b0:4dd:66fb:a17f with SMTP id ffacd0b85a97d-4e55ad9a0f1mr9754376f8f.23.1797256279582;
        Mon, 14 Dec 2026 05:51:19 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.133.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9166sm11097478f8f.24.2026.12.14.05.51.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:51:19 -0800 (PST)
Message-ID: <0c091c456846018f96a91e9ce2e5ae284c51639f.camel@redhat.com>
Subject: Re: [PATCH v2 1/6] rv: Mark all reactors used by nested monitors
From: Gabriele Monaco <gmonaco@redhat.com>
To: Wei Li <liwei1412@hotmail.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Jonathan Corbet
	 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
	 <rdunlap@infradead.org>, Masami Hiramatsu <mhiramat@kernel.org>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	liwei391@huawei.com
Date: Mon, 14 Dec 2026 14:51:17 +0100
In-Reply-To: <CY8PR19MB700990569902E30BB4B5034AB7502@CY8PR19MB7009.namprd19.prod.outlook.com>
References: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
	 <CY8PR19MB700990569902E30BB4B5034AB7502@CY8PR19MB7009.namprd19.prod.outlook.com>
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
X-Mimecast-MFC-PROC-ID: gmzigFbrjY_qi7jvM-vahbs70jZNu6degBQI5mrzRP4_1797256280
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 2026-12-14 at 10:49 +0800, Wei Li wrote:
> From: Wei Li <liwei391@huawei.com>
>=20
> Each nested monitor carries its own reactor pointer. Changing a single
> nested monitor's reactor leaves the container view unchanged. The user
> cannot see which reactors the nested monitors activate.
>=20
> Mark every reactor in use by the container's nested monitors.
>=20
> Signed-off-by: Wei Li <liwei391@huawei.com>
> ---

Uhm, this approach may also be a bit confusing, one might think all of them=
 are
enabled concurrently. Which cannot work though.

Anyway I cannot think of a better way, so let's go ahead with your proposal=
.
I'd be more explicit in the documentation (I'll come to that in 4/6).

> =C2=A0kernel/trace/rv/rv_reactors.c | 23 ++++++++++++++++++++++-
> =C2=A01 file changed, 22 insertions(+), 1 deletion(-)
>=20
> diff --git a/kernel/trace/rv/rv_reactors.c b/kernel/trace/rv/rv_reactors.=
c
> index 8e57a95d446b..fdfe5cb0434f 100644
> --- a/kernel/trace/rv/rv_reactors.c
> +++ b/kernel/trace/rv/rv_reactors.c
> @@ -134,6 +134,27 @@ static const struct file_operations
> available_reactors_ops =3D {
> =C2=A0=09.release =3D seq_release
> =C2=A0};
> =C2=A0
> +static bool monitor_reactor_in_use(struct rv_monitor *mon,
> +=09=09=09=09=C2=A0=C2=A0 struct rv_reactor *reactor)
> +{
> +=09struct rv_monitor *p =3D mon;
> +=09bool has_children =3D false;
> +
> +=09if (rv_is_container_monitor(mon))

This works in C because the next thing is a single statement, but is genera=
lly
discouraged in the kernel coding style as not much readable [1].

Use braces when the statement is multiple lines, even if a single statement=
:
  =20
   if (rv_is_container_monitor(mon)) {
   =09list_for_each_entry_continue(...) {
   =09=09...
   =09}
   }

> +=09=09list_for_each_entry_continue(p, &rv_monitors_list, list) {
> +=09=09=09if (p->parent !=3D mon)
> +=09=09=09=09break;
> +=09=09=09has_children =3D true;
> +=09=09=09if (p->reactor =3D=3D reactor)
> +=09=09=09=09return true;
> +=09=09}
> +
> +=09if (!has_children)
> +=09=09return mon->reactor =3D=3D reactor;
> +
> +=09return false;
> +}
> +
> =C2=A0/*
> =C2=A0 * Monitor's reactor file.
> =C2=A0 */
> @@ -142,7 +163,7 @@ static int monitor_reactor_show(struct seq_file *m, v=
oid
> *p)
> =C2=A0=09struct rv_monitor *mon =3D m->private;
> =C2=A0=09struct rv_reactor *reactor =3D container_of(p, struct rv_reactor=
,
> list);
> =C2=A0
> -=09if (mon->reactor =3D=3D reactor)
> +=09if (monitor_reactor_in_use(mon, reactor))
> =C2=A0=09=09seq_printf(m, "[%s]\n", reactor->name);
> =C2=A0=09else
> =C2=A0=09=09seq_printf(m, "%s\n", reactor->name);

Rest looks alright,

Reviewed-by: Gabriele Monaco <gmonaco@redhat.com>

Thanks,
Gabriele

[1] -
https://www.kernel.org/doc/html/latest/process/coding-style.html#placing-br=
aces-and-spaces
