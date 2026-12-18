Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619260;
	b=FHIEl85OCBHOnjfq3C16qBsTw5F9ZEIgwJ7jM5BjZC0zhaQyqanSUufse+JDlh1MnND1
	 EYhoPmjqojiGu4Z38OZcj8muxavTIGPPh89g4SOrGCK3mCOxd2LG9P969gc4pX6F3HQ3m
	 IWUcdmtPvtHism678Tl+hScXsNzhmOJSc+d4AOeMNfREoYDaG2Ker168DiZEeuFRRxbhV
	 spDbqwsPC+z+rjkMhOhA/p25QY2T7mKSTnFGjS7d36ayxtjFyjj78oDVgxekAa5YpshUj
	 d5zWkFb6271ti5huCRr7CsSmb2UpvhbWvQoI3DYB/pJOIH9ye7EtlKc6eHKSd9yrSOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619260;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jevBjjLi1iFl2s+d/fDmgm2sw/VDnc/sm7xWT6ZKiWM=;
	b=dFV8BM8omN3Ulm+hlnRElmOfgsPtZUuEhYh1mB8FDOds1JyUWoGYeDCTplPmRMrWDr1i
	 1HVaic1sHPZnyL96/kZuEIDvVuTfpb98NykFMw000U4ZtydeHoguelLkqB+4Zedtmee10
	 fFIH2mOKswkLZuoRYBMP+xjDZf/KMCPEzemVo0z/dcFOTslQi4S4ocpwowpzBbjd4j+RJ
	 45SRQ4/VgFWi+mxygodicOxj7CS8o2OK7s1iRqljh7A23NQIUi59EK+xlhvQ42C2ESYHl
	 NiUBPDxQFNmGuatB/DPj/zyG8qEG2t1oC5dNHmOXUaEe7VDw28/OQNcVF2waHLPj6jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kScLjEpe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48659606A32D;
	Fri, 18 Dec 2026 18:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kScLjEpe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AFB11F000D9;
	Fri, 18 Dec 2026 18:40:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619259;
	bh=jevBjjLi1iFl2s+d/fDmgm2sw/VDnc/sm7xWT6ZKiWM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=kScLjEpej5bh/0m07NWQczds1iita88cE0Hc+SSifKFO/9qkBkzIFvw+HJenWlLMi
	 r0FrVPrXu+vJZO+qXEHXWjQoVirZRueSZhUh69i/icFGYk0OJ6wvVW1vBajfrQjogi
	 bYYxScqEU9rBIUqsA/d6CSpEW1kAddNsONh+CO7RRnvsRP9IENEzwYRwvTjxhJRK0l
	 MYfZ30AnFqRRLtI6dMy9pEt3EB3jIFyibcoyI77sHWgDwE/wUT7kfJaESYSy0GHDL9
	 eTtWZhAudW0rhfAHT4vf9okOc2kOMSFLMYzSWr8FiYCCxok9e2k8U7n1cfv9OrYMOL
	 QF/4GZshqBY7w==
Date: Fri, 18 Dec 2026 18:40:54 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] iio: light: vl6180: init completion before
 requesting IRQ
Message-ID: <20261218184054.410363ac@jic23-hlaptop>
In-Reply-To: <20261213-b192-v2-v2-1-8aa4fa9f95c3@stu.pku.edu.cn>
References: <20261213-b192-v2-v2-1-8aa4fa9f95c3@stu.pku.edu.cn>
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

On Sun, 13 Dec 2026 16:21:43 +0800
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn> wrote:

> The threaded handler can run before devm_request_threaded_irq() returns
> and complete() an uninitialized completion.  Initialize it first.
> 
> Fixes: 3a545861716b ("iio: light: vl6180: Added Interrupt support for single shot access")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Initialize the completion before requesting the threaded IRQ.

Similar to the others, add info on how we get this interrupt.
If it is only for spurious interrupts cases then drop the fixes
tag and describe the patch as hardening against that.

> ---
>  drivers/iio/light/vl6180.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/light/vl6180.c b/drivers/iio/light/vl6180.c
> index aef8a5333442..219345866a9a 100644
> --- a/drivers/iio/light/vl6180.c
> +++ b/drivers/iio/light/vl6180.c
> @@ -716,6 +716,8 @@ static int vl6180_probe(struct i2c_client *client)
>  		return ret;
>  
>  	if (client->irq) {
> +		init_completion(&data->completion);
> +
>  		ret = devm_request_threaded_irq(&client->dev, client->irq,
>  						NULL, vl6180_threaded_irq,
>  						IRQF_ONESHOT,
> @@ -723,8 +725,6 @@ static int vl6180_probe(struct i2c_client *client)
>  		if (ret)
>  			return ret;
>  
> -		init_completion(&data->completion);
> -
>  		data->trig = devm_iio_trigger_alloc(&client->dev, "%s-dev%d",
>  						indio_dev->name, iio_device_id(indio_dev));
>  		if (!data->trig)
> 
> ---
> base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
> change-id: 20261212-b192-v2-c0c0c00c4dee
> 
> Best regards,

