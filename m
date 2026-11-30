Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036196;
	b=RSqumLJR/novnBazzekaS3HZHrlkJba4xGmrfu2xNuz04ZJb9w2JCkFFdRGStjVXj/Bx
	 9pXOz5TQHj2QmSpiMsqiLLaOLAinsiNqPrKAk3Api9X02R51R1IRuKDFGHtavJJYB7e3e
	 wC9BWnt36/Ku9sEVHSTkgCoEjgyoC3MYx2dJ7GjX2fBkPCPUTLZDgCd7BRn8baHv+G6y4
	 6UaLaQt+tJLHv8Gq5G198ej1e0hYDMLgsDPSjTAdQhFpsJNRLf7badUSlMG7UKYpfC1Yi
	 CY+/C0K3ekkDcY2RtujFv/+9ai3WK8X4sEDGyxaSMxWKXStriygFyJeqBeB2t9tH6bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036196;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=e3+LzxCptEJ0YSEFaGEkWo7h2gGICOn9BNBijF0fe40=;
	b=QbMzBX4VX1urS7BqfH13btyhb3lRpfnsNJOLixTszYU9jXgx1A6lWFzm6JIpcoHtJTEn
	 sOGJtXUtVNAsc8UrTjXl2+nYhAd/VSaiGr5w3EVw0YHV8jyI99AdGBsStwCVvN6Q9B3H/
	 YxKwKhitiisrip+6RuHt7WDolrFUoDLJPBecI37evcYPhlI51VoH4pTHD6V0k5QQOGlj6
	 6lUOcIaZDZoTBcfRo0bVmQogdf4sYiZ+7UcXRP0Uwz5B+Z225JfJum/TzdmTzSGBr/x9w
	 kSVYg87h36fbTtpOBYFxyqhbrSW1mW+FW2ulLy3mchDzeVJZC2oNidEkeIfxxZZc38w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ND2hot8a;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B33606A320
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59B33606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ND2hot8a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796036195;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=e3+LzxCptEJ0YSEFaGEkWo7h2gGICOn9BNBijF0fe40=;
	b=ND2hot8aQHNtwviI439tBCyDoHfp8KUyYtj3H4B5AD982T8hsmnsDdmcqOrO2tuOlbiLN3
	DxFKfDbGysPc1zAWNq4jbgko5SZu05zAEOggmdIskMhnbMClj1oXtq5IcowOFXBpE9nIiN
	MS7QpA9UW0TOK79pbezGgDk5eaoA0nc=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-453-zHkVDlmJPlSSlaZJmJv4rw-1; Mon, 30 Nov 2026 10:56:33 +0000
X-MC-Unique: zHkVDlmJPlSSlaZJmJv4rw-1
X-Mimecast-MFC-AGG-ID: zHkVDlmJPlSSlaZJmJv4rw_1796036192
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a35e1d2dddso84037995e9.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:56:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036192; x=1796640992;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=e3+LzxCptEJ0YSEFaGEkWo7h2gGICOn9BNBijF0fe40=;
        b=U9L4Mfn+HSXa9gO5Kn2KMMfv3J30xCMTY5TOasK5t8HJCX34CwG2vjucNoO0t+19rs
         69ctN7PSN4VUs8bqnWFQQmEG8Q5qQLl8vuy2sKq7OZXtY273DDPD+X7a9BPV/pAe/8/f
         Ny8YW1bTJxsHEoxMvzg3CJQCoiB+epekvMj2PFqOf0pvLyv/dJZWBXh+iKpS2QceNPl4
         VQt288z7/NjC+zufhCIVp65Vwj6OFKtcAjnyU18TMgxkiaTmTBBsqNTvdkMKRGQI0C+T
         ya0DzMIeEoh8atNwTN2nwrzRohnVAK7hJNB59HyqtEVZO3CuFmHkCdgc8Rbv/Vc/shJQ
         U09Q==
X-Forwarded-Encrypted: i=1; AL+hErFULRxvOZ+6QQX2AhQ6H1DcBqVNVQuDnf0gxeU4AVE5Q1o/byZ+D24BLY0DDZ47RemNP+PqAvJh2qTW4IoDPz3kWmQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8el3nRRhLENGP2hT8DW+7VCzfaHCkDl+xJExkQD0NpkXVSXGE8
	PogYYSnSAkzeCvcuFUdZ6t+waRxv2J2vQRILsMSTEr1vqVRATuR/ZcFl0SEGtRuGetLdUvfibgD
	yA/uMJ7+fijMH1M+fTPmZQfPjJRaNJxYt3t515hrGnHARZpHsMXTerXV78QBlCtr3cEGGA8/kWg
	==
X-Gm-Gg: AZFdTZemLjJK+13Z+VA/LIOvy+bKsrW71OcpQPaut6dcQ+mdyZHoCnDIeRe8oJ93MaW
	3iZjwowedEcRuklLyar70ivBeoVtdXk5N5Sv1b1Q0FqQVINXkAYXy9rYyO+mE1hi5tB1gsIuFgw
	sPGvR198GgJYuDCLUyU29BKfElXsIRAdqNuD06RwF9IXVHPKaobSIX1wb7Ctz/H0UJ3CMArN+/e
	F1TgpppZwo3g5iN6rlc9lM9ez3CQmjy9LWBj7Mgk4s+RSMfrETyfM1P718z+dT+L4P74bb1UhkA
	PJXOMJjlGRPHBYwkOy+J4OPK/q4V5GTE3oK8fcuWpJS6p7xmk51X/mNQo6Ms5kT5bA59JfOKSzI
	V9bIpRHjW/Zot2jxOWWLbooHwI2VdWAH164ALS3Q4O2VktsyI/ZCN4iMZtcFpoKTWafhKNbHSvy
	9kjw==
X-Received: by 2002:a05:600c:3b99:b0:4a1:777b:8a12 with SMTP id 5b1f17b1804b1-4bb8880b984mr752910785e9.14.1796036192228;
        Mon, 30 Nov 2026 02:56:32 -0800 (PST)
X-Received: by 2002:a05:600c:3b99:b0:4a1:777b:8a12 with SMTP id 5b1f17b1804b1-4bb8880b984mr752910275e9.14.1796036191792;
        Mon, 30 Nov 2026 02:56:31 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm914267595e9.10.2026.11.30.02.56.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:56:31 -0800 (PST)
Message-ID: <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com>
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
From: Gabriele Monaco <gmonaco@redhat.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, 
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
	 <mhiramat@kernel.org>
Cc: Nam Cao <namcao@linutronix.de>, Wen Yang <wen.yang@linux.dev>, Tobias
 Schaffner <tobias.schaffner@siemens.com>, Viktor Malik <vmalik@redhat.com>,
 Peter Zijlstra	 <peterz@infradead.org>, John Ogness
 <john.ogness@linutronix.de>
Date: Mon, 30 Nov 2026 11:56:29 +0100
In-Reply-To: <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com>
References: <20261126130004.127155-1-gmonaco@redhat.com>
	 <20261126130004.127155-6-gmonaco@redhat.com>
	 <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com>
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
X-Mimecast-MFC-PROC-ID: Gg0qsiitQFFllyL3xk-azVQFBw4yqegmRjk-HgZCwh8_1796036192
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 2026-11-27 at 23:33 +0000, Alexei Starovoitov wrote:
> On Thu, Nov 26, 2026 at 04:59 AM Gabriele Monaco <gmonaco@redhat.com> wro=
te:
> > Add also bpf_rv_event_monitor() / bpf_rv_error_monitor() kfuncs wrappin=
g
> > them, so BPF monitors can emit similar events to in-kernel monitors.
> >=20
> > Userspace callers need now to use ftrace filters to get the right event=
s
> > but events and errors are separate channels to ease the most common
> > filtering and account for dramatically different volume (errors are
> > rare).
>=20
> I thought we agreed that plain bpf_printk() works with glob filtering on =
top.
> Why do you need these new kfuncs?
> See below diff that illustrates the point.

Thanks for the diff.

I tried this alternative as it offers separate channels for events, errors =
and
standard bpf_printk users.

Especially the events channel has the potential to flood other bpf_printk
readers, I'm not sure whether that's acceptable.

We can apply filters for rv, but then any other user interested in bpf_prin=
tk
would need to filter rv out.

Other ergonomics advantages are actually minor, though.
I would have liked structured fields but it gets unnecessarily complicated.

If the amount of messages isn't an issue on the standard bpf_printk, we can=
 just
use that, users are going to need to parse strings either ways.

Thanks,
Gabriele

>=20
> > +=09if (strnlen(msg, msg__sz) =3D=3D msg__sz)
> > +=09=09return -EINVAL;
> > +
> > +=09trace_event_monitor(mon__str, id__nullable, msg);
>=20
> This will read out of bounds. msg can point to a map value.
> Take a BPF_F_MMAPABLE array with one page size value. NUL is the last byt=
e:
>=20
> =C2=A0 prog=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 user space
> =C2=A0 strnlen(msg, msg__sz) finds the NUL
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 writes 'x' over the NUL
> =C2=A0 __string(msg, msg) -> strlen(msg)
> =C2=A0 runs into the vmalloc guard page
>=20
> There is no limit on msg__sz either.
> When perf is on the event, a msg above 8192 bytes hits WARN_ONCE() in
> perf_trace_buf_alloc().
>=20
>=20
> diff --git a/tools/verification/rv/bpf_monitors/da_monitor_bpf.h
> b/tools/verification/rv/bpf_monitors/da_monitor_bpf.h
> index e9e673c..6996c01 100644
> --- a/tools/verification/rv/bpf_monitors/da_monitor_bpf.h
> +++ b/tools/verification/rv/bpf_monitors/da_monitor_bpf.h
> @@ -24,8 +24,6 @@
> =C2=A0#define da_implicit_guard()
> =C2=A0#define IS_ENABLED(conf) 0
> =C2=A0
> -#define DA_TRACE_MSG_MAX 128
> -
> =C2=A0/*
> =C2=A0 * Also used to filter out events higher values imply lower ones.
> =C2=A0 * Userspace will parse this enum but expects EVENT to imply ERROR(=
s) and
> ERROR
> @@ -328,10 +326,9 @@ static inline void da_reset_bpf(da_id_type id,
> monitor_target_bpf target)
> =C2=A0
> =C2=A0#endif /* RV_MON_TYPE */
> =C2=A0
> -extern int bpf_rv_event_monitor(const char *mon, const int *id__nullable=
,
> -=09=09=09=09const char *msg, u32 msg__sz) __ksym;
> -extern int bpf_rv_error_monitor(const char *mon, const int *id__nullable=
,
> -=09=09=09=09const char *msg, u32 msg__sz) __ksym;
> +/* "rv: <type>: <monitor>: <text>" in bpf_trace:bpf_trace_printk */
> +#define rv_printk(type, fmt, ...) \
> +=09bpf_printk("rv: " type ": " __stringify(MONITOR_NAME) ": " fmt,
> __VA_ARGS__)
> =C2=A0
> =C2=A0#if RV_MON_TYPE =3D=3D RV_MON_GLOBAL || RV_MON_TYPE =3D=3D RV_MON_P=
ER_CPU
> =C2=A0/*
> @@ -345,28 +342,22 @@ static inline void da_trace_event(struct da_monitor
> *da_mon,
> =C2=A0=09=09=09=09=C2=A0 const char *next_state, bool is_final,
> =C2=A0=09=09=09=09=C2=A0 da_id_type id)
> =C2=A0{
> -=09char msg[DA_TRACE_MSG_MAX];
> -
> =C2=A0=09if (trace_level < RV_TRACE_EVENT)
> =C2=A0=09=09return;
> =C2=A0
> -=09BPF_SNPRINTF(msg, sizeof(msg), "%s x %s -> %s%s",
> -=09=09curr_state, event, next_state, is_final ? " (final)" : "");
> -=09bpf_rv_event_monitor(__stringify(MONITOR_NAME), NULL, msg,
> sizeof(msg));
> +=09rv_printk("event", "%s x %s -> %s%s",
> +=09=09=C2=A0 curr_state, event, next_state, is_final ? " (final)" : "");
> =C2=A0}
> =C2=A0
> =C2=A0static inline void da_trace_error(struct da_monitor *da_mon,
> =C2=A0=09=09=09=09=C2=A0 const char *curr_state, const char *event,
> =C2=A0=09=09=09=09=C2=A0 da_id_type id)
> =C2=A0{
> -=09char msg[DA_TRACE_MSG_MAX];
> -
> =C2=A0=09if (trace_level < RV_TRACE_ERROR)
> =C2=A0=09=09return;
> =C2=A0
> -=09BPF_SNPRINTF(msg, sizeof(msg), "event %s not expected in the state
> %s",
> -=09=09 event, curr_state);
> -=09bpf_rv_error_monitor(__stringify(MONITOR_NAME), NULL, msg,
> sizeof(msg));
> +=09rv_printk("error", "event %s not expected in the state %s",
> +=09=09=C2=A0 event, curr_state);
> =C2=A0}
> =C2=A0
> =C2=A0#elif RV_MON_TYPE =3D=3D RV_MON_PER_TASK || RV_MON_TYPE =3D=3D RV_M=
ON_PER_OBJ
> @@ -379,28 +370,22 @@ static inline void da_trace_event(struct da_monitor
> *da_mon,
> =C2=A0=09=09=09=09=C2=A0 const char *next_state, bool is_final,
> =C2=A0=09=09=09=09=C2=A0 da_id_type id)
> =C2=A0{
> -=09char msg[DA_TRACE_MSG_MAX];
> -
> =C2=A0=09if (trace_level < RV_TRACE_EVENT)
> =C2=A0=09=09return;
> =C2=A0
> -=09BPF_SNPRINTF(msg, sizeof(msg), "%d: %s x %s -> %s%s", id,
> -=09=09curr_state, event, next_state, is_final ? " (final)" : "");
> -=09bpf_rv_event_monitor(__stringify(MONITOR_NAME), &id, msg,
> sizeof(msg));
> +=09rv_printk("event", "%d: %s x %s -> %s%s", id,
> +=09=09=C2=A0 curr_state, event, next_state, is_final ? " (final)" : "");
> =C2=A0}
> =C2=A0
> =C2=A0static inline void da_trace_error(struct da_monitor *da_mon,
> =C2=A0=09=09=09=09=C2=A0 const char *curr_state, const char *event,
> =C2=A0=09=09=09=09=C2=A0 da_id_type id)
> =C2=A0{
> -=09char msg[DA_TRACE_MSG_MAX];
> -
> =C2=A0=09if (trace_level < RV_TRACE_ERROR)
> =C2=A0=09=09return;
> =C2=A0
> -=09BPF_SNPRINTF(msg, sizeof(msg), "%d: event %s not expected in the
> state %s",
> -=09=09 id, event, curr_state);
> -=09bpf_rv_error_monitor(__stringify(MONITOR_NAME), &id, msg,
> sizeof(msg));
> +=09rv_printk("error", "%d: event %s not expected in the state %s",
> +=09=09=C2=A0 id, event, curr_state);
> =C2=A0}
> =C2=A0#endif /* RV_MON_TYPE */
> =C2=A0
> diff --git a/tools/verification/rv/src/trace.c
> b/tools/verification/rv/src/trace.c
> index 629b4f6..91f86bf 100644
> --- a/tools/verification/rv/src/trace.c
> +++ b/tools/verification/rv/src/trace.c
> @@ -15,7 +15,7 @@
> =C2=A0#include <trace.h>
> =C2=A0#include <utils.h>
> =C2=A0
> -#define FILTER_MAX 128
> +#define FILTER_MAX 256
> =C2=A0
> =C2=A0/**
> =C2=A0 * collect_registered_events - print an event collected from the tr=
ace buffer
> @@ -176,20 +176,25 @@ static int enable_specific_event(struct trace_insta=
nce
> *inst, const char *event_
> =C2=A0}
> =C2=A0
> =C2=A0/*
> - * enable_generic_event - enable a generic event with filters
> + * enable_bpf_events - collect the messages of a BPF monitor
> + *
> + * BPF monitors report via bpf_printk("rv: <event|error>: <monitor>: ...=
").
> + *
> + * Returns 0 on success, -1 otherwise.
> =C2=A0 */
> -static int enable_generic_event(struct trace_instance *inst, const char
> *event_name, char *name)
> +static int enable_bpf_events(struct trace_instance *inst, char *name)
> =C2=A0{
> -=09struct tep_event *tevent =3D tep_find_event_by_name(inst->tep, "rv",
> event_name);
> +=09struct tep_event *tevent;
> =C2=A0=09char filter[FILTER_MAX] =3D "";
> =C2=A0=09size_t len;
> =C2=A0
> +=09tevent =3D tep_find_event_by_name(inst->tep, "bpf_trace",
> "bpf_trace_printk");
> =C2=A0=09if (!tevent) {
> -=09=09err_msg("trace: fail finding the rv:%s event\n", event_name);
> +=09=09err_msg("trace: fail finding the bpf_trace_printk event\n");
> =C2=A0=09=09return -1;
> =C2=A0=09}
> =C2=A0
> -=09len =3D snprintf(filter, sizeof(filter), "mon =3D=3D \"%s\"", name);
> +=09len =3D snprintf(filter, sizeof(filter), "bpf_string ~ \"rv: *: %s:
> *\"", name);
> =C2=A0=09if (len >=3D sizeof(filter)) {
> =C2=A0=09=09err_msg("trace: monitor name %s too long\n", name);
> =C2=A0=09=09return -1;
> @@ -197,31 +202,12 @@ static int enable_generic_event(struct trace_instan=
ce
> *inst, const char *event_n
> =C2=A0
> =C2=A0=09if (config.my_pid > 0)
> =C2=A0=09=09snprintf(filter + len, sizeof(filter) - len,
> -=09=09=09 " && common_pid !=3D %d && !(has_id =3D=3D 1 && id =3D=3D
> %d)",
> -=09=09=09 config.my_pid, config.my_pid);
> +=09=09=09 " && common_pid !=3D %d && !(bpf_string ~ \"rv: *: %s:
> %d: *\")",
> +=09=09=09 config.my_pid, name, config.my_pid);
> =C2=A0
> =C2=A0=09return apply_filter_enable(inst, tevent, filter);
> =C2=A0}
> =C2=A0
> -/*
> - * enable_bpf_events - enable rv:event_monitor and rv:error_monitor for =
a
> monitor
> - *
> - * BPF monitors report via generic rv:event_monitor and rv:error_monitor
> events.
> - * Enable the events and filter them to only collect the messages of the
> given monitor.
> - *
> - * Returns 0 on success, -1 otherwise.
> - */
> -static int enable_bpf_events(struct trace_instance *inst, char *name)
> -{
> -=09if (!config.trace_errors_only && enable_generic_event(inst,
> "event_monitor", name))
> -=09=09return -1;
> -
> -=09if (enable_generic_event(inst, "error_monitor", name))
> -=09=09return -1;
> -
> -=09return 0;
> -}
> -
> =C2=A0/**
> =C2=A0 * trace_enable_monitor_events - enable a monitor's events in a tra=
ce
> instance
> =C2=A0 *
> diff --git a/tools/verification/rv/tests/rv_mon.t
> b/tools/verification/rv/tests/rv_mon.t
> index 30d1dda..f51f194 100644
> --- a/tools/verification/rv/tests/rv_mon.t
> +++ b/tools/verification/rv/tests/rv_mon.t
> @@ -104,16 +104,16 @@ cpu=3D"\[[0-9]\{3\}\][[:space:]]\+"
> =C2=A0state=3D"[a-z_]\+ "
> =C2=A0id=3D"[0-9]\+"
> =C2=A0selfid=3D"\$pid"
> -# BPF monitors report via the common rv:event_monitor/rv:error_monitor
> -# events, which add a "<mon>: " prefix to the message.
> +# BPF monitors report via bpf_printk()
> +type_bpf=3D"bpf_trace_printk: rv: \(event\|error\)"
> =C2=A0trace_task=3D"${genpid}${cpu}${type}: ${id}: ${state}"
> =C2=A0trace_task_self=3D"${genpid}${cpu}${type}: ${selfid}: ${state}"
> =C2=A0trace_cpu=3D"${genpid}${cpu}${type}: ${state}"
> =C2=A0trace_cpu_self=3D"${selfpid}${cpu}${type}: ${state}"
> -trace_task_bpf=3D"${genpid}${cpu}${type}: ${mon}: ${id}: ${state}"
> -trace_task_bpf_self=3D"${genpid}${cpu}${type}: ${mon}: ${selfid}: ${stat=
e}"
> -trace_cpu_bpf=3D"${genpid}${cpu}${type}: ${mon}: ${state}"
> -trace_cpu_bpf_self=3D"${selfpid}${cpu}${type}: ${mon}: ${state}"
> +trace_task_bpf=3D"${genpid}${cpu}${type_bpf}: ${mon}: ${id}: ${state}"
> +trace_task_bpf_self=3D"${genpid}${cpu}${type_bpf}: ${mon}: ${selfid}: ${=
state}"
> +trace_cpu_bpf=3D"${genpid}${cpu}${type_bpf}: ${mon}: ${state}"
> +trace_cpu_bpf_self=3D"${selfpid}${cpu}${type_bpf}: ${mon}: ${state}"
> =C2=A0
> =C2=A0check_if_exists "run per-task monitor with tracing" \
> =C2=A0=09"$RV mon sssw -t" "$RVDIR/monitors/sched/sssw" \
> @@ -154,10 +154,10 @@ check_if_exists "run per-task monitor tracing only
> errors" \
> =C2=A0
> =C2=A0check_if_exists "run per-task BPF monitor tracing only errors" \
> =C2=A0=09"$RV mon tqueue -t -E" "$RVTOOL/bpf_monitors/tqueue.o" \
> -=09"$header" "event_monitor"
> +=09"$header" "rv: event"
> =C2=A0
> =C2=A0check_if_exists "run per-cpu BPF monitor tracing only errors" \
> =C2=A0=09"$RV mon nohz -t -E" "$RVTOOL/bpf_monitors/nohz.o" \
> -=09"error_monitor" "event_monitor"
> +=09"rv: error" "rv: event"
> =C2=A0
> =C2=A0test_end
>=20
