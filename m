Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435105;
	b=E4dYg4VMqlRNgZ5F6geGvTWwXf7Dya5twubeznXs7i7DFDrOh5TgZncefOnOE5GNesGm
	 MtBkEFzqZJd7G0vLk3/p6AzdCkKWs8HDipJ5FHleNoBH19pQzoS/KrHYc+8yrGGTXxXs6
	 kc2jMVJ5RmBskbm6Aj1TaatJsTdiCJScndYsGZq+pSEQlqx0x96Oz2To0X0JMEz2bRBnY
	 oLG8DvSWk106NHpHlROotJgd6SViX2+qi8ZNUw14zliaoFAfFZnJLuuQ2E5jc4x/Bxaw8
	 HQITP7gnZZh7ReVpcqvxX0jY1KNXsG7vo1OsMg3Z2Vz2S0Rx9JqaSNZdzKCx758X4dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+meVkULPgwhGknbNX676I4hnJp1e0Fc2x+6KFZGoDQ0=;
	b=mx4bnpOn5QB9hQcwqOhEcgt9aBpJ/qGhWqYvGEmq5iESXm3NCO5jkhzYclpjNjQEEfC1
	 QgRNtFl0gQtOshoMjI+6r/HBC2y3NCIFl/Y4qXfLynWyqwsiAJQ0PfnlPcDSLsqDR8IjT
	 S1eTN4BESZn2qWvWtysv4TStLG6xFvyIICmHNkiiMp4LKgcU7fyo/3AjZ8kEw27UOJuN2
	 wIwis/rHbKppIrnBzFVSDBTukOtkIkjdoFsigKVb1W/vh0wurQg3AkkgCmCMQLzP/WQxS
	 t6WNabSlHKjsIYnWQMfWQ00NcDYkRytIFw2eGiH1VrKhdVVmOOY2ZahsabATlAL7gEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPyCdNxj;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFFD606A322
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AFFD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPyCdNxj
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so15826865e9.2
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:31:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435104; x=1798039904; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+meVkULPgwhGknbNX676I4hnJp1e0Fc2x+6KFZGoDQ0=;
        b=zPyCdNxj3ONp3yW5ynpxCw9Z9ntQhMyxZomc1UtDSfvG/byMOGxyu+thzR9E6gzRb5
         6N0NzUNpDxdyhW/tj1iG3FI+z+my4evJJMvrD0OiMev2ckipfdOv5yt7vAjLGE4qRYUX
         Mk18/EwbzzwuVHx9lSRVz8iAGJD4eUURtgOC4O1Eq8XmrLcCi+ThpJk8CEI9gRjxizsZ
         6wNU1/ChwuPjg4i5GEe8irIDgdaXSnbgA3y72zwmSOmDkjflxCGAsfbpahtDMBiuLHb2
         SZoWO4QeyFSehYdZaLTLiNIbf7fVaFsX8ca0X2udlmvS24znztWec4slDG38ZsNYg3Kp
         39WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435104; x=1798039904;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+meVkULPgwhGknbNX676I4hnJp1e0Fc2x+6KFZGoDQ0=;
        b=jL7hh7Idrvl2v+a8RjeUDHqtN2OEr26Gn13oLr4IPavVVYD2z61KCe/Kgw4AlvTLC2
         kS5llHW0QtI3aHmB+uvgSCsZgVPUJNggDXuYDkXTL8PaWi3H5NY+MPsCjGZtNIYyaA/g
         sxP5k/deHLecxGx9CHaeXl5kt7DV8cOJWoFK7IwSfUoXWAQq1+0vUynmCGFC6arnw2G9
         exbh9MneslHbmqurdyEmQK7oCb1s2p+Oreg5lAGt7DJ1FJqtlNaa7P5IQ+RZo3vKKojX
         dtSOwWd3Oj1cem07mjhyjzfnm8HL5V1vw3Qjt9uzKgBvbG2FY2R5q2QelHORtPrO+UNV
         Cm9g==
X-Forwarded-Encrypted: i=1; AL+hErHi8taxq+PJdM1HNCIVCv+p6FS9ppB7PPYz+3Uc+EEP8iEE4xKpCQxEDF6jXldFJ7+hfs/CUjL7oPpZHEIqkBr5Atk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPzyAMaFU3UQai7MRwtuifX0HeQ+Drn7QIuYat8Qodz3WOXiB/
	nzE3zRu5bF+i+kbEPLOAi+Kty9ef0/eg9FSg9Jtkj1sK5DX5qADzkdQB
X-Gm-Gg: AZFdTZeDEHJQwQpOHLGi7y+bUWYH16x5UVud8tJuFRj0JqTmKHTpN7uy+qDaiuUN5fI
	/8XlnJmi9QgjiUnN8vdg+z2C8thK6hX6WKsPtW8hInQpaj3YoEUz036ZnbltJd3RemvtJK5q/pa
	IoMi9sbyUhBxfvA1PJfGcxgyIicsvapz0C8ny98sJLrhIBmz8b0QtRqMvhw8EtfNNdfOkjbavKD
	RE0Lvc/NypkilLSHCwY8dl+2Jd/bbEKHwm1SiCKPS3HGyuhMfW8bFhPksebECXBNrHhDwle605v
	r8pFymeW05j7b1aElgmXYjXWdNhZL9do+zAhRWog20zzTCqJBFnb0gBM3QQLAOMlPPsTnh8EVI6
	nbm0Fmls0BzV3wHr3hGg335yTKOd2p/8CEq8RduW/JFY8rpzqB4qCAU25EBDaoqVH2u+UwKh62R
	6otpGukbk6VBndoQWSohnfYQSBE8rEbPvNDo5TycJzNwVUvwRXGBc5Z3DxX0p6Xwf5F9+i79xSx
	W5ZAFfv9jkz1BrNqJKRp9rTeOfgcwf2OoI3z0v0T2MG82lILYNP0aYW4A4bpxy6w2O6fRFNOjsO
	UyFm8rdI1eulbabol4eo2SwbCs2ME7VS02jYZRw5vYoHW/Y46ZlbxK/F6j7RM/vJ51W/7pOw3yg
	Yz3lB3ulFik4=
X-Received: by 2002:a05:600c:1d2a:b0:4bd:8bd5:f38a with SMTP id 5b1f17b1804b1-4bd936a263cmr49471655e9.10.1797435103889;
        Wed, 16 Dec 2026 07:31:43 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9281374esm31827235e9.0.2026.12.16.07.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:31:43 -0800 (PST)
Date: Wed, 16 Dec 2026 15:31:42 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Lawrence Lin via B4 Relay <devnull+deduce.gmail.com@kernel.org>,
 deduce@gmail.com, Masami Hiramatsu <mhiramat@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Petr Pavlu <petr.pavlu@suse.com>, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>, Luis Chamberlain <mcgrof@kernel.org>,
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen
 <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, Stanislaw
 Gruszka <stf_xl@wp.pl>, Krzysztof =?UTF-8?B?V2lsY3p5xYRza2k=?=
 <kwilczynski@kernel.org>, Yaxiong Tian <tianyaxiong@kylinos.cn>, Tiezhu
 Yang <yangtiezhu@loongson.cn>, Mitch Hen Chez <mitch9654@gmail.com>,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-kbuild@vger.kernel.org
Subject: Re: [PATCH RFC 0/2] ftrace: Drop weak function entries of modules
 at build time
Message-ID: <20261216153142.043ad2ff@pumpkin>
In-Reply-To: <20261216092130.58e4b857@gandalf.local.home>
References: <20261212-ftrace-mod-weak-buildtime-v1-0-65531f7459df@gmail.com>
	<20261215155952.40471032@gandalf.local.home>
	<20261215222547.2715a8a8@pumpkin>
	<20261216092130.58e4b857@gandalf.local.home>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 16 Dec 2026 09:21:30 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Tue, 15 Dec 2026 22:25:47 +0000
> David Laight <david.laight.linux@gmail.com> wrote:
> 
> > Is it worth putting that code into the module loader?
> > It processes the symbol table, elf sections and relocation information
> > while the module code is still writeable.
> > It could probably use the relocation info from the mcount section to
> > directly patch out the calls as well as determining which symbols
> > (if any) they apply to.  
> 
> You mean on the user space side of the module loader?

I've not looked at which bits do what.
But I thought most of it was in kernel since 2.6?

David

> 
> -- Steve
> 

