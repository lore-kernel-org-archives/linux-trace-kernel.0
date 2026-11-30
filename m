Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796075714;
	b=Nwv6XrTxKKvxVZVP8Nx1xIeL2abSMyFqnOLvqV6jMW+FjZCeaY3GkapU+fGOzTjLyQMG
	 jCvgPduH7VKVl++tGqO8qlvZ1WfOtIDOy0Pqs8JsaDywgUGHCLoTLV/kS8GDf4MazrILT
	 Dfrh6AZf/QoDIXU0gZyh+E2bvsPUXn4s8P0wlbbKHlT9QYNmusXgmommjO0y9imupgDk4
	 hZWh08p4PvsGNACFyQGlIWo3YU+MPLQQsC7qKtZ3YKvyjossDLRKCKJSE9O5eSDgbIalm
	 AjX3zNFK9frUhXa3686woyMs2hhxUpl29OflE7LUNRWpitP/OeKimxOoAhsFpDOMwjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7H1l9Ur9yb8FbfwAisAFiJPTTvDUV5it0YPsRHJlvFs=;
	b=W9zhb6c7uHjWLDVJ2H/P0PXJZbW7bfHq5Z9uKOJfx7Cw/psw9lN6205Ei/XABr7ku8z2
	 th/axGssNf2JyZV+9Hjnh0+LfrF2TBlQmH4HqcJQqtKlqQmAkWXpGlTakW5U6RxWuwYXN
	 yWYNXvcGigrMB9FX7apmnWOo0/TK5Ze3uH9qVWNNCOJomTtJFouUndbExmy6y7PIWch33
	 FpugYYY1fvJblNoHLdLpAJGaEGxfgOubufGnf3sTjk5NiMIncrrgQuOxOwVf1Oa0XMdfA
	 b2XYos8RrhXbSuFnWUErS4TQFYqkjAdQ51SwlPWEiCb+enVofovvpf7M3wuakW1OPjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h1/qFG6b";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9631E606A333
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9631E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1/qFG6b
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-863bc454a85so766954a34.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:55:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796075712; cv=none;
        d=google.com; s=arc-20260327;
        b=avZclfTslD7BObunoKsmOUwUGs9ornNciyEZh1i1d/Yt+nUvCh4jtB8lHuXJ00MjP8
         j8OG/YwmsrBWbhTNtHFGUaS4w50DVcx3gaTswaHn1OD2jKAxZDKB0deM39WILY9AVV/I
         A1Hk1q1wcnjTDVE+SwPwAo3HIk+LPqrLS+wFUSgwxE2KGVWsoEvp4Bqzv+413c9mGm6L
         j94hozvjRrpEnxYNcfvgAnmKSAayodMG/oPNxcBgDnqDb4F6pRjWjzIYqsJnYxR0Tp87
         /ri4Q6BP9zYNKtc0MNqyQ4ZX5WoGUl/68LKMY2MxfcvIGOEje0V+t11t38QssCQVI13H
         FFHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7H1l9Ur9yb8FbfwAisAFiJPTTvDUV5it0YPsRHJlvFs=;
        fh=Bkb5oMod5V/AZPANpUa5Mmc/dVSFKlj642QyCtksmMU=;
        b=BLUnrG7bBg6Whjg53thKBBfU32Bu/eJ5pjAr1ZIuaZO5xaRVfR16eSdsqkB726MJcK
         SNhawSvboPbrQ7s6JW+ERr0+YM4XRU43P6ez7OcF5zk3Wg7bdB+XI+MNOFjQdb5HjEhC
         yBySZDPU9Pg95HpmK/+qHUS3NffdF31SFXj1yW8JOjgKksXSmaDRtQfuwh350MrZ/aIY
         043gNYCA5QBU/gZSBuzFdMU5DlVPvNfP6esz9Rtz6Euy8zplEnjKhtS7b8f5iUUccAdt
         qfjtJsF2JF2DsvaX3o+/C7AsUb81D8XogMipD/2EUNzxzOmcvfauQ/q5oqWF5HpO10LJ
         zagg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796075712; x=1796680512; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7H1l9Ur9yb8FbfwAisAFiJPTTvDUV5it0YPsRHJlvFs=;
        b=h1/qFG6bhScv8eza5Hty4qjj6Nmn0GE8KhxxGPYj8P0r47b2q7HC+OWqHhX8yvr3jQ
         sQDShMM2qQfUVA2eLGZChpl4LG0ijJLnVYlaTBt/iFPq3vJwVqF6KRTpv1sZIuiAPRw5
         XWNm99mBaNp9oGZGicyZyPMLgveigAa3g6KdTy2N2AmWEK8Kdi7a6x2TMSh70us+t+Yu
         RAi4T8fW9Oln6659nODlkjA25S5+93hJI9lHdTlt9AInACxUmb5Vsin5ggrU3NDqe/IC
         xzI8KvTVFrHn/MGAU+lwrvYNdLxrHM5xXu9/Zu0xIxAK56zDABfvN3cQ2F4hO/DbRMsp
         xFsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075712; x=1796680512;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7H1l9Ur9yb8FbfwAisAFiJPTTvDUV5it0YPsRHJlvFs=;
        b=toBbrULQ9zhI24ifDwps43LBV7fu2kuzWvXZnzAga+0uvSVgmh6UfoPYhClwr7g4XI
         dp394b1CaHM8Qd4cfGvS0wNVePZNUq8m7J/ZM66+YGKwWcSVyGNvB0W7FOijeTz7NKTE
         j3LAZftMRrZ0LUhLdNvwnjlMpWziIKS57D7iXT5IAwY5nXIJMV3kK0Of2YkbGnmKvQr3
         tfdIuW8a2t4nteRSsCJ1waNCuqZCU9fD3JD3zsPfx4v6Yv5l7X1raTcqbYvW16w084D6
         4VgR9P1Z9YeZrVOY5Rk0rtBTIzFglWhodaxXQCb6KMY447GSFROKuIpUEcuP5TosMsOm
         lBBQ==
X-Forwarded-Encrypted: i=1; AL+hErEFH/jm128XgGtI1Z5hhBzmGD1HQN2pIeLPSfI4DCqo1MJjPR/hIhcYChdS98/6RivOR1OESn9xC6oYFkzBWiuQlrI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dXLS9hhmTerl4gTK5nOIbhs73lsetwffwc+LYqfpLRj8ANnKO
	NDqtuNkLAV4pa26V39vzBdv06okwIUyBzneAXEjcUvaR6as8mfhU9hsj65Kj0D7zgRXOZh3Hx3n
	IJcsWTDxCtqqdeG6GMjsANzbUysE4l5w=
X-Gm-Gg: AZFdTZepL5R1p4lU7QIjzLIgyTbHzSug7b8Q43Nm0FJZhtjb2hVC7jNwdXCKiRdN2Fk
	BRnCa38LzEpW6zyAwa/EobUo8AtsO0a9IBRxXelafyLwovn+LLdM/UYDB0rj5XBMSfCRgiN1JGu
	ugtr02uqDi790fOZ80wbzmCOthxACcbnbEdih9+8y+CdQkN57lhTl8+5k74aFNAiBEbqzPKM1BS
	Ggggd1LoJuaXAkyIZdCJeWEVPauRbfiDApUUL1oBSy2wL9oj3D0JDix+iqShsA7qV9mVHAYMoS6
	b54F2aDuMD/X4ImWL0ALFbAY13tKpRTlklO75LdoHX5OPV23B/aws7VjjTZCWp+0FY0Pf/6ou8p
	QOHtDdIzYWSgySsNA7T0SWHp4fI3vHDjKgbPcFstQ9zfbOQaQvB2k6HLBWjR24Xo3NQ9YDxPxk4
	NseVj8oLLJZuW3GWZiRMXo/J1oPRzM72fKiTE0pEM4lm25jq4xbP3k
X-Received: by 2002:a05:6820:1c81:b0:71a:df0d:ea2b with SMTP id
 006d021491bc7-71b395fe3b0mr28792152eaf.83.1796075712562; Mon, 30 Nov 2026
 13:55:12 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116154852.7765-1-obabitemitope765@gmail.com> <20261130160839.7a07359f@gandalf.local.home>
In-Reply-To: <20261130160839.7a07359f@gandalf.local.home>
From: Temitope Obabi <obabitemitope765@gmail.com>
Date: Mon, 30 Nov 2026 23:55:00 +0200
X-Gm-Features: Aa3M54qSMzklHdh-B8G6lx6S3fx3Ur73b7FTfY2wqkNwzY9cJIy0xRRrTJXzqXI
Message-ID: <CALUk5xaJbyEup2WU00NhK+JNLUOUaDCrymdo_z_75QFha+vNeQ@mail.gmail.com>
Subject: Re: [PATCH] cachefiles: Remove unused cachefiles_prep_read tracepoint
To: Steven Rostedt <rostedt@goodmis.org>
Cc: mhiramat@kernel.org, mathieu.desnoyers@efficios.com, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, dhowells@redhat.com, 
	brauner@kernel.org, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Steve,

Yes. Commit c990057233d1 removed the call to
trace_cachefiles_prep_read() from the read path, and git grep shows
nothing else calls it now. That is why I used that commit in the Fixes
tag.

Thank you for the review.

Best regards,
Temitope

On Mon, Nov 30, 2026 at 11:08=E2=80=AFPM Steven Rostedt <rostedt@goodmis.or=
g> wrote:
>
> On Mon, 16 Nov 2026 17:48:52 +0200
> Temitope obabi <obabitemitope765@gmail.com> wrote:
>
> > Nothing calls trace_cachefiles_prep_read(), so the tracepoint is
> > unused. Remove it, along with the cachefiles_prepare_read_trace enum
> > and its name table, and the entry in the BPF raw tracepoint null-args
> > table, which exist only for this tracepoint.
> >
> > Fixes: c990057233d1 ("cachefiles: Don't rely on backing fs storage map =
for most use cases")
>
> So the above commit removed the use cases of this code?
>
> If it's not used then it should be removed.
>
> Reviewed-by: Steven Rostedt <rostedt@goodmis.org>
>
> -- Steve
>
>
> > Signed-off-by: Temitope obabi <obabitemitope765@gmail.com>
> > ---
> >  include/trace/events/cachefiles.h | 64 -------------------------------
> >  kernel/bpf/btf.c                  |  1 -
> >  2 files changed, 65 deletions(-)
> >
> > diff --git a/include/trace/events/cachefiles.h b/include/trace/events/c=
achefiles.h
> > index a19233e8ae78..8380a4156c4e 100644
> > --- a/include/trace/events/cachefiles.h
> > +++ b/include/trace/events/cachefiles.h
> > @@ -72,17 +72,6 @@ enum cachefiles_trunc_trace {
> >       cachefiles_trunc_zap,
> >  };
> >
> > -enum cachefiles_prepare_read_trace {
> > -     cachefiles_trace_read_after_eof,
> > -     cachefiles_trace_read_found_hole,
> > -     cachefiles_trace_read_found_part,
> > -     cachefiles_trace_read_have_data,
> > -     cachefiles_trace_read_no_data,
> > -     cachefiles_trace_read_no_file,
> > -     cachefiles_trace_read_seek_error,
> > -     cachefiles_trace_read_seek_nxio,
> > -};
> > -
> >  enum cachefiles_error_trace {
> >       cachefiles_trace_alignment_error,
> >       cachefiles_trace_create_nospace,
> > @@ -163,16 +152,6 @@ enum cachefiles_error_trace {
> >       EM(cachefiles_trunc_shrink,             "SHRINK")               \
> >       E_(cachefiles_trunc_zap,                "ZAP   ")
> >
> > -#define cachefiles_prepare_read_traces                                =
       \
> > -     EM(cachefiles_trace_read_after_eof,     "after-eof ")           \
> > -     EM(cachefiles_trace_read_found_hole,    "found-hole")           \
> > -     EM(cachefiles_trace_read_found_part,    "found-part")           \
> > -     EM(cachefiles_trace_read_have_data,     "have-data ")           \
> > -     EM(cachefiles_trace_read_no_data,       "no-data   ")           \
> > -     EM(cachefiles_trace_read_no_file,       "no-file   ")           \
> > -     EM(cachefiles_trace_read_seek_error,    "seek-error")           \
> > -     E_(cachefiles_trace_read_seek_nxio,     "seek-enxio")
> > -
> >  #define cachefiles_error_traces                                       =
       \
> >       EM(cachefiles_trace_alignment_error,    "align")                \
> >       EM(cachefiles_trace_create_nospace,     "create-nospace")       \
> > @@ -210,7 +189,6 @@ cachefiles_obj_kill_traces;
> >  cachefiles_obj_ref_traces;
> >  cachefiles_coherency_traces;
> >  cachefiles_trunc_traces;
> > -cachefiles_prepare_read_traces;
> >  cachefiles_error_traces;
> >
> >  /*
> > @@ -468,48 +446,6 @@ TRACE_EVENT(cachefiles_vol_coherency,
> >                     __entry->ino)
> >           );
> >
> > -TRACE_EVENT(cachefiles_prep_read,
> > -         TP_PROTO(struct cachefiles_object *obj,
> > -                  uoff_t start,
> > -                  size_t len,
> > -                  unsigned short flags,
> > -                  enum netfs_io_source source,
> > -                  enum cachefiles_prepare_read_trace why,
> > -                  ino_t cache_inode, ino_t netfs_inode),
> > -
> > -         TP_ARGS(obj, start, len, flags, source, why, cache_inode, net=
fs_inode),
> > -
> > -         TP_STRUCT__entry(
> > -                 __field(unsigned int,               obj)
> > -                 __field(unsigned short,             flags)
> > -                 __field(enum netfs_io_source,       source)
> > -                 __field(enum cachefiles_prepare_read_trace, why)
> > -                 __field(size_t,                     len)
> > -                 __field(uoff_t,                     start)
> > -                 __field(unsigned int,               netfs_inode)
> > -                 __field(unsigned int,               cache_inode)
> > -                          ),
> > -
> > -         TP_fast_assign(
> > -                 __entry->obj        =3D obj ? obj->debug_id : 0;
> > -                 __entry->flags      =3D flags;
> > -                 __entry->source     =3D source;
> > -                 __entry->why        =3D why;
> > -                 __entry->len        =3D len;
> > -                 __entry->start      =3D start;
> > -                 __entry->netfs_inode =3D netfs_inode;
> > -                 __entry->cache_inode =3D cache_inode;
> > -                        ),
> > -
> > -         TP_printk("o=3D%08x %s %s f=3D%02x s=3D%llx %zx ni=3D%x B=3D%=
x",
> > -                   __entry->obj,
> > -                   __print_symbolic(__entry->source, netfs_sreq_source=
s),
> > -                   __print_symbolic(__entry->why, cachefiles_prepare_r=
ead_traces),
> > -                   __entry->flags,
> > -                   __entry->start, __entry->len,
> > -                   __entry->netfs_inode, __entry->cache_inode)
> > -         );
> > -
> >  TRACE_EVENT(cachefiles_read,
> >           TP_PROTO(struct cachefiles_object *obj,
> >                    struct inode *backer,
> > diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
> > index 538129ed2418..c6403edf97a4 100644
> > --- a/kernel/bpf/btf.c
> > +++ b/kernel/bpf/btf.c
> > @@ -7264,7 +7264,6 @@ static const struct bpf_raw_tp_null_args raw_tp_n=
ull_args[] =3D {
> >       { "cachefiles_lookup", 0x1 | 0x200 },
> >       { "cachefiles_unlink", 0x1 },
> >       { "cachefiles_rename", 0x1 },
> > -     { "cachefiles_prep_read", 0x1 },
> >       { "cachefiles_mark_active", 0x1 },
> >       { "cachefiles_mark_failed", 0x1 },
> >       { "cachefiles_mark_inactive", 0x1 },
>
