Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322103;
	b=OhJZGF37puWVEYygM4C6f5asRSdttYV7+dfnSShx8PxEui34Jth2mONhaVkTtPgiRaR8
	 1W3zR5qtH1po8kSBo6fgBPBGPJJyod2pHM1ZKua6MQBY/OchghrmMiBNQTWOeJfWvmzD8
	 znND0wxMi8T8nrxp4Yif2ZoXNmhZTrOFa/5Sp+pziSMXugWUkOHSkfzb/YltdNHfdGIc8
	 d+TVEku6gFfCHJ0htt70L3VSsTjX6C3r0QNBax3tqUnwHiNA/Q17zWTMbJyDMUT9DrsI2
	 SvffvDXcN2Wnq9HOLwwR9mwdlYHp72pndxeuKRPvOzeYJf7MSB7h2Vlr7cNSymLl7tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322103;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:User-Agent:
	 MIME-Version:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=b8GDwjXe+50AedFvxUEkxWL6kKL6+lwUYW4Dq+kFe/k=;
	b=AoOeFzjvlzdA3sGlpF0QNQd0Dt5wbyfg/MpH8/cwh2jE/FiGpbkMcR7bI3xOnJZFvk+7
	 kg+KeVDQyfpNwODh56OXhkyue7f0Umrxa9Ox7wgNdxJ/2ZfrQrRNECvJD1/rxNXesarlr
	 1yJBFCrQXBLftZu7YX/wm77/YXi/qa7LHg+CmPNU946cJz2QtLKeWPYGY0m4DbWPJEXtT
	 LkVKYzE2jaEgQF/f9sDgKUipgy/idvU801R3VSImuigXx61bOkfqMb6uG73DNB49N205N
	 2WS3l6aJr/GztrZgn9IDHY06gBGu8SX3pBpiqHcD3yBwrD5k1QDtnaxYiwp1nuSGCVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WfJ1Uak3;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92DFE606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92DFE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WfJ1Uak3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797322101;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=b8GDwjXe+50AedFvxUEkxWL6kKL6+lwUYW4Dq+kFe/k=;
	b=WfJ1Uak38t0xTtIShrAQoVv+wbRwRN+NYwe5me70JtpUSE10LgyFvJe9pH8pNRR5DW1oOm
	tDACDKZavQt2qfk/1OJ6Pt6dmQqDfit+M+uFE5dY1k9zJOSfxZ/MQyPYPIYAeVCyvt+Fku
	6cTH0j4MKahUH/jut+LTynx/kTqdeuY=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-478-QxrTMZdsPdSLCRo5SrIapw-1; Tue, 15 Dec 2026 08:08:19 +0000
X-MC-Unique: QxrTMZdsPdSLCRo5SrIapw-1
X-Mimecast-MFC-AGG-ID: QxrTMZdsPdSLCRo5SrIapw_1797322098
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a17741243eso2798835e9.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:08:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322098; x=1797926898;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b8GDwjXe+50AedFvxUEkxWL6kKL6+lwUYW4Dq+kFe/k=;
        b=qslnT//9OLj8UqTDKwa9891SB5TKsH8TeoqvbmaX7ERdomtCDAcVZ6NsZod7jl3Hh8
         IcUsJzeIo4zvUX1B5I3HBDfGvCrVPPaaoYf/aojeADMXdezDGOEWn7XCJFgAlq8Ft4xX
         ERWe1tIyFNjDflJWgSoR/oQN0lBK2lnmbQO8CUa7CmQS4Oj/eRg1whwQZxqRq4yrf2OU
         vI8zRoeg31O6GELEZ6KVHF6Bv9VtlWIYiH5G9Henoq/PJcEgkk9CpQsPUGPFKue7GJZb
         4fLk4aCnCvT1DMa1NMCWYGWlVX6S0XyAW43ufZqgzqqlf6s92hRvZFw6zeKSopm6JXPi
         ey2Q==
X-Gm-Message-State: APuU4Z8Rt11eZcaf9iXExIDG1AX5c/dP8FyNQprl4XXNNgRfJmsqkrK4
	M00CNZNCJtpVVNqS0kRj4Jg9Kd+3fEHxhInKUzqtkiwH0zGaSFdRyu/PwQkbk8gjiHXeAWhccJk
	Uhhxyc+y4zTYMpUbIbJ2aEhMDNvFuc0lQBIzqPgllKBjPw1dqYMhkOQnFPyMN4SuUACfb06dzrw
	==
X-Gm-Gg: AZFdTZe1kvlHtZRUl0Y/wPqY8mN5PJGX++eNPzfK0jC2SUkIr3MSGpqlIYRUk8WXvh+
	9pC71YLjvdraQIQcmREYYrn7SRNkU0Y8G6HGLzZJtzXTED0mBTyM7rnipMJPWTYJwsIn/eyzjz8
	+DVvjvCmY3tLlQAHee7X6wigMhqX9Lrnf+avW5RwCHk5pVix8FLj26RyMFZiZ6v2fPcqHZQIQVg
	VFfxj5gzSWgqFivgQ+FYpvaqX+XKDQha2zmkLIixQVGmeurVwyGaBC50VZqom5ivb1bMw8+w6eo
	AZdL94wmGpsuvXW3mBfFek7amhBQNDI68g2owCV7FRfhm4p9kTBtMKP8OFEu49lBQ1JD4iw4UqV
	HIYdyjw1uOme+CTChza1AihdauyK7t7HjmJDsZEo+2o2cw4vT9QjVvIOcPBb7c0teQ/9DR7A36V
	ID
X-Received: by 2002:a05:600c:3f0b:b0:4bd:8aea:160d with SMTP id 5b1f17b1804b1-4bd8aea1633mr27639205e9.4.1797322098265;
        Tue, 15 Dec 2026 00:08:18 -0800 (PST)
X-Received: by 2002:a05:600c:3f0b:b0:4bd:8aea:160d with SMTP id 5b1f17b1804b1-4bd8aea1633mr27638715e9.4.1797322097791;
        Tue, 15 Dec 2026 00:08:17 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.133.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd030cesm36528265e9.0.2026.12.15.00.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:08:17 -0800 (PST)
Message-ID: <9726d5917977df7544654d84d6882b01eaff3749.camel@redhat.com>
Subject: Re: [PATCH v2 5/6] tools/rv: Parse the mixed enable state of
 containers
From: Gabriele Monaco <gmonaco@redhat.com>
To: Wei Li <liwei1412@hotmail.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Jonathan Corbet
	 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
	 <rdunlap@infradead.org>, Masami Hiramatsu <mhiramat@kernel.org>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	liwei391@huawei.com
Date: Tue, 15 Dec 2026 09:08:15 +0100
In-Reply-To: <CY8PR19MB7009CD286453BD7F1660DAA1B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
References: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
	 <CY8PR19MB7009CD286453BD7F1660DAA1B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
Autocrypt: addr=gmonaco@redhat.com; prefer-encrypt=mutual;
 keydata=mDMEZuK5YxYJKwYBBAHaRw8BAQdAmJ3dM9Sz6/Hodu33Qrf8QH2bNeNbOikqYtxWFLVm0
 1a0JEdhYnJpZWxlIE1vbmFjbyA8Z21vbmFjb0BrZXJuZWwub3JnPoiZBBMWCgBBFiEEysoR+AuB3R
 Zwp6j270psSVh4TfIFAmjKX2MCGwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgk
 Q70psSVh4TfIQuAD+JulczTN6l7oJjyroySU55Fbjdvo52xiYYlMjPG7dCTsBAMFI7dSL5zg98I+8
 cXY1J7kyNsY6/dcipqBM4RMaxXsOtCRHYWJyaWVsZSBNb25hY28gPGdtb25hY29AcmVkaGF0LmNvb
 T6InAQTFgoARAIbAwUJBaOagAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBMrKEfgLgd0WcK
 eo9u9KbElYeE3yBQJoymCyAhkBAAoJEO9KbElYeE3yjX4BAJ/ETNnlHn8OjZPT77xGmal9kbT1bC1
 7DfrYVISWV2Y1AP9HdAMhWNAvtCtN2S1beYjNybuK6IzWYcFfeOV+OBWRDQ==
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45)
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
X-Mimecast-MFC-PROC-ID: EUjLWnsfiMoju3HKf27aqDgaJMElg8TPShvcpOU7mhg_1797322098
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 2026-12-14 at 10:49 +0800, Wei Li wrote:
> From: Wei Li <liwei391@huawei.com>
>=20
> A container reports "X" in its enable file when its children have mixed
> states. The rv tool fails to list or start such a container.
>=20
> __ikm_read_enable() cannot parse "X" now and returns -1. 'rv list'
> skips the container line and reports "error reading". 'rv mon' takes -1
> as a true value and reports a spurious "already enabled" info.

Sashiko complains about this, although it misses the point.

Here you say rv mon reports a spurious "already enabled" because -1 is true=
,
also 2 is true so it still reports the exact same, doesn't it?

I believe that's correct behaviour, if the rv tool skips enabled monitors, =
it
should skip also mixed ones.
The "already enabled" there isn't spurious, the error is (but rv mon doesn'=
t
quite care about it, and that's ok). I would simply say something like:
"'rv mon' interprets a mixed state as a true value, so it prevents enabling
containers in the mixed state".

But move it to the next paragraph, that's not a /problem/ your commit fixes=
 (the
behaviour remains the same), but rather an information on the intent of you=
r
commit, that fits better with the results (rv list now accepts X).

>=20
> Add support of parsing the mixed enable state of containers. Show a
> mixed container as [MIX] in 'rv list'.
>=20
> Signed-off-by: Wei Li <liwei391@huawei.com>
> ---
> =C2=A0tools/verification/rv/src/in_kernel.c | 40 +++++++++++++++++++++++-=
---
> =C2=A0tools/verification/rv/tests/rv_list.t |=C2=A0 2 +-
> =C2=A02 files changed, 35 insertions(+), 7 deletions(-)
>=20
> diff --git a/tools/verification/rv/src/in_kernel.c
> b/tools/verification/rv/src/in_kernel.c
> index e6dea4040f8f..2c54a9a5c03b 100644
> --- a/tools/verification/rv/src/in_kernel.c
> +++ b/tools/verification/rv/src/in_kernel.c
> @@ -24,26 +24,52 @@ static int config_trace;
> =C2=A0static char *config_initial_reactor;
> =C2=A0static char *config_reactor;
> =C2=A0
> +/*
> + * Monitor state. A plain monitor is either disabled or enabled. A conta=
iner
> + * monitor tracks its children, may be mixed if only some are.
> + */
> +enum rv_monitor_state {
> +=09RV_MON_DISABLED=09=09=3D 0,
> +=09RV_MON_ENABLED=09=09=3D 1,
> +=09RV_MON_MIXED=09=09=3D 2,
> +};

Same comments from 3/6 apply here, you can drop the numbers (or keep only 0=
, be
consistent).

> +
> =C2=A0/*
> =C2=A0 * __ikm_read_enable - reads monitor's enable status
> =C2=A0 *
> =C2=A0 * __does not log errors.
> =C2=A0 *
> - * Returns the current status, or -1 if the monitor does not exist,
> + * Returns enum rv_monitor_state, or -1 if the monitor does not exist,
> =C2=A0 * __hence not logging errors.
> =C2=A0 */
> =C2=A0static int __ikm_read_enable(char *monitor_name)
> =C2=A0{
> =C2=A0=09char path[MAX_PATH];
> -=09long long enabled;
> -=09int retval;
> +=09char *buffer;
> +=09int enabled;
> =C2=A0
> =C2=A0=09snprintf(path, MAX_PATH, "rv/monitors/%s/enable", monitor_name);
> =C2=A0
> -=09retval =3D tracefs_instance_file_read_number(NULL, path, &enabled);
> -=09if (retval < 0)
> +=09buffer =3D tracefs_instance_file_read(NULL, path, NULL);
> +=09if (!buffer)
> =C2=A0=09=09return -1;
> =C2=A0
> +=09switch (buffer[0]) {
> +=09case '0':
> +=09=09enabled =3D RV_MON_DISABLED;
> +=09=09break;
> +=09case '1':
> +=09=09enabled =3D RV_MON_ENABLED;
> +=09=09break;
> +=09case 'X':
> +=09=09enabled =3D RV_MON_MIXED;
> +=09=09break;
> +=09default:
> +=09=09enabled =3D -1;
> +=09}
> +
> +=09free(buffer);
> +
> =C2=A0=09return enabled;
> =C2=A0}
> =C2=A0
> @@ -343,6 +369,8 @@ static int ikm_has_id(char *monitor_name)
> =C2=A0 */
> =C2=A0int ikm_list_monitors(char *container)
> =C2=A0{
> +=09const char *set_to_string[3] =3D {[RV_MON_DISABLED] =3D "[OFF]",
> [RV_MON_ENABLED] =3D "[ON]",
> +=09=09[RV_MON_MIXED] =3D "[MIX]"};

And here, you can format it nicer with clang-format.

Thanks,
Gabriele

> =C2=A0=09char *available_monitors;
> =C2=A0=09struct monitor ikm =3D {0};
> =C2=A0=09char *curr, *next;
> @@ -370,7 +398,7 @@ int ikm_list_monitors(char *container)
> =C2=A0=09=09=09list_monitor =3D 1;
> =C2=A0=09=09=09printf("%s%-*s %s %s\n", indent ? " - " : "",
> =C2=A0=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 indent ? MAX_DA_NAME_=
LEN - 3 :
> MAX_DA_NAME_LEN,
> -=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ikm.name, ikm.desc, ikm.en=
abled ? "[ON]" :
> "[OFF]");
> +=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ikm.name, ikm.desc,
> set_to_string[ikm.enabled]);
> =C2=A0=09=09}
> =C2=A0=09=09curr =3D ++next;
> =C2=A0
> diff --git a/tools/verification/rv/tests/rv_list.t
> b/tools/verification/rv/tests/rv_list.t
> index 201af33a52cc..f63697a903c1 100644
> --- a/tools/verification/rv/tests/rv_list.t
> +++ b/tools/verification/rv/tests/rv_list.t
> @@ -17,7 +17,7 @@ check "verify list subcommand help" \
> =C2=A0all_nested=3D$(grep : $RVDIR/available_monitors | cut -d: -f2 | pas=
te -s | sed
> 's/\t/\\|/g')
> =C2=A0all_non_nested=3D$(grep -v : $RVDIR/available_monitors | cut -d: -f=
2 | paste -s
> | sed 's/\t/\\|/g')
> =C2=A0sched_monitors=3D$(grep sched: $RVDIR/available_monitors | cut -d: =
-f2 | paste
> -s | sed 's/\t/\\|/g')
> -description_state=3D"[[:space:]]\+[[:print:]]\+\[\(OFF\|ON\)\]"
> +description_state=3D"[[:space:]]\+[[:print:]]\+\[\(OFF\|ON\|MIX\)\]"
> =C2=A0line_nested=3D" - \($all_nested\)${description_state}"
> =C2=A0line_non_nested=3D"\($all_non_nested\)${description_state}"
> =C2=A0
