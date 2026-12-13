Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797191580;
	b=FnZhQYnLPn97ryBErQ5N1yI0jtKI5OyQnXFtWVbYi3KtECucb0eUO7GAXsLPftYJLAGZ
	 iON7GCtZccrVSuswPTPGwj9/ak5lXP5bGJ/zrZqYHf+sqBiTtMLOywyKdw0S/2Uk5VIIG
	 WdY0Hp8F31sfXQzfvNa899ISq6kO/egMbrdibd5zdwQMgxpeMN+zt/Gk7Uap08ZeT/dJB
	 UGZoP6S0L3qCGVv2r37CN2pT7cmvfBHa8anyyHsLLpdKMaVz2OprbacoI+4eXrjacQSUw
	 Q0vRypV+T5OdXi2mg5HiCPM9u5Mq6C2CWmqnrl2Vvs/m/dSaMxwY2tzCg9AJJEJK8Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797191580;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8yDQ5zz2pNuD/Pub/VDFBa3pqpqqzSEUneDLMI4Y9n4=;
	b=z0z+QOwNecgIAIy2j9UuGCPI5KUkUGCYiKGZjV7GkcXB+N0p14PuU/E8rYlIUO9nGvjZ
	 S96Rwo3cXJoPbMdFf7v/AVBxfs7GnXpLyK0gwCfJOtWqF6/p16VxbwYvevmtcexpqlGuI
	 nXSA/T8xYq2ssONPSahutPx1E2G2PiKmc8aJcnQTx8MuDn9SU9OU/BH2qUgHTcxwwHC8G
	 uGroC7KeBfhjRxMezfdbAp7zcCDNNs0cBlgRwFSx6SaUHnK9uajOBIG4J2wMRaGnCK1WC
	 rHZ3RDVQjnyq7Xb+VQmH/6W3+dz2SuLT2i2WHTbrVkdpNnplJfNjLqm+N/WwXQOK+aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAuhyRLz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C727606A31D;
	Sun, 13 Dec 2026 19:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAuhyRLz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AC5A1F01562;
	Sun, 13 Dec 2026 19:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797191579;
	bh=8yDQ5zz2pNuD/Pub/VDFBa3pqpqqzSEUneDLMI4Y9n4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EAuhyRLzv9LOKiKr8gH3FrghjRKtKy72d6NF17j4S3JilXzYLKnFz/hXWcSFU6yKU
	 4v7I/9okt2yg0wJzPd1IWJCKwL2VjwpibL88rdGNx7sqm5hYe2H/yIBG0jZjMVU85t
	 C01mYQg9/HwM++qkgRJ/7OvWq7bDmAJFP4TOBZYoQ2j03pJlkXa7F9GpF2N6F6hzkC
	 KvN1k+2gw6VgpFrF+KNp9b1gMy+gLng9eF9b6Sv5xHVcDrCWSo6XHEGEg2chVQLNI1
	 q/Q8fvC5IftjhTNTsOtL36kU8QuSPBO/Hvrnk3hASjm9K4jr2cOSE/9wObVMBxEYB0
	 xTz8q1cUkQ0wA==
Date: Sun, 13 Dec 2026 19:51:30 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jaakko Koivisto <jmatko@utu.fi>
Cc: Andreas Klinger <ak@it-klinger.de>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, <linux-iio@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v3 1/6] iio: chemical: sgp40: Do not convert I2C errors
 to EIO
Message-ID: <20261213195130.33112e97@jic23-hlaptop>
In-Reply-To: <20261210133756.1122466-2-jmatko@utu.fi>
References: <20261210133756.1122466-1-jmatko@utu.fi>
	<20261210133756.1122466-2-jmatko@utu.fi>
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

On Thu, 10 Dec 2026 15:37:51 +0200
Jaakko Koivisto <jmatko@utu.fi> wrote:

> Any negative error returned by i2c_master_send() in
> sgp40_measure_resistance_raw() was caught by the
> branch guarding against short sends, and the error
> was subsequently replaced with -EIO.
If we end up going around again for other reasons, please wrap
this to 75 chars.  A bit less is fine if you want to follow a different
convention (some use 72) but nor 55ish!
> 
> Check for any negative errors first and propagate
> the error without conversion.
> 
> Fixes: 1081b9d97152 ("iio: chemical: Add driver support for sgp40")

Wrong error codes aren't generally fixes.  They are useability
improvements. So drop this.

> Reviewed-by: Joshua Crofts <crofts@kernel.org>
> Signed-off-by: Jaakko Koivisto <jmatko@utu.fi>
> ---
> Tested by forcing i2c clock to ground, and checking the resulting
> ETIMEDOUT and EREMOTEIO were now correctly communicated to userspace
> instead of converting to EIO.
> 
>  drivers/iio/chemical/sgp40.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/iio/chemical/sgp40.c b/drivers/iio/chemical/sgp40.c
> index b2b5e32a9eb2..3a239fb6847f 100644
> --- a/drivers/iio/chemical/sgp40.c
> +++ b/drivers/iio/chemical/sgp40.c
> @@ -187,6 +187,8 @@ static int sgp40_measure_resistance_raw(struct sgp40_data *data, u16 *resistance
>  	mutex_unlock(&data->lock);
>  
>  	ret = i2c_master_send(client, (const char *)&tg, sizeof(tg));
> +	if (ret < 0)
> +		return ret;
>  	if (ret != sizeof(tg)) {
>  		dev_warn(data->dev, "i2c_master_send ret: %d sizeof: %zu\n", ret, sizeof(tg));
>  		return -EIO;

