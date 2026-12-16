Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417211;
	b=j8JNzLj6i/rZaWAR/QstL+5rAJ6vBJ+Wv9V2lHDriI9DJnFQJrnlG7GOOE8o7s9Hs9dq
	 08RtG2qjzgN69B8wJ9MJDDA0zks0DSgF5YnueWuR58gJUHjDsNamRiU5anN9mNeOsQdAH
	 6X8O22J5+ROflpAWYmLZiHgXCeFZgv730JRQRokqajhB5F95OuUzSjGj9tSU8rstD5Q0c
	 MYMAJgEukwmGZpAU/3ZEzpDT46QlxQwALmL5z1hs7lBWTrCQtZkys1li7j1XpeMaPg45k
	 85WNFAB2qsJAtg4qhJewX+1hGWH1wR77GN5glRzYunx3zBnO0E+8Cvcn+W6uLm6dYQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417211;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Transfer-Encoding;
	bh=Znl3DzZ//URBCFvwqmI2qRzPdrhD0CAeyB8GoYJlhqw=;
	b=woVB9ulYb7IAWWsy5toiUMjh0X3PHnYgIbnOXk6Pdml9Gh2P6DB5Vkm0wZGycpFcdSaq
	 gU6pBSLCgLmolh2Qoob8M8pPQz8nw+JHfqahmaUFUoP8Dt1wULY/hjO0EcBvMm0AJNa7l
	 5XJmawUov5fWskwU0DKwzAmN7ClzOh7BOEHc48TWUdnlmrOm7hBhI4n8omyHdfhPlogXI
	 z3f+JAzGse2UeGETkcec6mrqB/X37mkw52pQl36WvIQP3GFb3o0TAKvTWwMQP8tCyN5lG
	 LuOiRu263d4bT/pFJ+xmVLaRWUwN4+bMq/NF4vOe7uw3FtvXbRo4FrIGeBOUK/SXpyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ma0Hz6dJ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB9A8606A31F
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB9A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ma0Hz6dJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797417209;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Znl3DzZ//URBCFvwqmI2qRzPdrhD0CAeyB8GoYJlhqw=;
	b=Ma0Hz6dJV5idUvxZRN7I0cb7xOh8GTwG7N7qzSNxzwduCjEslCF+AbtYIPYDUuiRo7vj7/
	foB5rJQr10LfD6Kfmvph61CHS5FhFCS4xDNG9JLpya56V+bfApEaifbjVcWyW3fPB9gfPh
	bvRIHy7zAHTZhRhrx7MrfqY7I1Zyxgc=
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com
 [209.85.221.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-55-hMXOePpYMbexQPck0WoRqA-1; Wed, 16 Dec 2026 10:33:28 +0000
X-MC-Unique: hMXOePpYMbexQPck0WoRqA-1
X-Mimecast-MFC-AGG-ID: hMXOePpYMbexQPck0WoRqA_1797417207
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f0231ec44cso246051e0c.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:33:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417207; x=1798022007;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Znl3DzZ//URBCFvwqmI2qRzPdrhD0CAeyB8GoYJlhqw=;
        b=0KRcLnp3yU3PAM3g83xJ/I4s1r1PF4iHcwRZJOlvYUFZT5r7iauSBCYsyaKrrE41Xn
         0gOT88QEprwW6V2Q9aS4/3iRCjNgkUNaxxXCviTaUXF3jHH469EtnnDwgvC3t1mJSx+P
         YMieu0IHjB2kqyXzkPmKF13uZEPvH1LAcO0xykYtt+8zVPcXGs9r8rIJoy2//HCS+/Si
         jwNxlXCoEnpOin1Qd9HLd48Ra/4S0zi+xKcBSdo6d8+FGKDd76SqoujVMX7rim37Hs8J
         ZqHe3c2PyurGug86hdQSpr0iYTKs8Qdq+wFRBtN/IuTVijpXmQOSm/u65Tq8P5MS4YRo
         AayQ==
X-Gm-Message-State: AB4q+uGwb5ZN7WuAlpEOoeYaM3YEmgEQXgbVhbhXZ5M39iuulY8DTn6s
	uksz3wWGCrjDJ8VoAj7IU1TloFbBvmaUxkV2ZR9bhW22Ky5femmXUm67avbKA2TxNWym3uC1vKZ
	pNFUyXNziFusPUsz9nvQY/RsdFIFqBvqCTPgXS+HB5Qiush20jX7lATjdeI6GkkdofNv6tbvYzV
	iL6qeHXtC/E/FAVdLSpi7/HQ5qiVLgDttbokTNqRvybhfIvw2L4gOpQcQTWKP5aA==
X-Gm-Gg: AZFdTZd5GuAz5DjYDhMNYi/gscvvrbUMVqT3m/vceHx+cSypBYvP4FHp25DE5H17rt3
	EH1DrIPc/rxas1vl74MOINwqdZpNoL2qkKyVwLB204YiEBjfOfCvyNlC+wbPTUtZR08dzW/ms70
	Drv/HFT2iabYW83u1WRgatcduyeBoOs+pN8T/f8Z/Q/hRaeJCOxjQZYUMp1O7JDtcIyzPfZw==
X-Received: by 2002:a05:6102:3e94:b0:7cc:25bc:3b20 with SMTP id ada2fe7eead31-7dbd02f20bfmr1049982137.7.1797417207266;
        Wed, 16 Dec 2026 02:33:27 -0800 (PST)
X-Received: by 2002:a05:6102:3e94:b0:7cc:25bc:3b20 with SMTP id
 ada2fe7eead31-7dbd02f20bfmr1049979137.7.1797417206695; Wed, 16 Dec 2026
 02:33:26 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213184928.619969-1-ahajkova@redhat.com> <20261214092433.06a6cf0e@gandalf.local.home>
In-Reply-To: <20261214092433.06a6cf0e@gandalf.local.home>
From: Alexandra Petlanova Hajkova <ahajkova@redhat.com>
Date: Wed, 16 Dec 2026 11:33:15 +0100
X-Gm-Features: Aa3M54qe1cCFl_lmGqOi1T571-EdK_XX6XYhWfMQ8kgKM6NAH0_YxDvYgozT28Y
Message-ID: <CAJVr-EOudcBqjOiBg+QRoiJdMXp2HnwW=vNQUyZzqSue5rd+VQ@mail.gmail.com>
Subject: Re: [RFC PATCH] tools/tracing: Add ftrace-next GDB command
To: linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: KiMS31tCqy3YaLqrsrecNUEWJQe5ErXYu3Q_SiGDp4k_1797417207
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Steven,

On Mon, Dec 14, 2026 at 3:24=E2=80=AFPM Steven Rostedt <rostedt@goodmis.org=
> wrote:
>
> On Sun, 13 Dec 2026 19:49:20 +0100
> Alexandra H=C3=A1jkov=C3=A1 <ahajkova@redhat.com> wrote:
>
> > When debugging a userspace program in GDB, a failed system call shows
> > an error but leaves its kernel execution path out of view.
> >
> > Add ftrace-next, a GDB Python command that uses the function_graph
>
> Hmm "ftrace-next" is an unfortunate name as it is the same name as the
> branch we use for the ftrace "linux-next" tree. Well, it's
> "ftrace/for-next" but still very similar.
>
> The name of the command is not really an issue, but it shouldn't be the
> name of the director (more below).


I wasn't aware of the branch name when I started working on this command.
I have no problem changing both the directory and the command name. How
about ftrace-syscall?
>
>
> > tracer to record kernel execution for the selected thread during
> > GDB's next command. Report system call return values and call paths
> > with matching negative returns.
>
> Hmm, you normally run gdb as root?  This feature is only available for
> those with access to the tracefs file system, which is fo privileged user=
s.


 I don=E2=80=99t normally run GDB as root. The command=E2=80=99s help docum=
ents
remounting tracefs with the user=E2=80=99s UID so GDB can run as a normal
user. I realize this isn=E2=80=99t ideal either, since it grants that user
broad tracing access. Would you recommend a different approach to
permission setup?
>
>
> > I'm proposing an experimental GDB Python command called ftrace-next.
> > GDB does not accept scripts integrating external tools into its reposit=
ory,
> > so I'm looking for a suitable home within the tracing tools.
>
> Are you familiar with the C libraries libtracefs and friends?
>
>   https://www.trace-cmd.org/Documentation/libtracefs/
>
> We could add a feature for gdb there too. Does it have to be a python scr=
ipt?
>
> I would also be open for python hooks to libtracefs as well.


I haven=E2=80=99t used libtracefs before. I chose Python because it=E2=80=
=99s a
natural choice for custom GDB commands. The tracing part doesn=E2=80=99t ha=
ve
to be implemented in Python. I=E2=80=99d be happy to explore Python hooks t=
o
libtracefs and submit my command there.


> > +def trace_next(instance):
> > +    tracing_on =3D instance / "tracing_on"
> > +
> > +    try:
> > +        tracing_on.write_text("1\n")
> > +        gdb.execute("next")
> > +    finally:
> > +        tracing_on.write_text("0\n")
> > +
> > +    return (instance / "trace").read_text()
>
> Parsing the trace file is not recommended. We don't want to add an API to
> the output of the trace. It does change with updates.
>
> Also, "trace_pipe" is made for reading and consuming the data as the
> "trace" file is an iterator and it's also not reliable while the trace is=
 running.
>
> Regardless, you really want to read the raw data from one of the:
>
>   per_cpu/cpuX/trace_pipe_raw
>
> files. libtracefs helps (using libtraceevent) to parse the raw data. This
> is the most reliable ABI to the tracing data.
>
> If it has to be python, we should create a python equivalent to read this
> too.


Thank you for the explanation. I'm going to explore reading the raw
events through libtracefs and libtraceevent, using the Python bindings
to keep the GDB integration in Python.
>
>
> Interesting project none the less.
>
> Cheers,
>
> -- Steve


Thank you for your feedback,
Alexandra
