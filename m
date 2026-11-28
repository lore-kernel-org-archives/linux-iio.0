Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795899784;
	b=qy+ChlN6J2isbwEPhBnizSHVTxQE/zUCysqswdqA8YbSn8wAvISecg93Bn7YcEIhjkBz
	 NXusbxKpEiVa5TxdOq5IZ4MAOB6kYiqVPhrR98nva66q7Zo/qbdo+RYfEprm9jx5mqMLG
	 Dm/UVb1QWClMALS0VdhxmSGFu11ohWl4hny9AIEF3cNhOMDMXngo4zTj1PhnMiDwbdNOf
	 kgIkBOPyRpj+Tc3JdxEp7M9cIMPjYu7KWIAPJHcoU7e3eqhHV2W5bqRBBkBekfxpI2xzI
	 ke1MlzoMMSe8qa2Eo+A2wud3fZ73VP2FShVGeltn6wFFvGUqwSki+PjkFGirUqUdyRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795899784;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ozzDV2LXYmc3SqNg5ZmVrBpODE7tpWmIYMXcaTGxZJU=;
	b=03E7Mw3lL7Q2bMhAhnU+mcoVV7kOU/hnyd4w8TJN1OpzeGosqGoyH8ErWZt903QnVghi
	 rhzVXBSuXs3pKckZUgFqXgFBDNwca00niAwhpeke3epNwhBI82/BNOd+DjTNW1m419+Z4
	 rnsxEf+FZHhqg1T0GmXYnTG8tRlVchrCoSDGKuzj0tVVWjFS9zxwBJ/Jn8lrZ3TK49nvn
	 fDtrxdCnWo0gwWfxsG9wV25m5Pg/gGE2xc3mQwZrxuR9ORjopGoyxpnAi++wbK+VMA0oc
	 zVGVyd6rbXNeIetgLCMv88dCF+SiXkPkkR2ws3MC8A3gybOTq0ywve7U3bnOyBvQEXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUhzN1in;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BAB1606A31C
	for <linux-iio@vger.kernel.org>; Sat, 28 Nov 2026 21:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUhzN1in
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F89C1F00897;
	Sat, 28 Nov 2026 21:03:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795899783;
	bh=ozzDV2LXYmc3SqNg5ZmVrBpODE7tpWmIYMXcaTGxZJU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BUhzN1inPdsKyyDzKhvmLJ3VdhltfM7lI7JqK8w4vClPoaqwT7HOCzAIIViP8Z8TD
	 qe/HDswTYuRQTX10bd6pca8et7FU2xuABDJuXE56+mYclZsNxopw7Pra3nbK7ZE+YS
	 ELiwpXkzRZzH1hhcPm7W1Y0FT7sVpLiJD3egQEK9JRDxHktejMwalH+aQ9XtHg4Pos
	 aJV8ygiVy4gh1Z1DkG2WJ/dwlE+Ov1AV9ttEcxSmj01B5KtbnoC9kj9TVbmITUSj4f
	 gfWPNKAawDfNPab8dSlarKqvuBugt0PbC5fjcwOxUNwbyOABXvRX0ftsEp48604bkC
	 nZmhPmfalNMFg==
Date: Sat, 28 Nov 2026 21:02:58 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, Marcelo Schmitt <marcelo.schmitt@analog.com>,
 Antoniu Miclaus <antoniu.miclaus@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, linux@analog.com, Jagath Jog J
 <jagathjog1996@gmail.com>, Andrea Merello <andrea.merello@iit.it>
Subject: Re: [PATCH 0/3] iio: check register fields used as table indices
Message-ID: <20261128210258.7eecc0c5@jic23-hlaptop>
In-Reply-To: <20261123135554.2983499-1-maoyixie.tju@gmail.com>
References: <20261123135554.2983499-1-maoyixie.tju@gmail.com>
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

On Mon, 23 Nov 2026 21:55:51 +0800
Maoyi Xie <maoyixie.tju@gmail.com> wrote:

> These three patches add a check where a driver uses a register field
> read from the chip as an index into a lookup table. Each is the same
> kind of simple check as the recent rm3100 patch and returns -ERANGE
> for a value that the driver never writes.
> 
> A few other IIO drivers have the same pattern. I plan to send those
> after this series, unless another form is preferred.
LGTM

Applied to the testing branch of iio.git (so queued up for next merge window).

Thanks,

Jonathan

> 
> Maoyi Xie (3):
>   iio: addac: ad74115: check the rate code in ad74115_get_adc_rate()
>   iio: imu: bno055: check the hw_xlate lookup in bno055_get_regmask()
>   iio: imu: bmi323: check the config fields used as table indices
> 
>  drivers/iio/addac/ad74115.c          | 3 +++
>  drivers/iio/imu/bmi323/bmi323_core.c | 9 +++++++++
>  drivers/iio/imu/bno055/bno055.c      | 5 ++++-
>  3 files changed, 16 insertions(+), 1 deletion(-)
> 
> 
> base-commit: 7e1392a42ea288d70a266f6553fe06f57f8647ea

