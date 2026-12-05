Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455359;
	b=XGIZU2NNKXgQ/I6BMk57fPUVDBFu3cs4X7/Fm2GCoNAMT5G7mNqQ5dONzTHAgnbYhi16
	 s9R3QQ0Z1jmqvDWfcM78H0mhNC/mLtbm9yFyjpPl5rnZGTcbngzaIlOO0oisfzaTR1uXL
	 heWRTu+DtqI53iFcnHo3IY+5J+gEepafqR9ApXI7Wr7ZeHoKdzBU2UHz30Ss5bP7EYifr
	 de3F29q6xY8+ug96fvg2zeGr7HEJERmuYWuuQRxaDQV+tKXrZXUd5e4PEy6tD10c5RMld
	 JyRL14XSrr9C/FE+AdUE1digm7DRzjwLZc3nRaAp3Gq2XCE2EFi05jeSuAmisz5D1Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=C30BTXXuqktFcdlCOqVxVLCZYaqkdSJxaMH6xWAz1+E=;
	b=VMxt4w7ufRJXn7Yry0ksNEqphUKnV/RE1lkGoouXQpxQ5CB5/QRChx1Wmd4m24HOomaU
	 b8DiW+v948u4X9Mm2ndvuajQ0RAMsm3AFvdaks5s9/FIvWSxn4E1ga5dn8mHaXNdv8WFL
	 UTITFt+SxRs+i+EaLHp8RxgQy0KHQXLAyJQOPd+247md9rlQKBFZk2yKUlYIL2GFzsszd
	 Q2ZUwSthY8zHR4Q/iIh1YQbJ1pj0LGzlBKoIjUyT6U39sRxZIYSoigco7NiVIcM1XFtO0
	 Q/zPo9Lp5jXTdNnxwbg2bdZfAlLihfRZmfEuxuV2r6wbHGH/nuXPE4xoqoXd8GfqbtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAgdGyDA;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D98C606A335
	for <linux-trace-kernel@vger.kernel.org>; Sat,  5 Dec 2026 07:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D98C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAgdGyDA
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso998624a91.2
        for <linux-trace-kernel@vger.kernel.org>; Fri, 04 Dec 2026 23:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455359; x=1797060159; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C30BTXXuqktFcdlCOqVxVLCZYaqkdSJxaMH6xWAz1+E=;
        b=gAgdGyDAwzYlq+X4f/i8EuP0yr7ohoh9oNeEm3lMNd9kIYuOL1iLAA/hr8wknPaeqJ
         MqZWGRxaS6PVXFnArVzWiy6NMiEdCsHFtZySh3Aus/tgDqpbzy5swZH+KSF9crYP3uj0
         uiMA+t6lBN2jBdYuEK5lRC+pieRxhF9aDyVhNPmLfYGXjsRxqsja9SuWHjEHxJ7kN/Kv
         mN2j4e9dWVYNJzrl7j2OdFDcbw9jRBSbak/6cGrDSLbZ9CNMPmLRlyk9vYCSPYO4STh3
         Wvts8S5X1TW2x2k0EDRS0fo6w9LhXr7+R7B7lytN2PYQO2GoU2AvC9ALgWtCGPuND+x7
         80yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455359; x=1797060159;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C30BTXXuqktFcdlCOqVxVLCZYaqkdSJxaMH6xWAz1+E=;
        b=fsLcSfK6kZtQFTqYC+y1bXyoYsduOGEQKgOChZggHZwpy/Rwtf5Bn0F7/RaODy+W/V
         4/Vz7y1TdMjF5L/vWz7Y36Z4uvCYsc9AX3Yz0+d7wRQ+zRNlxdS6KHYXkc1DbjZCdQ61
         PYk6gE6Q0ctYvY+oq+/+OR2SeY7UirTny4u2hduhtlTNuSS7oSzrzkC0w/0GgiaAINQb
         MdfSYlmmBQ2nqv3NpKH7RD09CXgQTkVW89Nym0UGZrR7wdgldOORHghvMHQPpUXB6UTu
         C8pCUKjhlB6gKBWCr79+Ti3W/wcOLvoAjGHjJL1mCwLdiUW62RnNlPr2mWH8s/fXskYC
         aBFA==
X-Forwarded-Encrypted: i=1; AL+hErFLpwoKCZGBDb4WtsmsucJ8I8e2JppvHTvcaGq/s+mQRhAxMae9OEGz+ULTOkJvY4AapEEPJEVAVzQn22YxIbbYyQY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDmKLCtFqeGQ6tz672m56XkapelMKD6SmfyrlJk7/vEkfe4uBZ
	/4G2eMUFLjWbSSBkVz9iugXj0B/xH/FkbrYjBSrXye6PmugBRAqJl2UM
X-Gm-Gg: AZFdTZfzanVWPcTzkeFYWwFzo70dTyQAFDLezcX5P7Nhx9BtXBbx3ZRA07zOVHeQDl9
	z4/BlvTtqjQVMHU19d68s73t1hTmT0B+VTN+6O1rEnLPP08sHSNwLTEUI37I8JBeHoHp6VIZXUs
	9BkFoNxbiIB1Q6fUIvTlKMU1vys1Dw47i3gQeG9LArxoDLUJazhTDTeYnBGcojtaIM56aavjg1X
	80vmMLoZz/81WoaUWftCoejsGn2e/4DtCtSwPhydoa+1sXT1gjUk3MoKuZqSSdpyb91vmFO5Oa6
	w9COwylurHRPwS9NBf8z3sjwP2c5hugsNWqN3tya2ZmURsk9MkUVpcohXHZoIdIc+36juyxRpIt
	FYKdSD1qDsbFmN875FIMQHmDn4kvHtwHSqW0g0Js1xT92aXR+lCrIar5MbYpqnpWQ6gPjeo9oAt
	N/lPCEsUcSkFNu5cdVjOf+D++Zl2yA4veHbc2irEN4mVP6uMxmws+ebzD3YeT0HD7W/MZUK+W6y
	UGowVpdo68TDV0QijsdqMZAn4cTqHZP6XIICcp7I52HQtPaccB/wr+PEiiJS8qGOqIKMY6I+iTI
	QEg56kq9oDMT5+k1nLvtmPwGt+usZWKDwzkg8+5o2byGjxHU+FRukvnB6WqKsfT1+y4Hr7uMDap
	0huAiMeRJKCUEfNeyI+6qyF8H9V36GiphsSE=
X-Received: by 2002:a17:90a:e704:b0:3b4:f92:ade8 with SMTP id 98e67ed59e1d1-3b5e05493fdmr4000812a91.7.1796455358528;
        Fri, 04 Dec 2026 23:22:38 -0800 (PST)
Received: from localhost ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm12861550a91.2.2026.12.04.23.22.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 23:22:38 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 07:22:37 +0000
Message-Id: <DNCM9Y5L54DA.1I381KX1BX8JY@gmail.com>
Cc: <rostedt@goodmis.org>, <mhiramat@kernel.org>,
 <mathieu.desnoyers@efficios.com>, <daniel@iogearbox.net>,
 <andrii@kernel.org>, <martin.lau@linux.dev>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <song@kernel.org>, <yonghong.song@linux.dev>,
 <jolsa@kernel.org>, <kpsingh@kernel.org>, <matt@bobrowski.net>,
 <ihor.solodrai@linux.dev>, <emil@etsalapatis.com>,
 <linux-trace-kernel@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf] bpf: Take the RCU lock inside the raw_tp recursion
 guard
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Sechang Lim" <rhkrqnwk98@gmail.com>, <bpf@vger.kernel.org>
In-Reply-To: <20261130151752.1529419-1-rhkrqnwk98@gmail.com>
References: <20261130151752.1529419-1-rhkrqnwk98@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Nov 30, 2026 at 07:17 AM Sechang Lim <rhkrqnwk98@gmail.com> wrote:
> Fixes: f7d327654b88 ("bpf: Have __bpf_trace_run() use rcu_read_lock_dont_migrate()")

That was my diff, sorry.
Things have changed in bpf-next. I don't think we need this anymore.
Pls prove me wrong.

pw-bot: cr
