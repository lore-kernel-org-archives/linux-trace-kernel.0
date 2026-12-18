Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797614660;
	b=Rn/k6BLm/93TtzXwbKo/UhvhmWor0KkBCv1nUo8nJexIdgUHff9USlQuEN/7b4+XYfIZ
	 uxgZBs9bIh468B+zQ1GtteEI4mCvd2gDWIJ50p+84wwe0uXxoHOoWYOgVlFLWGIe2P6g3
	 HqU4+kKJwMQEyokYVdBVR6xha8kUzZW9UKpOZBZnYlpY1tMIRDuy+aHTE3zjlemBwBbHA
	 UM5b2P4hyFtUvehKfqV0RbGNiMB+lkDtzXtLV9b9J8aZFBJMTHg4O3Z642buyoy13YdxK
	 XUIdmLvPoTdgyAPujkOVp7gi/DqLzrXCON+izRSyvE7SZrcufWgd2icI3eGe69CpQ8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=P79pDwBSxc39tJjhKS3BIVr9zOfmwCa9SgcDjDZzg3I=;
	b=3zw/po8wrI0I+unYh9l+NL5NwY9rxNv1ED9UjD9QwSUeqjQQP/PGzaJ1TkyFMgD1DB9K
	 YSfJYWKs80nGzZhnaAhZVt2NRGcg+WGCCq2UQQ55HA2W2t8U+SKkXJwG7J8lCSeFrVWtR
	 tLDRLyYkKmjKXLLpmjkRMXUwnnavhEZsrY34eQYlmJeJb3BmcwcSEM3N5EbUfxrbghTCm
	 Ck2n/b9jtwKu3WDv+RJDXUiOl1oehMk4S1ItpJx0/i1418Rm0Nkybhv39LB0TrE1sBmnO
	 RbIpWA6+1ZVRKUlPY8oNz/Gyj+7LU6kgjLDyBewVhklJ/k0vjT4i7bWxBIAYNdlw5fA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E9M7GbeL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBFD8606A32F
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBFD8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E9M7GbeL
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-680c678a6caso1771578d50.2
        for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:24:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797614659; cv=none;
        d=google.com; s=arc-20260327;
        b=ElYsXatzUs99lOK3JV4yhI+KPMfoSt+ip6qDyTBI1UkbHupqoIzge1gzGbwZsvmZfA
         28PjpaQykVox8gtGk9QjWQMteh6lxL7o+pA2VaqTiHivnPNwP3nWL2dFmCGp5hFvSj0y
         W3MB+5OlP5WOmFKBqiRWv/wStWbgkFcRX4/U7/yOKcA9Vy2vQTIveyZqZeg1m9S3N/76
         FmZr2HR70+qN0UjKtRx/VVbuWuaW3EMf20nK4K4UU+yZ4wSPhd9eNpq0YUXZly9kL42l
         0Wh7VnoQCMHxy2hDgr+32AxgNYOBjEPLIYU5AL7kSVwX558Boc2MH9JyC3HsR1zFGahF
         1JVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=P79pDwBSxc39tJjhKS3BIVr9zOfmwCa9SgcDjDZzg3I=;
        fh=8fi4B3uc4AG0FAVmSeeIdeq2L4nBoNFeH2jGffcvwgI=;
        b=IIGyvhwM7sWE23owp73KkV13ANqJ/eQ6LmOrI80KMcoBmR9z/eMxe8GqLSZ1Pp45LB
         rsmsX0hAdrE/rWoe/AaPLdMh5phMv7WAB1v9uTjyv6ORFquaefnxE1C/4uakYuis9301
         iw9+wHb9NcO+25vzdFCFBpIngR/UUw9De3VNZ2qCO6c/lHhPXbfNO3BQ0OxmFp7IEkDO
         L2dxQbaNrJhffqutlFp2zoHQelqanSutn4yxHDvBIrHYJ94Y8NAxtib0oMjU28V9L2xd
         rwHzx1Srv82yMMOAbTK+vswygkMuVh+BvVYQHkKc2zCdLsEyBSYyMmMs6RglOwKzK/TJ
         Du7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797614659; x=1798219459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P79pDwBSxc39tJjhKS3BIVr9zOfmwCa9SgcDjDZzg3I=;
        b=E9M7GbeL+L8x97q7HjIpLfLdrCSnnOAxomcLIstpKvpmmc0g18OVUvRvi6UF0IyTHL
         dNSiEpzvreyLrA/x+RLw8FWogCwM9dhcSRRh6DHAKuM7ao8VGpzVKxEsDC9MhSdRz9NV
         UO6qBNM42qAa71c60exm/d3VtzOILo70SkJMxn+zw/0wsIXhL+BD5wcYoJFcLVZpKc82
         C7xS8eMKAEor9NuVixeJkIQAM02qs7bUWYIhXK5K8O8yZBv5waW1T1Imlc4qm0I6eKTe
         s6OoqAbSScgWfXiYOd3A1aa/MHqj3MQ6E1wgwrcongfmIA0Z5/Xv4tGdrqq6xerv7HgW
         yfRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614659; x=1798219459;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P79pDwBSxc39tJjhKS3BIVr9zOfmwCa9SgcDjDZzg3I=;
        b=BunEKpaq2yN78zLbuR2DIrKgZ2ve4R1bb4eWE6CVhXg4eAMtP9rLxg+A9NwxN8r8vJ
         UHaWJt94MEJXQXL0XhWqeZphdqPxq59VrrzPO1AmuUyJIoGJ7DTbXQBagbvB4gia6nKK
         3NSvXDMmUwjBeTUh9KLO905VmYFxrV7cBu+J2k9LBkJnZbDD2r6TrNfDIuLUpbiGAZfm
         5qDZ8yWUIIgZ1iRHCLPo+ivfebK0DMsm/5CkSIjULmDTiKunfrHXWSyy6NzXcK2T+HeD
         PkQCeWQj8OBS2Hh3tVioufPA89AM99IxGkr7ExTpnmb3z+R3Tj3p0VuM8URmjts9vSl1
         pRtg==
X-Forwarded-Encrypted: i=1; AL+hErFuykcwFLmFrvkQxvFGNRC1IS2BX39Hrwtr7k8uhwFWv7KDOFsWK8RMLevJ3Bf3SyiA16eAg9AD1KPy9WheqIBTKUk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfm78ox2+Ays7M/KlZFSHUdUMlNJPJDWedpPp6JID+rR2knZGG
	y1sAGUqmMbM2hKdU3z/XkXkW1Vl9qpwSCsJ7dRh/KD7KrtE7KfrMXp6Ttp5Zz62LGrpCw9Uqpez
	ccPeQNn+40oEYdsPphWlsTJcKTbGidwo=
X-Gm-Gg: AZFdTZciEpaznth0XC5/i+sj26kWHTvea/LiXRzBrYhuAG20wGp7qUO+qlrgtSzrB4l
	TW04vPSqD9uBfFXjo5j1vANuYV9y/vnKMhNXULMrV1y0TcBLSaxGD0+3dr7iT9feABpAovcD+G2
	ReJyFH9Hw8MTmfBGA3dMLyJzfLWvTHiABOILGth/4IGA0cPiXpUPJVEt4sOkXn0AOgP/pkBG6w3
	uzaWliPzOR+yTSkzu43Lm1TvCBiArig0Q7xYSfdJlvn5Pt9viDaEm5INmTAVv/LUuAj1NGo3dU7
	lfyecjBWuLkMbZImjfAwCrfPeJXbLvYIsp3paEkHoW/Bhysj5xj9Vj7hF62mT8hAWxxwG8bDIe7
	sSnaxYHVOCQM+E89rKHYfQ/4zuniKcHedPAX3FLa0q9I1PLWXyh6qkV6hK34nTLZHkbDv8z2Ii+
	hDkD/CdDTQ6s4z1xY=
X-Received: by 2002:a05:690e:439a:b0:680:4750:929 with SMTP id
 956f58d0204a3-680bd4b633cmr1310238d50.21.1797614658598; Fri, 18 Dec 2026
 09:24:18 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215164349.2472870-2-bestswngs@gmail.com> <undine-1797560430536061205-46bd5b361a9ee352@undined.local>
In-Reply-To: <undine-1797560430536061205-46bd5b361a9ee352@undined.local>
From: Weiming Shi <bestswngs@gmail.com>
Date: Fri, 18 Dec 2026 09:23:40 -0800
X-Gm-Features: Aa3M54pr92vyN2tJkCobATAaB3v4q4M9DO_T4fMHXYFE9NgVKpGcp2BtwIiAPMI
Message-ID: <CANgPUi3yHCxr5QM1A-=ktx+iTD-mFdHXJgay60RF6rTnOE=GHA@mail.gmail.com>
Subject: Re: [PATCH v6] ftrace: Finish removing subops after a hash update failure
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, Mark Rutland <mark.rutland@arm.com>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, co+bba0c6b49150bef3@bugs.sh, 
	Xiang Mei <xmei5@asu.edu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:20=E2=80=AFPM Masami Hiramatsu (Google)
<mhiramat@kernel.org> wrote:
>
> Hi Weiming,
>
> Thanks for the patch. The overall approach looks good to me, and I have
> a couple of comments on the fprobe.c changes below.
>
> On Tue, 15 Dec 2026 08:43:50 -0800, Weiming Shi <bestswngs@gmail.com> wro=
te:
>
> > diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> > --- a/kernel/trace/fprobe.c
> > +++ b/kernel/trace/fprobe.c
> > @@ -279,6 +281,25 @@ static struct fgraph_ops fprobe_graph_ops =3D {
> >  static int nr_fgraph_fprobes;
> >  /* Is fprobe_graph_ops registered? */
> >  static bool fprobe_graph_registered;
> > +static void fprobe_graph_cleanup_workfn(struct work_struct *work)
>
> Nit: please add a blank line between fprobe_graph_registered and
> fprobe_graph_cleanup_workfn().
>
> > +{
> > +     unregister_ftrace_graph_finish(&fprobe_graph_ops);
> > +     ftrace_free_filter(&fprobe_graph_ops.ops);
> > [...]
> > +{
> > +     lockdep_assert_held(&fprobe_mutex);
> > +
> > +     while (work_busy(&fprobe_graph_cleanup_work)) {
>
> It seems better to avoid using work_busy() as a synchronization condition
> here. As documented in kernel/workqueue.c, work_busy() is only intended a=
s
> an advisory hint or for debugging, not for synchronization.
>
> Instead, you can track cleanup state explicitly under fprobe_mutex with
> a pending flag and sequence counter (for detecting another
> __fprobe_graph_unregister() call during waiting for flush_work()), for
> example:
>
> static bool fprobe_graph_cleanup_pending;
> static unsigned int fprobe_graph_cleanup_seq;
>
> /* May release and retake fprobe_mutex. */
> static void fprobe_graph_wait_cleanup(void)
> {
>         lockdep_assert_held(&fprobe_mutex);
>
>         while (fprobe_graph_cleanup_pending) {
>                 unsigned int seq =3D fprobe_graph_cleanup_seq;
>
>                 mutex_unlock(&fprobe_mutex);
>                 flush_work(&fprobe_graph_cleanup_work);
>                 mutex_lock(&fprobe_mutex);
>                 if (seq =3D=3D fprobe_graph_cleanup_seq)
>                         fprobe_graph_cleanup_pending =3D false;
>         }
> }
>
> static void __fprobe_graph_unregister(void)
> {
>         if (fprobe_graph_registered) {
>                 if (unregister_ftrace_graph_start(&fprobe_graph_ops)) {
>                         fprobe_graph_cleanup_seq++;
>                         fprobe_graph_cleanup_pending =3D true;
>                         queue_work(system_dfl_wq, &fprobe_graph_cleanup_w=
ork);
>                 }
>                 fprobe_graph_registered =3D false;
>         }
> }
>
> That keeps the fast path a simple flag check and avoids relying on
> work_busy().
>
> Thanks!
>
> --
> Masami Hiramatsu (Google) <mhiramat@kernel.org>
>

Hi Masami,

Thanks for the review.  v7 will be sent.

Thanks,
Weiming Shi
