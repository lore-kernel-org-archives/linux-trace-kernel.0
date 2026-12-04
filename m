Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388287;
	b=MPQtjTKXyifi4BSZxauNvIYDPwckXqh0HmctNjqS1HXzcUtQ1WeKmcwB//8jGAj/rVn5
	 Pczkc6pXVyEKc/Bjgzck5wPUoHyNP+87jVWOt1EzJ+m+YlLVJKSulHW1zPxTIihWv0/sx
	 FDbqyXim7A6IpuylKGzMd2m6nzH6zCzT/ALB8/ACZSZoKingFjCsSvceedpxjnJWjvR+q
	 JkcNhMZkr9qgX9UsbJ7jx1sMYIJK6E13hNkqJ9g4IZkW6hayzz+X9ABDJJxiFiDpN0LJB
	 BsYt+EgYtwiLaF/gRCJaKI2vn04EMoT9oTgJsdAeC5JFR85baFfL4Wd9Bh6U0jBc//w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388287;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=2VnKzAq9iqEE+dDdc4Ibpx5PkgfzVgOFeBH0LygA/j8=;
	b=mT+oKydypic0ThVtFMJjWsSQAJkgyxaBsJEqeq1aDRpOJQDCx7fD8LltArOB2tEs5RJZ
	 deq3jC2sUzPaRl0ch+os4l7CES6cDF1uFLbt2MfGbSznMhCpCTZw6slaOJjn7rqUgzO8w
	 d32rsGEfQgTbyqAJmivIwOhqpHhV+geIr5vxHHa+m6waKyN4Lqo2NpIWXur9dXjQFX7PN
	 usRh6s3U+nieNQl+qyUurJVBBHr5ZIHOjNtH25nnptAetXkPdsCTEErtDKriP6GjrMP4a
	 w6q5rsBtLRj5io/PewHmtO9Raf6BGKa4S7z4aHEYlw4L7sNHzcbeyJqN1SzdzCM5K7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IkZHb3j7;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 438EE606A330
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 12:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 438EE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IkZHb3j7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796388286;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=2VnKzAq9iqEE+dDdc4Ibpx5PkgfzVgOFeBH0LygA/j8=;
	b=IkZHb3j7BWt6fiUNgIMXritGL8gLg+vveW5J2/8kP7x/XFOPOS2F4xW2ZwGsv4xmnjre+R
	0iF89k83i4+VkPEdh73ufAYT6UXxpxTVq9co85ymrcQsx7GQRlqvxWAzUiozpJ+XtxJOkj
	9nwD4uPA3zsyF49wIIAsU91n/atC3D8=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-272-c2s-3_ACMPWEc6bZ52NAXw-1; Fri, 4 Dec 2026 12:44:44 +0000
X-MC-Unique: c2s-3_ACMPWEc6bZ52NAXw-1
X-Mimecast-MFC-AGG-ID: c2s-3_ACMPWEc6bZ52NAXw_1796388284
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb68d624baso7745535e9.2
        for <linux-trace-kernel@vger.kernel.org>; Fri, 04 Dec 2026 04:44:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796388283; x=1796993083;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2VnKzAq9iqEE+dDdc4Ibpx5PkgfzVgOFeBH0LygA/j8=;
        b=dIn7l6jePtfraSn236lBJ5DYtlMZ5eqje28RkP9Ag5mYr5I0gPTzuD5zFdno6M0CBn
         nzgUeLN5nFZjaWAkWtKEmtEOnt/FRlnm7JjaTJi3jdpswDxORvU9AU64gzUSkf2O0Wwz
         yY4pCR44/mPAXMGKa8TrmgfulYv/Wgc/IC9tsQ73Ndbs9HU3hLhocve7KzOFAUXCU85x
         YbPc23tUVLzL0bN1f15DKPSL8GwKHqM9sX5c6qEguN7KejmzNvPH+hreMeugwuFDbc4v
         tDpISyzG0i+WXbyCHtu+iRih2tJYpB/bhYRB8Q25d6Ujql6NZDbGfe4xF854Zu0f7rVY
         SxNg==
X-Forwarded-Encrypted: i=1; AL+hErHI3WUZVbYrrTzLJFtXwea93tJ8Giuc413L8+bjvPPlfrc+QWTyzqC+RBlIFwkB88qjk7hir/pCq+TnytAQSqRGdoc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9W0G/R1117vyPAE/kVvRZ/3wdpSYn+pRog401uAXhTUhx9yzjd
	9C4yD5LZJrkuIkTuGsUsVgN1ylOs26dExoyrjwO/Ws1Nr70bWUxqdw0IoHIbYkHkARxUcJVNfS2
	LeIYB5zPICmHlgUku50F1hSdR427pyFUr8AbWt/k44+SXw2G4CBYKId72TtO0o1224N7fZyF/SA
	==
X-Gm-Gg: AZFdTZcQUnmz2nWYVJFqoSvOGWhhaPkvzeQ/Ri+R2Fhd3S+3K1gr+MYI1UL4G1ju9Fx
	0Gfm2MpfS+vfvimpHSKmHce/PgY2TrwkehIZ9rUay7PX/oARfMpfnoWCpCUuIDEhggDGfVGW2S/
	ec91Uw1ZuNxHOyBpJnhC+Hvtq76/wk084XvsznnuT2vAlpkqeC+gI0er0XilZfypTl3jyoXEezs
	kjfl9b4hYsRd62J6JOZip0ffblQ6hUTK9kUZh8Xiikdg5afYJwwcH+CdP5nTdlYsbijSAhoEI1U
	gmUkVwRxlM/dTCtDEXD0WVVnNnyP3Z/9andnag/DBYeM+1X/8xdQFv3dnVjJRCESnsxAzaJz0wQ
	Icch5jUGkNWgcEbHA6WzNeAOiFv+XnnfjqYufSKrA82aob6bePVX9PsQRqPc2uCRoQpJXtv8oLc
	MeyA==
X-Received: by 2002:a05:600d:82f2:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bbeb8ae149mr37932945e9.20.1796388283610;
        Fri, 04 Dec 2026 04:44:43 -0800 (PST)
X-Received: by 2002:a05:600d:82f2:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bbeb8ae149mr37932485e9.20.1796388283297;
        Fri, 04 Dec 2026 04:44:43 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792dasm153193945e9.5.2026.12.04.04.44.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:44:42 -0800 (PST)
Message-ID: <cfcf0a32a1ad578e8ad090e94eed13f839a35acc.camel@redhat.com>
Subject: Re: [PATCH] rv: Adapt handle racing preemptions in nrp
From: Gabriele Monaco <gmonaco@redhat.com>
To: Andrea Righi <arighi@nvidia.com>
Cc: linux-kernel@vger.kernel.org, Steven Rostedt <rostedt@goodmis.org>, 
 Jonathan Corbet	 <corbet@lwn.net>, Masami Hiramatsu <mhiramat@kernel.org>, 
	linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org, K Prateek
 Nayak	 <kprateek.nayak@amd.com>, Nam Cao <namcao@linutronix.de>
Date: Fri, 04 Dec 2026 13:44:41 +0100
In-Reply-To: <axKV6PhOz7eUZ4z9@gpd4>
References: <20261204080908.129943-1-gmonaco@redhat.com>
	 <axKV6PhOz7eUZ4z9@gpd4>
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
X-Mimecast-MFC-PROC-ID: fEMJXPaKJeRvkZV16UHDwbOi1vDIqxlH3nxO2KQLu5o_1796388284
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 2026-12-04 at 11:28 +0100, Andrea Righi wrote:
> Hi Gabriele,
>=20
> In addition to the issues reported by sashiko, maybe we should also add:
>=20
> Fixes: 53bc5c556b82 ("sched: Set TIF_NEED_RESCHED before calling
> __trace_set_need_resched()")
>=20
> That commit moved the tracepoint after setting TIF_NEED_RESCHED, making
> this inversion possible. Before it, the callback completed before the
> flag became visible.
>=20

Hi Andrea,

right, good point. That commit isn't really /broken/ on its own but it's
probably the simplest way this can get to stable streams, I'll also Cc them=
.

Thanks,
Gabriele
