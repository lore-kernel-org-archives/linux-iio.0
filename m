Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796430346;
	b=I5Kl+1odLwN8gAJ/UCb2oOd7hRRZaZtGRDwxqT0ZSzAdZU30IqXZtxbsbL9zXOJzrgaG
	 tAfARB+J1R9ECm2NLD9Qj4TOJZvxfPa2F7dJ3OD5mA5wYSVRF43B4lLIVqbWZF/7WnBNW
	 z2GdtBEqJ0SNs96YffKUzLMjZiWwPMxBWNPXCwry03qnZmuiAltgD2Qv+vx+S8XA+30RP
	 SPV4CbKwaA/zPAgR1lVQNmgLOJPR1uPr/Rl9enyt+sCsoCMGVjJdEDAGC+dsV+vt1whwN
	 gaDlX0I2n/YZBCIWhS1gN5vAQohcsW2glkRnRCAWcCpTL4sPj7sxLARe7U0UkLv3B3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796430346;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Smf6jmHxFeYpaLPU0RMU2ElPNde+vBrzQE6Z46X2xdg=;
	b=uNZA1KKrPNBOiCPqqcr+cGJwZdiZ4tsjjbq+GYjtPyrIsRnawqerSIDpSsmIlVPZQH/b
	 MGTj67H0WkqAS65RL5uukjCwLAT6gho1Vd5IDxTgKyTlDxUZLVqHXxkmJWQ9tOmEsitu8
	 1F4ftZW0roW6+6XSdRBU+8X9rqjMhtMqhRIobuq5z3JxB7ZWq2bjCUxK7YB9JWFiLxGP5
	 46vEyGTNAWQcsiSSzboZSfoaEiakhD1mmdElWYWQZyGq3zLAsMGiKFcQvy2X88wQESGQ4
	 TClzACZaOtEqjoOgMDr+v94TmRszX/v7Zzkd96pZxSU2uDFzVyYbUB9BvTulDXJ//fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4YjMjk5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F070606A322
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 00:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4YjMjk5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D5A51F0092B;
	Sat,  5 Dec 2026 00:25:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796430346;
	bh=Smf6jmHxFeYpaLPU0RMU2ElPNde+vBrzQE6Z46X2xdg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=g4YjMjk55sJrsFG20JzkGpOZfNWlTEUnQbvoQeUckeLVOEAGGsp/AzHs6hENA4hzm
	 JvMF8/rHTzTRY+CTnLya5+zkIBKe3gaiuZa75QCCGEQ8/CaC4SwUg6u8gvm6556ELa
	 E1/efeWOk4zT3GvsxnAEnj6ixQfDlwiGh1Qu17oopr8A61H89w01WMOeljgzLCU87q
	 MMKZMDLh7dP1xSQHk1lH9u+SPCOiGkDH64vWqbpAWlGC3w6rX9fBPqU6KDgHtc5ojC
	 e/5vD3XqFpk2r6qabsDxoVcN2RmFeemR3k6CYMWjud12y3cXeKfB51cxFBcBNsCy36
	 oS6Aibz/HjJTg==
Date: Sat, 5 Dec 2026 00:25:39 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Arnav Kapoor <kapoorarnav43@gmail.com>
Cc: rva333@protonmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Daniel Baluta <daniel.baluta@intel.com>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: imu: bmi160: fix SPI initialization and reset
 sequence
Message-ID: <20261205002539.137560a3@jic23-hlaptop>
In-Reply-To: <20261130025328.19888-1-kapoorarnav43@gmail.com>
References: <20261129-6768-bmi160-v1-1-0182ea92e91d@protonmail.com>
	<20261130025328.19888-1-kapoorarnav43@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 30 Nov 2026 08:23:28 +0530
Arnav Kapoor <kapoorarnav43@gmail.com> wrote:

> On Sun, Nov 29, 2026 at 10:24:00PM +0200, Roman Vivchar via B4 Relay wrote:
> > On power-up, the BMI160 requires up to 10 ms for power-on reset to
> > complete and defaults to I2C mode in suspend state.  
> 
> Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>
> 

Applied to the testing branch of iio.git.
The fixes branch is more or less closed for this cycle so this
will need to wait for the merge window.

Thanks,

Jonathan

