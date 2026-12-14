Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260265;
	b=bKhdtCm4s3089MSzlPJIEqLsUfEUN72PurO3Cr7tYYi/EiwyrVuQc169++FuljqmFOlO
	 DZd8hLpYH2CWpR3HruqdRwtzOiS4+LGJjjC/nvEnPrZjp7N7nZgAKQKCd8GE5kEHe7N+f
	 wqTRJo4ksaUrCIc7OsAd0TM2PCiDC1qQBL2/Km9PMI+giDim4ApY42LPMgeheqJp4/3eW
	 RuJ+r3cdDQqJlrUtEFb+RpXbA/Lo14QlEkeBOZwENWHmjzgIWnBOpVuQg2WZwg6cp/MRC
	 1yrQq5OFAtazg6hCbBfGEGkIxgz/3FXmzJEB6sp80volQoKpUfbfhvmDiWgfMNNYIfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260265;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:User-Agent:
	 MIME-Version:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=0KdWkCKAHsD3Jl/E3pZcCs2kzKY7jSd1JSfefKm0MX4=;
	b=q6wCmvqmjz+hCUDITEV5IbVTp/Wwaz8sstWA8ml1bJmdQDh0sJJYDtYE+bajoD1zy5BC
	 y5fgrbRRGrD92UWicyby5QXd0RlOg1L3V5js4Eus96G4aiYi2b68ct8lGsIJgFma8OAYe
	 5sHwX1jjn8srJlHsD3MvOXl47WsSkWpiA7mT0PVP12bIWAOFHN1fS2KuWl6CBwKcyFo+f
	 1QUdJzkL6Ms8iBGAc5P34vqYgalbdmYVKByhMBiqu3B4uo5VMiHTUh+pw3F08SzSXde+d
	 w5oTH/WrA67E+tuAJCCO+OsMo9iS03g/pUAbusWXutZGIOg1OImpMPM/WCuJI5RvUxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MA0kpPGJ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8BD606A680
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B8BD606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MA0kpPGJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797260263;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=0KdWkCKAHsD3Jl/E3pZcCs2kzKY7jSd1JSfefKm0MX4=;
	b=MA0kpPGJI9UsmjcFU5urPw4i4JOEVunpCrMZ0L+o7CR2xaGagZr7iDg8rLfVO3No8i5xmt
	kH5fNelsecBXzaLtSTZqNEH8tc0bfAmUSinmkx9+X0K0WuXA/M5ew5c6Grmw8Qo8fOV7Fj
	5mMmvEuEdZx+wmsAU5z06gJOWfM3j5Y=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-453-FN7GsJ7ZMOy8Le0055ryTA-1; Mon, 14 Dec 2026 14:57:39 +0000
X-MC-Unique: FN7GsJ7ZMOy8Le0055ryTA-1
X-Mimecast-MFC-AGG-ID: FN7GsJ7ZMOy8Le0055ryTA_1797260258
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4a589b28bddso1819846f8f.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:57:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260258; x=1797865058;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0KdWkCKAHsD3Jl/E3pZcCs2kzKY7jSd1JSfefKm0MX4=;
        b=ZnvKX9C7zdciAdy5IuEAV2zNGHIh04a+QXlWPk0EPZS9rvavmg1nr5oO2Z8m0RcCqB
         mzUHtaZs3xQoq2yIZKEyg9st6OKiGVCUQQh6buj1iVDJ41hNMhuHGQYJGSI2nKKkR7tK
         bWIDe/8E8SWv7wmcYvFT338BrSEYdD1iqVATCsNODx5xlZNQ0FwDHRF35CJgNxNc5rhk
         OnyhFouHmtRr00BiOgwbODswhpZm/IDJ2ehKwso8SdXkZ3ISLHdnsEZYp2LfRIFJyy5S
         qrPjx9ZRrERTqVdAADjdxM7mI2F0AhD1VcRfRfRkLoT1GXYi3pWNNd1P6/OHqFnfhQfg
         SkCQ==
X-Gm-Message-State: AB4q+uGn/7wU3azm622HsBg+IgaGSG0eJw/reksxFkxxQkdCAMtMhypf
	ntuh65pLo7ibb8TeRz0MHQSweRLEjI7UsKpRMIb6LSN4UCT+SzDDOss79LHyWx6dS/IlQyBpHJK
	yK0SYCcqYcqyH/1xl92DeolQwnWq5JkN2yID3f/lsX+eIsz6oYdJOiGkV7EROrc2XJcMELDA3sw
	==
X-Gm-Gg: AZFdTZfY6bdBvdL5WqC72M3idu/uXal2hYbRil4WlhMTVNF8rS7xsW0YoHrlv/kYzJx
	qH8tzPNQVheVfRGwhPw4mkg89+lKwttz2Q71WSGPOUCP+ElutKZA22hmK90MKJV11RPeG9hXFYO
	4hQqvrbTqoJdBfvIbq7hZOY+OKSt9wgjRHgqAoFAsRoXY/E5IfJfvD6FYEaX+Is5vrgF0LOeg7t
	r8l3X+5VNVWfJIOAQsANKDrSOJU5F7lYJs/oGO7la8yQ3NNAwrXPnqm2tx8S49emmfo15cLBiDF
	QdHBMo5ED6lfpq2FaxbfYBgsudItuyT/na4YgKd+WyQJHf4i1hJdtQWF6j1Lv4pPwLsiZNdXM9Z
	Rcx76aBpm3TKpAbnnvqoVJ3v1qryVk73bsj8BO4XEdTKFZRR+sPgdUc0yRI5IgQI1qflm0Asnop
	1L
X-Received: by 2002:a05:6000:2c13:b0:4b7:7db4:2cd8 with SMTP id ffacd0b85a97d-4e5587fc6cbmr10794527f8f.35.1797260258130;
        Mon, 14 Dec 2026 06:57:38 -0800 (PST)
X-Received: by 2002:a05:6000:2c13:b0:4b7:7db4:2cd8 with SMTP id ffacd0b85a97d-4e5587fc6cbmr10794480f8f.35.1797260257699;
        Mon, 14 Dec 2026 06:57:37 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.133.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209221sm9829058f8f.13.2026.12.14.06.57.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:57:37 -0800 (PST)
Message-ID: <40dd2275548480b8ee969c0d40c0f0cf798e0e33.camel@redhat.com>
Subject: Re: [PATCH v2 3/6] rv: Show the mixed enable state of containers
From: Gabriele Monaco <gmonaco@redhat.com>
To: Wei Li <liwei1412@hotmail.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Jonathan Corbet
	 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
	 <rdunlap@infradead.org>, Masami Hiramatsu <mhiramat@kernel.org>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	liwei391@huawei.com
Date: Mon, 14 Dec 2026 15:57:35 +0100
In-Reply-To: <CY8PR19MB700992057F5C198A2C2DCD4CB7502@CY8PR19MB7009.namprd19.prod.outlook.com>
References: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
	 <CY8PR19MB700992057F5C198A2C2DCD4CB7502@CY8PR19MB7009.namprd19.prod.outlook.com>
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
X-Mimecast-MFC-PROC-ID: csdd5bz8PYByV7TFSaYtVbXxkfm7qANp2h_GykTCHVY_1797260258
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 2026-12-14 at 10:49 +0800, Wei Li wrote:
> From: Wei Li <liwei391@huawei.com>
>=20
> The enable file of a container reports 0 or 1 only currently. A
> partially enabled container is indistinguishable from a fully enabled
> one. Tracefs draws this distinction with the "X" value in
> system_enable_read().
>=20
> Turn the enabled field into enum rv_monitor_state.=C2=A0 Refresh the
> container state when a nested monitor is enabled or disabled.
>=20
> Signed-off-by: Wei Li <liwei391@huawei.com>
> ---
> =C2=A0include/linux/rv.h=C2=A0=C2=A0 | 12 ++++++++-
> =C2=A0kernel/trace/rv/rv.c | 59 +++++++++++++++++++++++++++++++++++------=
---
> =C2=A02 files changed, 59 insertions(+), 12 deletions(-)
>=20
> diff --git a/include/linux/rv.h b/include/linux/rv.h
> index 541ba404926a..37ca94d3c4a4 100644
> --- a/include/linux/rv.h
> +++ b/include/linux/rv.h
> @@ -136,10 +136,20 @@ struct rv_reactor {
> =C2=A0};
> =C2=A0#endif
> =C2=A0
> +/*
> + * Monitor state. A plain monitor is either disabled or enabled. A conta=
iner
> + * monitor tracks its children, may be mixed if only some are.

A bit clearer: "may be mixed if they have different states"

> + */
> +enum rv_monitor_state {
> +=09RV_MON_DISABLED=09=09=3D 0,
> +=09RV_MON_ENABLED=09=09=3D 1,
> +=09RV_MON_MIXED=09=09=3D 2,
> +};
> +

This is a matter of preference, but technically we don't even need to defin=
e the
values here. The compiler will assign 0,1,2 nonetheless.
I'd say, not giving explicit values might prevent the next developer (/coug=
h/,
agent) from using straight numbers.

The standard mandates the first element (disabled) is 0, but if you want to=
 be
pedantic, you can keep that one initialised to 0 since we are still using i=
t as
a boolean in some places.
(Or change these places to check for enabled !=3D DISABLED)

> =C2=A0struct rv_monitor {
> =C2=A0=09const char=09=09*name;
> =C2=A0=09const char=09=09*description;
> -=09bool=09=09=09enabled;
> +=09enum rv_monitor_state=09enabled;
> =C2=A0=09int=09=09=09(*enable)(void);
> =C2=A0=09void=09=09=09(*disable)(void);
> =C2=A0=09void=09=09=09(*reset)(void);
> diff --git a/kernel/trace/rv/rv.c b/kernel/trace/rv/rv.c
> index 4e689d4590ae..0cb786aa2961 100644
> --- a/kernel/trace/rv/rv.c
> +++ b/kernel/trace/rv/rv.c
> @@ -235,12 +235,16 @@ bool rv_is_container_monitor(struct rv_monitor *mon=
)
> =C2=A0static ssize_t monitor_enable_read_data(struct file *filp, char __u=
ser
> *user_buf, size_t count,
> =C2=A0=09=09=09=09=09loff_t *ppos)
> =C2=A0{
> +=09const char set_to_char[3] =3D {[RV_MON_DISABLED] =3D '0',
> [RV_MON_ENABLED] =3D '1',
> +=09=09[RV_MON_MIXED] =3D 'X'};

You don't need to specify the 3.
Also, if you run this through clang_formatter you get a nicer:

=09const char set_to_char[] =3D { [RV_MON_DISABLED] =3D '0',
=09=09=09=09     [RV_MON_ENABLED] =3D '1',
=09=09=09=09     [RV_MON_MIXED] =3D 'X' };


> =C2=A0=09struct rv_monitor *mon =3D filp->private_data;
> -=09const char *buff;
> +=09char buff[2];
> =C2=A0
> -=09buff =3D mon->enabled ? "1\n" : "0\n";
> +=09guard(mutex)(&rv_interface_lock);

Sashiko pointed this out too, there's no need to hold the lock after readin=
g
mon->enabled.

Even if there's a racing change, holding the lock longer doesn't really mak=
e the
value more meaningful to userspace.

Thanks,
Gabriele

> +=09buff[0] =3D set_to_char[mon->enabled];
> +=09buff[1] =3D '\n';
> =C2=A0
> -=09return simple_read_from_buffer(user_buf, count, ppos, buff,
> strlen(buff)+1);
> +=09return simple_read_from_buffer(user_buf, count, ppos, buff,
> sizeof(buff));
> =C2=A0}
> =C2=A0
> =C2=A0/*
> @@ -251,7 +255,7 @@ static int __rv_disable_monitor(struct rv_monitor *mo=
n,
> bool sync)
> =C2=A0=09lockdep_assert_held(&rv_interface_lock);
> =C2=A0
> =C2=A0=09if (mon->enabled) {
> -=09=09mon->enabled =3D 0;
> +=09=09mon->enabled =3D RV_MON_DISABLED;
> =C2=A0=09=09if (mon->disable)
> =C2=A0=09=09=09mon->disable();
> =C2=A0
> @@ -269,10 +273,22 @@ static int __rv_disable_monitor(struct rv_monitor *=
mon,
> bool sync)
> =C2=A0
> =C2=A0static void rv_disable_single(struct rv_monitor *mon)
> =C2=A0{
> +=09struct rv_monitor *cntr =3D mon->parent;
> +=09struct rv_monitor *p =3D cntr;
> +
> =C2=A0=09__rv_disable_monitor(mon, true);
> +=09if (!cntr)
> +=09=09return;
> +=09cntr->enabled =3D RV_MON_DISABLED;
> +=09list_for_each_entry_continue(p, &rv_monitors_list, list) {
> +=09=09if (p->parent !=3D cntr)
> +=09=09=09break;
> +=09=09if (p->enabled)
> +=09=09=09cntr->enabled =3D RV_MON_MIXED;
> +=09}
> =C2=A0}
> =C2=A0
> -static int rv_enable_single(struct rv_monitor *mon)
> +static int __rv_enable_monitor(struct rv_monitor *mon)
> =C2=A0{
> =C2=A0=09int retval;
> =C2=A0
> @@ -284,7 +300,28 @@ static int rv_enable_single(struct rv_monitor *mon)
> =C2=A0=09retval =3D mon->enable();
> =C2=A0
> =C2=A0=09if (!retval)
> -=09=09mon->enabled =3D 1;
> +=09=09mon->enabled =3D RV_MON_ENABLED;
> +
> +=09return retval;
> +}
> +
> +static int rv_enable_single(struct rv_monitor *mon)
> +{
> +=09struct rv_monitor *cntr =3D mon->parent;
> +=09struct rv_monitor *p =3D cntr;
> +=09int retval;
> +
> +=09retval =3D __rv_enable_monitor(mon);
> +
> +=09if (!retval && cntr) {
> +=09=09cntr->enabled =3D RV_MON_ENABLED;
> +=09=09list_for_each_entry_continue(p, &rv_monitors_list, list) {
> +=09=09=09if (p->parent !=3D cntr)
> +=09=09=09=09break;
> +=09=09=09if (!p->enabled)
> +=09=09=09=09cntr->enabled =3D RV_MON_MIXED;
> +=09=09}
> +=09}
> =C2=A0
> =C2=A0=09return retval;
> =C2=A0}
> @@ -297,7 +334,7 @@ static int rv_update_single(struct rv_monitor *mon,
> rvmon_update_fn_t update, vo
> =C2=A0=09enabled =3D __rv_disable_monitor(mon, true);
> =C2=A0=09update(mon, data);
> =C2=A0=09if (enabled)
> -=09=09retval =3D rv_enable_single(mon);
> +=09=09retval =3D __rv_enable_monitor(mon);
> =C2=A0
> =C2=A0=09return retval;
> =C2=A0}
> @@ -314,7 +351,7 @@ static void rv_disable_container(struct rv_monitor *m=
on)
> =C2=A0=09}
> =C2=A0=09if (enabled)
> =C2=A0=09=09tracepoint_synchronize_unregister();
> -=09mon->enabled =3D 0;
> +=09mon->enabled =3D RV_MON_DISABLED;
> =C2=A0}
> =C2=A0
> =C2=A0static int rv_enable_container(struct rv_monitor *mon)
> @@ -325,12 +362,12 @@ static int rv_enable_container(struct rv_monitor *m=
on)
> =C2=A0=09list_for_each_entry_continue(p, &rv_monitors_list, list) {
> =C2=A0=09=09if (retval || p->parent !=3D mon)
> =C2=A0=09=09=09break;
> -=09=09retval =3D rv_enable_single(p);
> +=09=09retval =3D __rv_enable_monitor(p);
> =C2=A0=09}
> =C2=A0=09if (retval)
> =C2=A0=09=09rv_disable_container(mon);
> =C2=A0=09else
> -=09=09mon->enabled =3D 1;
> +=09=09mon->enabled =3D RV_MON_ENABLED;
> =C2=A0=09return retval;
> =C2=A0}
> =C2=A0
> @@ -533,7 +570,7 @@ static void *enabled_monitors_next(struct seq_file *m=
,
> void *p, loff_t *pos)
> =C2=A0=09(*pos)++;
> =C2=A0
> =C2=A0=09list_for_each_entry_continue(mon, &rv_monitors_list, list) {
> -=09=09if (mon->enabled)
> +=09=09if (mon->enabled =3D=3D RV_MON_ENABLED)
> =C2=A0=09=09=09return &mon->list;
> =C2=A0=09}
> =C2=A0
