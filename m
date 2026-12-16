Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438914;
	b=Oy+aKxrg+EVg1LY9K+0VcWzXCZsu/vHJHm3jDuKp50WcZf54UaR+V/FG4+A+gjG9jXId
	 S1Bc9K0DulU2pNKphDwWTCRrjN9450wZreFpPXELQe64JbsxH4zzhid+hTgmbT7fYHVYv
	 wgeQDSRbNbCm0j0G4sfpfGsSesEzmaQrYqkhG14YZUSJafswe8u2d0djbfiwnEo7ss35D
	 bYD62llkumkgusur8T2pDvAGB5dClC44s0tZPvedLxWXlf1XqotVLyjgNRolOMfIcU1Dt
	 1+NQyFQsqD0PbK+/4FNUoUaizIksH/gCvaAkghaJXDl0nAyHaxJWKqV4/sNhyQKaVPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438914;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PZjMvqOWcIxAlPE1bTHl9OIZZrMQnKwgpW5GtlNHfMw=;
	b=fClIkKkGnj8IcwlHxHf0A4WyAxJ+RUH+8henhCrkOLYbDQUjKh9EAEKECKgfkCsgvkZU
	 Zs2PNqxeph4r2DD50VB5MfW0xXdPdolU4oMNvpzHY4aI23it0t9yRG29siBffta84Pxtt
	 qn6o3V8jWVMe/Q9cAYxCIpU1zDpq19HOyuDWFoyndgEkZRh0R5cE5xN2q6E1OnwclF2Wm
	 V66UZAt+NfFEKPz600W5smkgTphiSJBr9F6EWd0iGyAvrMN0lRCT7jxJjAJ8aE5A/7T4g
	 9CobFYeGD12rk26Kr/GhJjZFTSC82x5dEeX/tb8Jdw4LZmbxz6XoBBDMmyAFjVkuikw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9VqtsH1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D20606A322
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9VqtsH1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D8E51F01562;
	Wed, 16 Dec 2026 16:35:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438914;
	bh=PZjMvqOWcIxAlPE1bTHl9OIZZrMQnKwgpW5GtlNHfMw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=g9VqtsH1oS8Ogx/QgQYB6jwojF0Va6cGmtavbPoJ1c1h9hSX8jUp2dhPJMDX2rBr2
	 O2hlGTVlB0ipp9L8/JQhBZO19d/7ry+htEzmPDxszIL9TcZk9BO0jQUV/k+O8rNuSY
	 cExETOkO+oi7U0YCFWeAwQ8DrZaHtqNjfWPeOk6aM0ooKpp7mmiy8OI75OrEddKd0n
	 UbBGKnojaFIxOdbx4cooLX4LduijtjSqtuURMk6XS024WqfJ7EIQs1AMOF8liJpuZt
	 e3VxBBoy3lnLDod7lEJqj0ZDHtleYjDLI7bG+ICixXERz43lQjcxPxwsRWS4OicW8q
	 mVg+987lRolOg==
Message-ID: <sashiko-outbox-273486@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/6] tracing: Roll back soft-mode refs on register
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216144524.46878-4-mhiramat@kernel.org>
References: <20261216144524.46878-1-mhiramat@kernel.org>
 <20261216144524.46878-4-mhiramat@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:35:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tracing: hist trigger registration failure underflows sm_ref
  before patch 5
- [Medium] tracing: enable_eprobe() failure underflows sm_ref on disable
  before patch 6
--

commit e7cf329c85d01552e1b4ec4d1c4f6d2f5e428c7a
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

tracing: Roll back soft-mode refs on register failure

This patch defers trace_buffered_event_enable() until after
call->class->reg() succeeds and rolls back EVENT_FILE_FL_SOFT_DISABLED_BIT
and file->sm_ref when soft-mode registration fails in
__ftrace_event_enable_disable().

> diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
> index f33fd00d26044..294f1688a8b13 100644
> --- a/kernel/trace/trace_events.c
> +++ b/kernel/trace/trace_events.c
> @@ -884,12 +884,8 @@ static int __ftrace_event_enable_disable(struct trac=
e_event_file *file,
>  		 */
>  		if (!soft_disable)
>  			clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &file->flags);
> -		else {
> -			if (atomic_inc_return(&file->sm_ref) > 1)
> -				break;
> -			/* Enable use of trace_buffered_event */
> -			trace_buffered_event_enable();
> -		}
> +		else if (atomic_inc_return(&file->sm_ref) > 1)
> +			break;
> =20
>  		if (!(file->flags & EVENT_FILE_FL_ENABLED)) {
>  			bool cmd =3D false, tgid =3D false;
> @@ -922,6 +918,11 @@ static int __ftrace_event_enable_disable(struct trac=
e_event_file *file,
>  						  &file->flags);
>  					tracing_stop_tgid_record();
>  				}
> +				if (soft_disable) {
> +					clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT,
> +						  &file->flags);
> +					atomic_dec(&file->sm_ref);
> +				}
>  				pr_info("event trace: Could not enable event "
>  					"%s\n", trace_event_name(call));
>  				break;
> @@ -931,6 +932,9 @@ static int __ftrace_event_enable_disable(struct trace=
_event_file *file,
>  			/* WAS_ENABLED gets set but never cleared. */
>  			set_bit(EVENT_FILE_FL_WAS_ENABLED_BIT, &file->flags);
>  		}
> +		if (soft_disable)
> +			/* Enable use of trace_buffered_event */
> +			trace_buffered_event_enable();
>  		break;
>  	}

[Severity: Medium]
Can a failed histogram trigger registration underflow file->sm_ref and
trace_buffered_event_ref at this commit?

When hist_trigger_enable() fails, trace_event_trigger_enable_disable(file, =
1)
leaves file->tm_ref at 1 and the trigger stays on file->triggers.
event_hist_trigger_parse() then jumps to out_unreg and runs
hist_unregister_trigger() -> trace_event_trigger_enable_disable(file, 0).

Because file->tm_ref drops to 0, __ftrace_event_enable_disable(file, 0, 1)
underflows file->sm_ref from 0 to -1 and calls trace_buffered_event_disable=
()
without a matching enable.  With file->sm_ref at -1, soft_mode stays true,
so instance removal skips TRACE_REG_UNREGISTER, causing a use-after-free.

Commit "tracing/trigger: Roll back trigger-mode refs on register failure" a=
nd
commit "tracing/hist: Do not call event_trigger_unregister() on
hist_trigger_enable() failure" fix this later in the series, so ordering the
hist fix before this patch avoids a bisect and stable backport regression.

[Severity: Medium]
Does an enable_eprobe() registration failure also underflow file->sm_ref and
trace_buffered_event_ref when the eprobe is later disabled?

enable_eprobe() links the trigger onto file->triggers and ignores the error
from trace_event_trigger_enable_disable(file, 1), leaving file->tm_ref at 1
while this patch rolled file->sm_ref back to 0.  When disable_eprobe() later
calls trace_event_trigger_enable_disable(file, 0), file->tm_ref drops to 0.

__ftrace_event_enable_disable(file, 0, 1) then underflows file->sm_ref to -1
and calls trace_buffered_event_disable() without a matching enable, leaving
soft_mode stuck on so instance removal skips TRACE_REG_UNREGISTER and frees
struct trace_event_file while still registered (use-after-free).

Commit "tracing/trigger: Roll back trigger-mode refs on register failure" a=
nd
commit "tracing/eprobe: Handle trace_event_trigger_enable_disable() failure=
 in
enable_eprobe()" fix this later in the series, so ordering the eprobe fix
before this patch avoids a bisect and stable backport regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216144524.4687=
8-1-mhiramat@kernel.org?part=3D3
