Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797866143;
	b=zs5r5Z70aCK1uPCbqGQ4pzJmB1+Z/rKVOBkHiU387XuppSIWLoCnkOWHOpzgNOPgGfid
	 wVN9mVma8Af40Wr6NU9MClQZJ235Jxa4JxTEeo7yOyuES75PoQoI96vWlkHtH+Z5mSF6a
	 Ms2E71pJ8/X0JPqPtG2WaRrjIzZ8ItFIV3zCno63+8UMzCFD051LdFjORnGT0ku3tVCUJ
	 1vvgsmsAZQ0Fj28dqK4E5zgMws/AcngXdZvjrkoMgkZyfZ+2olH9SNJsK429gPeaWgUZ9
	 A1eGeCEZ754OjPRcPHjclvy82XFbcq/Y7SNGDTS1pl83pS98vejFsWbxbU70XXugNpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FOuHU06YyLBAOHKP1GdR13vySGWkqYfK37zotJfXkCA=;
	b=m2jSm+C1hfuBfmnyjX3JoOX1+qoBOJvp4IR25nhoIj1JjLqvYEk5naMIe9arxl4AgW51
	 Fy77O892cxhkrfRx7pVIUpltS09p+6PdfmKpEgQ42ESGfIosYgisGRhHHUz59NDN7EVOE
	 75TkrFkCPUdxdzuydFXHOv6o8vpM2UaVbU6EH6UBF4PKGm+gKhw3CqveGnymJ909oLl1N
	 G76D9aY8cY7DjyoslhNEDSM1C2kBfvtriKIgPDYWWdgqCNU2AX/YNMcm93PYCQomA11eI
	 x0SqOiYQOoXhjXYJjffrnsHSW6f8EZ/eYVVqfnzaxno1J+jbQFar10ejZX315Pq6rjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVRqfx8S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3259606A337
	for <linux-trace-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3259606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVRqfx8S
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so2217315e9.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:15:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797866141; cv=none;
        d=google.com; s=arc-20260327;
        b=K7A5WkO/Wm6h6Nc7R/hvb4uapR3vhGYkZFmTOSSXaWd+p0IKXogwjQFz62XtXI2sI2
         o01KAVOAjKpN3YPFA8+gXhqMmc61Rp0RayJKqgTE67ECpT2PekUQGZaEFIu5A1TtEBQc
         xn7ZqXL6/xFQedEGZhHx8NTLAlMa3Pwslay/tG8Wg0y8niwRKOwPijVbuEopgGKrF42Y
         WYj6uz8lQoV7bw20kF8xAATCniMAx+e4LiRrsbFK4QG+yqlM9tyLq/pY+Peso0xqn4C3
         gItOT6XeHuCZepNmGG8THwuiKzeuTO1Q07ZL4CLjuxBaCAPTSiGHXt6UFDgLS6vvcGRV
         sc4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FOuHU06YyLBAOHKP1GdR13vySGWkqYfK37zotJfXkCA=;
        fh=W8c11IOB57hzLDCySPJaFMKCfZqfnMOYR6jl0ZrFjKE=;
        b=K+pFxSVUhlP3mUQTIInKyUFvqeY1D19P88UX9v/ORRhCa86AD4rAf/PvQhjTWSgdu0
         QOMgQ/zKOo+OGQWk4C1Ule1Y/9UQCXPl8WyQ+XS+vtyTLJdvjBj/WgdV2GlO0IWw78oP
         hExFNrHUYVYkYngR/olYKR+rM17ZJMpo0aCATWYY+E/URfEetKn+Bxjk8CqjfPX4NYgT
         g6LenL9mAaYOuGAEZCWy+GTYH0Crpv1CjjXUIYK+1oeFuiFWH61PtohErs7lYRTkiUeT
         NgC0+/rSHinqrcjPpwqI6GaKqss1tEPJ/pDVXMLArkl9oUxSBBFL2F+Aa8Fh9T2tdUE5
         zY8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797866141; x=1798470941; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FOuHU06YyLBAOHKP1GdR13vySGWkqYfK37zotJfXkCA=;
        b=nVRqfx8S/xVzqKFFiVkNeOlwuDyudaiqTg66zkwS7bwDBfxKgwtk+99KWeRfyXLA/T
         unt9xPMDzH+Jo0jus9oxO8JMLxmhRtHhCqfbelccgUIRee0bIq8/gN5dWphhOK7fBdUx
         YX6jwhJwGfAN1zAyMmzcM/UUHprWnls3D79LS7Xv59OxUCG0L7TA0NdDEfkptzCw4O1t
         fWl19GmS8aKIo307WWFXBqvmFGiqaSgk7pgULV1ZAkCrzXB3QubtT0bnerHjZ9J5MwsE
         MFypRNZZ3Bq6tsmYRnQ6TCG7VQ7amoEJdbBC18Ve/GF0MQTAwMgc9PR2JY4fi9i8t9cz
         5FkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866141; x=1798470941;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FOuHU06YyLBAOHKP1GdR13vySGWkqYfK37zotJfXkCA=;
        b=HOHPrLbNdTtowD9qr0+K4Q6tIuFjGydM4KmFNpW+EBr0g/91D47XBH+CE0Li0kvLm7
         K0kmq1vg424lNnozUPkx5PHhtGniP1RQeUslQ3IjzkE/6YjDqmmDuWtxEw8ABWKCoSgG
         1ftg6hljZCLpMWNBKL9eYNjyeY/paZfpswMiaxumYEKBArVyM6+moT/wjBZVnT1U+Ayf
         h933SU91ccXM2HSnFyjcdD2lk/AA+VZ57m+C+BdhzND9yxmhcF8qWElS2UQpqweOpeTl
         DT13G6DzmeO3HqEKWW0vwNQFU1Ww/mtbhV46AIvRGsdGmtrJamtjKOLbZEgMAsZX3jFu
         PYEw==
X-Forwarded-Encrypted: i=1; AL+hErGfl7LhjkRvgD5Rq2K6U9jpb8SqHdXdLhkDILALh15KKLMSricLLbtFZBpZ/qASC4BTD8eetN6gUMc8cu0WG4v5QTE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtzi7HbQg/0aNPj/8Y6QpjLbU3+2AKDo27sTOT+XzXo937PhZx
	ckb1S4qELEwc6xenCh5lk3YCgiJPN+cGkez0nonR3l54tV3rt89DT95qg0t5fJUasQ59vqDSqUI
	ZYSWY3BEHABF29x9+k+HWbfwwwJfiI3Y=
X-Gm-Gg: AZFdTZf/SHJ9zP1JNgNXoqhkB56LYZ/xvJvSbyr9gjhfS34fF/4FHCu7NNz0chnxQi3
	7bdjQVNdAHUEBRV+ruo8XiN44J4izcm6HyntfOIjpT3w4vzbo4d/6ZBsJBj1UrEFZ9X7lXiKM3H
	zL689GobUDxAL1scRgon56hjsUxOYSHhb/fPcaCV4sf6/GRDOpDB5Wuqx9r8diCw4wF6/uNUa2t
	T0/O5xqLAX9lAM8Ky5thT5e6ac5McpHf/AvfLYf3U532HvweLVlEftXThqjQcVN+qM1+lRA46Zd
	jrA9jykOPYKMP25ZK+F7GE7BwOcGwjxApGnhswPppmYn6jK48IVXy/6QvbJGmuYVc+hzc3JF4co
	ajj3RiE/LQo6Qisttc7LZyJ978eqgEuQdjMRTLGukbHQqw1pzbjXCD1oBxDNbozv/6Oe+5WeD9S
	RTErN5YUZZ3VdWyFpY+gCr8nKCfxDi+m1gCrYov4M6rsaOu4CzLb5md9WHOEBN5dkjqphFND5Xf
	t/nVdPbgFTmCCU0x8EJmOgVhw==
X-Received: by 2002:a05:600c:4ed1:b0:4bd:c706:71c6 with SMTP id
 5b1f17b1804b1-4bdcce28fa0mr5660985e9.7.1797866141067; Mon, 21 Dec 2026
 07:15:41 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217205838.42752-1-ravis.opensrc@gmail.com> <20261220193709.65224-1-ravis.opensrc@gmail.com>
In-Reply-To: <20261220193709.65224-1-ravis.opensrc@gmail.com>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Mon, 21 Dec 2026 23:15:00 +0800
X-Gm-Features: Aa3M54pVEVyjFWNPfjMtfIO9bD_ANQjzLd8AXGTk9DNQSh_B_VWtctjsfGPvn-E
Message-ID: <CAN_Opa8Xy7GbqTttUfL70C2-gTRFAONNTP5ShFUx=+SHVj29pQ@mail.gmail.com>
Subject: Re: [PATCH v3] mm/damon/core: add damos_quota_goal tracepoint
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev, 
	linux-mm@kvack.org, rostedt@goodmis.org, linux-trace-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 3:37=E2=80=AFAM Ravi Jonnalagadda
<ravis.opensrc@gmail.com> wrote:
>
> With the temporal goal tuner, the effective size quota only tells
> whether a quota goal is met.  It does not tell how close the goal's
> current value is to its target value.  User-space tools that adjust
> goals at runtime need that to know whether a change has settled, and
> the live current value of a DAMON-measured metric such as
> node_eligible_mem_bp is not read back through sysfs;
> goals/<G>/current_value only stages user_input values.
>

Hi Ravi,

> Add a tracepoint emitted for each quota-goal evaluation, carrying
> context_idx, scheme_idx, goal_idx (matching sysfs goals/<G>), and the
> goal's current_value.  The current value is the one used for the score,
> after complement handling.  context_idx is zero, as for the other DAMOS
> tracepoints.  The indices let user-space tools associate the value with
> the goal configuration they supplied.
>

Keeping this consistent with damos_esz and damos_before_apply
makes sense to me. Thanks for addressing my comments on v1.

Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>

> Document the tracepoint in the usage guide,
> including its fields and current_value units.
>
> Suggested-by: SJ Park <sj@kernel.org>
> Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
> ---
> Changes from v2:
> - Drop metric, target_value, nid and memcg_id. Keep the
>   context, scheme and goal indices and current_value; users
>   know the dropped values from their settings.
> - Use trace_call__damos_quota_goal() under the enabled check,
>   as Steven Rostedt suggested.
> - Drop the redundant comment and wrap TP_printk.
>  Documentation/admin-guide/mm/damon/usage.rst | 37 +++++++++++++++++---
>  include/trace/events/damon.h                 | 26 ++++++++++++++
>  mm/damon/core.c                              | 19 ++++++++++
>  3 files changed, 77 insertions(+), 5 deletions(-)
>
> diff --git a/Documentation/admin-guide/mm/damon/usage.rst b/Documentation=
/admin-guide/mm/damon/usage.rst
> index 3258139dc1a9..7a906c3d28b5 100644
> --- a/Documentation/admin-guide/mm/damon/usage.rst
> +++ b/Documentation/admin-guide/mm/damon/usage.rst
> @@ -1077,8 +1077,9 @@ Tracepoints for Monitoring Results
>  Users can get the monitoring results via the :ref:`tried_regions
>  <sysfs_schemes_tried_regions>`.  The interface is useful for getting a
>  snapshot, but it could be inefficient for fully recording all the monito=
ring
> -results.  For the purpose, two trace points, namely ``damon:damon_aggreg=
ated``
> -and ``damon:damos_before_apply``, are provided.  ``damon:damon_aggregate=
d``
> +results.  For the purpose, trace points such as
> +``damon:damon_aggregated`` and ``damon:damos_before_apply`` are
> +provided.  ``damon:damon_aggregated``
>  provides the whole monitoring results, while ``damon:damos_before_apply`=
`
>  provides the monitoring results for regions that each DAMON-based Operat=
ion
>  Scheme (:ref:`DAMOS <damon_design_damos>`) is gonna be applied.  Hence,
> @@ -1091,9 +1092,7 @@ While the monitoring is turned on, you could record=
 the tracepoint events and
>  show results using tracepoint supporting tools like ``perf``.  For examp=
le::
>
>      # echo on > kdamonds/0/state
> -    # perf record -e damon:damon_aggregated &
> -    # sleep 5
> -    # kill -9 $(pidof perf)
> +    # perf record -a -e damon:damon_aggregated -- sleep 5
>      # echo off > kdamonds/0/state
>      # perf script
>      kdamond.0 46568 [027] 79357.842179: damon:damon_aggregated: target_i=
d=3D0 nr_regions=3D11 122509119488-135708762112: 0 864
> @@ -1123,3 +1122,31 @@ fields are as usual.  It shows the index of the DA=
MON context (``ctx_idx=3DX``)
>  of the scheme in the list of the contexts of the context's kdamond, the =
index
>  of the scheme (``scheme_idx=3DX``) in the list of the schemes of the con=
text, in
>  addition to the output of ``damon_aggregated`` tracepoint.
> +
> +Another tracepoint, ``damon:damos_quota_goal``, reports quota
> +goal evaluation for schemes with automatic quota tuning
> +goals. It is emitted once per goal each time the scheme's
> +quota score is evaluated, for example::
> +
> +    # perf record -a -e damon:damos_quota_goal -- sleep 5
> +    # perf script
> +    kdamond.0 46568 [027] 79357.842179: damon:damos_quota_goal: ctx_idx=
=3D0 scheme_idx=3D0 goal_idx=3D0 current_value=3D5731
> +    [...]
> +
> +``ctx_idx`` is the index of the DAMON context (currently
> +always 0), ``scheme_idx`` is the index of the scheme in the
> +context, and ``goal_idx`` is the index of the goal in the
> +scheme, matching the ``goals/<G>`` sysfs directory the goal
> +was configured through. ``current_value`` is the goal's
> +current value as used for the score, after complement
> +handling, in the units of the goal's metric: basis points
> +for the ``*_bp`` metrics, microseconds for
> +``some_mem_psi_us``, and the user-supplied unit for
> +``user_input``. Comparing ``current_value`` with the
> +goal's configured ``target_value`` over time shows how
> +close the goal is to its target and whether a runtime
> +change to the goal has settled, which the effective quota
> +alone does not show. In particular, the live current value
> +of a DAMON-measured metric such as ``node_eligible_mem_bp``
> +is not read back through sysfs; ``goals/<G>/current_value``
> +only stages ``user_input`` values.
> diff --git a/include/trace/events/damon.h b/include/trace/events/damon.h
> index 4dfc9467ea4b..adaea64f647c 100644
> --- a/include/trace/events/damon.h
> +++ b/include/trace/events/damon.h
> @@ -74,6 +74,32 @@ TRACE_EVENT(damos_esz,
>                         __entry->esz)
>  );
>
> +TRACE_EVENT(damos_quota_goal,
> +
> +       TP_PROTO(unsigned int context_idx, unsigned int scheme_idx,
> +               unsigned int goal_idx, unsigned long current_value),
> +
> +       TP_ARGS(context_idx, scheme_idx, goal_idx, current_value),
> +
> +       TP_STRUCT__entry(
> +               __field(unsigned int, context_idx)
> +               __field(unsigned int, scheme_idx)
> +               __field(unsigned int, goal_idx)
> +               __field(unsigned long, current_value)
> +       ),
> +
> +       TP_fast_assign(
> +               __entry->context_idx =3D context_idx;
> +               __entry->scheme_idx =3D scheme_idx;
> +               __entry->goal_idx =3D goal_idx;
> +               __entry->current_value =3D current_value;
> +       ),
> +
> +       TP_printk("ctx_idx=3D%u scheme_idx=3D%u goal_idx=3D%u current_val=
ue=3D%lu",
> +                       __entry->context_idx, __entry->scheme_idx,
> +                       __entry->goal_idx, __entry->current_value)
> +);
> +
>  TRACE_EVENT_CONDITION(damos_before_apply,
>
>         TP_PROTO(unsigned int context_idx, unsigned int scheme_idx,
> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index 5077eaf32a34..120a91fda46f 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c
> @@ -3906,19 +3906,38 @@ static void damos_set_quota_goal_current_value(st=
ruct damon_ctx *c,
>                 goal->current_value =3D 0;
>  }
>
> +static void damos_trace_quota_goal(struct damon_ctx *c, struct damos *s,
> +               unsigned int goal_idx, struct damos_quota_goal *goal)
> +{
> +       unsigned int cidx =3D 0, sidx =3D 0;
> +       struct damos *siter;
> +
> +       damon_for_each_scheme(siter, c) {
> +               if (siter =3D=3D s)
> +                       break;
> +               sidx++;
> +       }
> +       trace_call__damos_quota_goal(cidx, sidx, goal_idx,
> +                       goal->current_value);
> +}
> +
>  /* Return the highest score since it makes schemes least aggressive */
>  static unsigned long damos_quota_score(struct damon_ctx *c, struct damos=
 *s)
>  {
>         struct damos_quota_goal *goal;
>         struct damos_quota *quota =3D &s->quota;
>         unsigned long highest_score =3D 0;
> +       unsigned int goal_idx =3D 0;
>
>         damos_for_each_quota_goal(goal, quota) {
>                 damos_set_quota_goal_current_value(c, s, goal);
> +               if (trace_damos_quota_goal_enabled())
> +                       damos_trace_quota_goal(c, s, goal_idx, goal);
>                 highest_score =3D max(highest_score,
>                                 damos_ratio_bp_uncapped(
>                                         goal->current_value,
>                                         goal->target_value));
> +               goal_idx++;
>         }
>
>         return highest_score;
