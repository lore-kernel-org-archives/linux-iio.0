Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639018;
	b=v+T8iXkDcw+g0fSvhXRk7gqABQrBAk50vqtwPUa0pXitpmPp9D0xbnZSIguvs3SrZTmY
	 PUrir0ZcxLWril3zRBrZIKKMuK9qJ2HktQY26HXEdTW78yD7LozrXquGDy6jtCTVCi3Oy
	 HWmYcQSYGwc79LeVIDQpURtfn827SNB/enGhP6IO3Ln2yZ3pPSSCnJojaFlzfvb0Xz2SI
	 00wwk2cKB5m4Oy6hnHkTI95YRmiECPTNkK81zv2+Ck0mtkuDLGJ9czsICLsguzL4CwiD9
	 IcikZvGksnaTucdWGaQ6TmWWpK2b7XSVvcN+xz/soms7ag4XEjhCYJ0Ma/jsQ9myhuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639018;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XSg6F4AfWh+hTG9soEf/ce9U0E3hyzVBUhYI1VRKWow=;
	b=ayBt+Sgx+CLiHGeSVq40zBVZ9lUq/DNEX/9CIEpvXLTtMchTU5R5cJgM43ZvJGmuOJbb
	 qUYZRp19760Jd1Ltp/mMF2T+zW4QHUvIAeZrFheJ3knKu94/U+KUNGiMxfqLLucgfWS+g
	 58t7e4H+7r1g8F+OSl+G0sKsiWGV8oTODC3thCvuISKrFSEQ0U+ImRg07z+CFbxlpcMeo
	 HsC5L+vEMbSY9cncWn/uQhHqgI2RwhsFaP6VXIcdI+y81KyS+SZnbMazquzgAUO2wL+Pj
	 xJLX/aVX7Y5jq45GUi47IuFd8CAbXOuqFKr5K3aby/tedOVWyiqvUi465tG6OPtw8Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icSq5BHt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE8B606A335
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 13:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icSq5BHt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB1261F000D9;
	Wed, 30 Dec 2026 13:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798639017;
	bh=XSg6F4AfWh+hTG9soEf/ce9U0E3hyzVBUhYI1VRKWow=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=icSq5BHtE8YigE3DEIfTx5NHvin/I5UHQPGvMxrQ12wxzyfMEL8g3yDc+HEhphu59
	 bz437fI4sXIhGGOIgndK9k5ec0zxnAt/0XeoLHx7sgMDEbgIMK0VRRBhGCpbpXRVVT
	 O8Jhc8n6dVcIy57NFRN4mkvnS8f7uKN0i58ThZ8KymcqwmwCxuS4QBMSBSQHwE+qs4
	 BYD6OxN4VCqJqXzCOCWEsVr4nup0tXk1hl8DmoLmsXC/4XMGqVmJkFVQPFv1yOCgbz
	 ylqVOBNMrKsme/nleyNb0PAhfhtzXoHpec0HrAB+L/+YlKU88Ufwhp8DDVLLHO6Q0n
	 JbiPjA2Vh77Pw==
Date: Wed, 30 Dec 2026 13:56:46 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Cc: maoyixie.tju@gmail.com, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Denis Rastyogin <gerben@altlinux.org>,
 Nishant Malpani <nish.malpani25@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 Crt Mori <cmo@melexis.com>, Antoniu Miclaus <antoniu.miclaus@analog.com>,
 Jagath Jog J <jagathjog1996@gmail.com>, Marcelo Schmitt
 <marcelo.schmitt@analog.com>, Marek Vasut <marek.vasut@mailbox.org>,
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>, linux@analog.com,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH 4/8] iio: accel: adxl372: check the FIFO count in
 adxl372_trigger_handler()
Message-ID: <20261230135646.5f61913f@jic23-hlaptop>
In-Reply-To: <20261214-iio-register-value-checks-v1-4-2b1df35ea10b@gmail.com>
References: <20261214-iio-register-value-checks-v1-0-2b1df35ea10b@gmail.com>
	<20261214-iio-register-value-checks-v1-4-2b1df35ea10b@gmail.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Mon, 14 Dec 2026 14:44:04 +0800
Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org> wrote:

> From: Maoyi Xie <maoyixie.tju@gmail.com>
> 
> adxl372_trigger_handler() reads the 10-bit FIFO_ENTRIES count, subtracts
> one sample set and reads the rest into fifo_buf, which holds 512
> samples. A count that leaves more than 512 samples writes past the
> buffer. A count below the set size wraps and does the same. The chip
> reports at most 512 entries and sets FIFO_FULL only when the count
> reaches the watermark, so this needs a chip or bus that returns a value
> it should not.
> 
> Skip the FIFO read when the count is out of range.
> 
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
Applied to the testing branch of iio.git.

thanks,

Jonathan

> ---
> Found with a CodeQL-based static analysis tool that we are developing.
> Reproduced in a userspace harness under ASan and UBSan. Not tested on
> hardware.
> 
> I used an LLM to help write the harness and this patch.
> ---
>  drivers/iio/accel/adxl372.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/iio/accel/adxl372.c b/drivers/iio/accel/adxl372.c
> index a880ff4bfce1..7ec9bc6b249a 100644
> --- a/drivers/iio/accel/adxl372.c
> +++ b/drivers/iio/accel/adxl372.c
> @@ -713,6 +713,10 @@ static irqreturn_t adxl372_trigger_handler(int irq, void  *p)
>  
>  	if (st->fifo_mode != ADXL372_FIFO_BYPASSED &&
>  	    ADXL372_STATUS_1_FIFO_FULL(status1)) {
> +		if (fifo_entries < st->fifo_set_size ||
> +		    fifo_entries > ADXL372_FIFO_SIZE)
> +			goto err;
> +
>  		/*
>  		 * When reading data from multiple axes from the FIFO,
>  		 * to ensure that data is not overwritten and stored out
> 

