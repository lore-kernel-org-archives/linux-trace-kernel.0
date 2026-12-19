Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797669568;
	b=ooMgkRsj/2lw0H9xh7XNToNmtItUGs5atZb9EE8lxCVVdpdy4L1HAVsc/CPgXK7chVFK
	 v9+HhWyEEJZC4Z/vm8fHvH8zI6kt1GdDthI2692jbxWJrMFvMRxdQjkgqVzZklQXjODQg
	 Bdp8xz6zDsenlAhkUVpNFPnX0zAJF24RpPoi7jZJoZYAbks0sDdZVTbjvc2Zl2DCtT8td
	 3XerKRswhd9TyRaLDYZHJNKc+xgo6NqWDzP7NOBEc3WPcsEVvuUc6OeZp8zlcr+1tL/84
	 KeaFXDYk4WJ5k/gaYG/lJjn87n73vb79hNciyq3Qo+qntRT+ohirdZjHL5WV7zMtACw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797669568;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yHZFsdOZrRdP8YMPGujftrBZAAG9flKH8N9fUnA46os=;
	b=C62VCYf6npvfJzN7lw+6orC73DpgusI/V5OkI922P4elDNlI54sESyTmAdq8a0W9ejx0
	 rj/uUM+702zrjmDAj/0V6wIQBqc5E7o9f8lPllWpcwlwfpGDTbiLR58amlEFYRN78UqIT
	 qLjsy0DChu+tH6DA4oKNxvfO/ZN+NoBY7P2buDd1gwgGagE6U7m0fnwtqMa2rKEwM9HXA
	 yPTjvjNMGAuG7P7IWqVlU55g/xTeESKUoaZwo6S3dJjQRCDBzNy1jWWGOBQldkmv1Kl4m
	 OZiVIyknBZr7aJCAyXzRAdSZzRXf3PkgdIP8fvo/qCJqG4ZXtriB0PBPZQcGxBunneA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c/uQfy1p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9E1606A32F
	for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/uQfy1p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B23F1F000DD;
	Sat, 19 Dec 2026 08:39:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797669568;
	bh=yHZFsdOZrRdP8YMPGujftrBZAAG9flKH8N9fUnA46os=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c/uQfy1poByJ++kPVXJkmVgTNU2O0jI2MQZn+5MUYP5USfLhSbpNUN1bvrkMols52
	 iKxpPe3STuMt9TGxptWZAHlwi65uJ0b7/TR7/18xvauLrhhPbwydrxMMvKmifDwk2H
	 AT9KGL5riFhtUSffpPrkW7p/KsRIzPsU/e7LY48S7H8a+GM0sT3VmVJ9f2LhVcrpKU
	 3POOwd+G0ECW0/sbMW2BpU7qRHT8c1KOTJYuKvZvCHLt1xiymWGL6o35K3q6idC8iZ
	 XH7/vUeKFEQnHvmPe1NIh4xl0nJGB7i17mziAsYu2ASF/dSYzXoEOoy1OTOe8kaNb8
	 Tme4HqoY6mtCg==
Message-ID: <sashiko-outbox-279238@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracing: reject cross-instance named histograms with
 variables
Reply-To: sashiko-reviews@lists.linux.dev
To: l1za0.sec@gmail.com
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261219083021.772558-1-l1za0.sec@gmail.com>
References: <20261219083021.772558-1-l1za0.sec@gmail.com>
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
Date: Sat, 19 Dec 2026 08:39:28 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] tracing: cross-instance check placed in wrong function breaks
  build
- [High] tracing: variable-gated cross-instance check leaves named hist
  UAF
- [Low] tracing: Fixes trailer cites wrong commit a7318172aa33
--

commit 1ccfe09adddc1cbfa14edd564c543814fe765a34
Author: Haocheng Yu <l1za0.sec@gmail.com>

> tracing: reject cross-instance named histograms with variables
>
> Named histogram data with variables holds a reference to its trace
> array. Sharing it across instances can make instance removal release
> the final histogram under trace_types_lock and recursively acquire that
> lock in trace_array_put(). Reject cross-instance reuse when the shared
> histogram has variables or variable references.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: a7318172aa33 ("tracing: Fix use-after-free with same-name named tr=
iggers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>

[Severity: Low]
Does the Fixes tag cite the right commit?  Commit a7318172aa33 ("tracing:
Fix use-after-free with same-name named triggers") only fixed a refcount
leak in the named_data branch of hist_register_trigger().

The recursive trace_types_lock deadlock through save_hist_vars() and
remove_hist_vars() was introduced earlier, so this should likely be:

  Fixes: 067fe038e70f ("tracing: Add variable reference handling to hist tr=
iggers")

> diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events=
_hist.c
> index 7f5ec9ff19e56..671cdea487431 100644
> --- a/kernel/trace/trace_events_hist.c
> +++ b/kernel/trace/trace_events_hist.c
> @@ -6563,6 +6563,13 @@ static bool existing_hist_update_only(char *glob,
>  	if (hist_data->attrs->name) {
>  		named_data =3D find_named_trigger(hist_data->attrs->name);
>  		if (named_data) {
> +			struct hist_trigger_data *named_hist =3D named_data->private_data;
> +
> +			if (named_hist->event_file->tr !=3D tr &&
> +			    (named_hist->n_vars || named_hist->n_var_refs)) {
> +				ret =3D -EINVAL;
> +				goto out;
> +			}

[Severity: High]
Was this check placed in existing_hist_update_only() by mistake instead of
hist_register_trigger()?  existing_hist_update_only() returns bool and does
not declare tr or ret, so this breaks the build when CONFIG_HIST_TRIGGERS
is enabled.

It also returns early unless pause, cont, or clear is set, and returning
false from it falls through to event_trigger_register() ->
hist_register_trigger(), leaving the recursive trace_types_lock deadlock on
instance removal unfixed.

[Severity: High]
Even once moved to hist_register_trigger(), can gating this check on
(named_hist->n_vars || named_hist->n_var_refs) still leave a use-after-free
on named_hist->event_file?

A variable-less named histogram in instance A does not call
save_hist_vars(), leaving tr->ref at 1 and hist_data->event_file unpinned.
If instance B shares that name and instance A is removed, __remove_instance=
()
frees instance A's trace_event_file and trace_array while named_data lives.

Subsequent lookups then dereference freed named_hist->event_file->tr in
this check itself, and removing instance B's trigger hits the same
use-after-free in remove_hist_vars().  Rejecting cross-instance reuse
whenever named_hist->event_file->tr !=3D tr would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219083021.7725=
58-1-l1za0.sec@gmail.com?part=3D1
