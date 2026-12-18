Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578211;
	b=MK8iCAJZ24tf8+qQ8TMRsMi+ZU9blM/h8553nxRb5rk5EqwK4pFuMi0bZuHTLdsL3FpC
	 ah9JCJtz1Bpz4Avo0YwxxRBSaaK60W2vuytRbpjIHc29RU56jbOmnmB6oDe7Q68kI7GX7
	 i6DPrYJpZ26/a/qxEslJwb7iUp9xAXcxC0KU4DixhExm6+/TI6aspMPRTFuXBPK2WXUrr
	 UK1GXCIxT4eqd5dg/E+jwy4Shhgpl8DNyxdw9cJsvI3BBHIFikUMUeJ2BDzCXGPgbpOKW
	 Z4FIAe1jOGgUNY8/N6Ns99RY7GcNOEid8lnF9sd6NmYUl/bGMkMyMAVVNwvHegunJ/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578211;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lzTp95Abusvns20+Ak42ko1iCyFGD0DJo72rYwumiK4=;
	b=sv3ABOgBl9UOT1QvaYmU/4Xs+YI57O53mxYihWMLFSdVYfsgaJ5njny5cZ9WVpcnYHpg
	 SMYgwv2hs6foU6efemYhBkYZXdsEai5b1HKgzCtgrnMhDpud+MMmGBkyvVgKyMBXAY3M5
	 lWwCkuTUqdVf2AKrPlHz5D/qGRQlPFybnbOTP0fH49wxNUBjgsc37+WMwL1rcbAPI6Wa5
	 jMwYFNK3rndEg3g1taIkN5er4Lwu5ol0rWA6Ph9xxSbJzIk7PqyndGU3V5fhk8vypoZhU
	 I3RNutAGNeRKiTJzkXcO2pU83abaprVv1YbuzsMuxstAsTjxgP7CwLgsJrCUag2AAYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RA2k9/Ct";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6976C606A32E
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RA2k9/Ct
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD6B91F000D9;
	Fri, 18 Dec 2026 07:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578210;
	bh=lzTp95Abusvns20+Ak42ko1iCyFGD0DJo72rYwumiK4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RA2k9/Ct3HVl0bN6xmQVDAGfCaUIke8K+TING5MNAPc9ou0oPGVjW8cbqv2/RU3uU
	 UN8GdxLH+nziGo3oCuQCZwW4aDgBvCP80Zexzis6S8nk596CY2TesHkB9GztOPet4N
	 OsnUUAmEl1JqD8sCCck0oinYL25mPd0rWR/DZl24wtcDDyvoaD96CvzwUMZueMGnwL
	 Tnl4+SSARK0CKIGlN4hEgdLR0cy886NqWYfMBlC1pjShiRh8/gZwAbvesQpzDDzzd3
	 40jRDlI03+k0Rqnqx1AUvRdYMt5RARfcrrhLi9EHtUCRzsQDb17GvPmSBVMcbswP6C
	 0Qo9g96JnrdHw==
Message-ID: <sashiko-outbox-276892@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rxrpc: Guard optional tracepoints
Reply-To: sashiko-reviews@lists.linux.dev
To: "Torra Sowmya" <sowmyatorra@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261218070253.6272-1-sowmyatorra@gmail.com>
References: <20261218070253.6272-1-sowmyatorra@gmail.com>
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
Date: Fri, 18 Dec 2026 07:16:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rxrpc: macro stub for trace_rxrpc_rx_lose() bypasses
  TRACE_EVENT_NOP
--

commit 98f615ec19581544fececeb1595c69012882b685
Author: Torra Sowmya <sowmyatorra@gmail.com>

rxrpc: Guard optional tracepoints

This commit guards the rxrpc_rx_lose and rxrpc_rxgk_rekey tracepoint
definitions with CONFIG_AF_RXRPC_INJECT_LOSS and CONFIG_RXGK, adding a
no-op macro stub for trace_rxrpc_rx_lose() when packet loss injection is
disabled.

> diff --git a/include/trace/events/rxrpc.h b/include/trace/events/rxrpc.h
> index 56dc9b6140716..3701a92613930 100644
> --- a/include/trace/events/rxrpc.h
> +++ b/include/trace/events/rxrpc.h
> @@ -1761,6 +1761,7 @@ TRACE_EVENT(rxrpc_timer_expired,
>  		      __entry->call)
>  	    );
> =20
> +#ifdef CONFIG_AF_RXRPC_INJECT_LOSS
>  TRACE_EVENT(rxrpc_rx_lose,
>  	    TP_PROTO(struct rxrpc_skb_priv *sp),
> =20
> @@ -1782,6 +1783,13 @@ TRACE_EVENT(rxrpc_rx_lose,
>  		      __entry->hdr.type <=3D 15 ?
>  		      __print_symbolic(__entry->hdr.type, rxrpc_pkts) : "?UNK")
>  	    );
> +#else
> +/*
> + * Due to the use of IS_ENABLED() this is still visible when
> + * the config is disabled.
> + */
> +#define trace_rxrpc_rx_lose(sp) do { } while (0)
> +#endif /* CONFIG_AF_RXRPC_INJECT_LOSS */

[Severity: Low]
Can this use TRACE_EVENT_NOP instead of a do-while macro stub?

Defining trace_rxrpc_rx_lose(sp) as do { } while (0) drops compile-time
argument type checking at the IS_ENABLED(CONFIG_AF_RXRPC_INJECT_LOSS) call
site in rxrpc_input_packet() and omits trace_rxrpc_rx_lose_enabled().

Mapping the event to TRACE_EVENT_NOP when CONFIG_AF_RXRPC_INJECT_LOSS is
disabled (as include/trace/events/rcu.h does) generates typed static inline
no-ops for both helpers while still emitting no tracepoint code or data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218070253.6272=
-1-sowmyatorra@gmail.com?part=3D1
