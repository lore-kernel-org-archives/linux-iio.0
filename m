Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413571;
	b=IjG+M5IHyEMNHG1nuNcfvVEBoY8uUglq6oOkKrgArIThXc3wG0ZhtI5FzQnWxDgCuiQR
	 NsdkvoFjI9jDmb3JY1c+JBx59SPUDwEe+h7dsIa8tixVn7PnpA06ZHmmiYWtJpqjezevN
	 WLXmFLK4XsdCKBnCQAJhcBmXQ8Tq71NRmbZrwE8TE1Y9aB5Q1IvCnn1CY1kHIrl0iI226
	 ccSj4rFFggvo0VNjHtSgGCZ74qRonlZ/6wK67BD/QAnTxEtPDHeie8mfozSKWxnrh0n1G
	 c2yrR7G/N+0MrLC3lb98wJEE3YO18PG6h/XUVKf3HVtpxEAB9bwtfNyK1/GmN5WjE5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413571;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=ETebUfGAXp/i4ZBeqF8YsTzJua/ZLEwMLI1xTbeDY9o=;
	b=U6/mqjurFN9EA2JVM4QKD/3Nt67wS1jhBbAqFTxx0iobQ3U4E7SqV9ucdRtXYx77j6Km
	 UJA1xpTXLyCVo4S5tz4gooRYbemBWSqV9BpUFkmxMgjseipkis6HjZ98+1RduSZZMaBiv
	 6HYI2ikUES4rNZ3R/o5eeKzL9Gi60U4TKsa6qjUlMuJcvrlVCMTvw5lQBgsMC8gGOu/nz
	 9Dbe150bGPg86q9r1FTQqHGaHhfZb7A7I6aNCAnTsVDcKRPAA4M7ik0SVgYjruHz2iLDD
	 VE2pxxBM+03Q75HVp8Wt3P5XsoZtxdn/Xl9i+dCtypBMq5msgchAZFGRUPtehyMJGrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TWdW9sev;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08725606A320;
	Wed, 16 Dec 2026 09:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TWdW9sev
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC5111F00936;
	Wed, 16 Dec 2026 09:32:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413570;
	bh=ETebUfGAXp/i4ZBeqF8YsTzJua/ZLEwMLI1xTbeDY9o=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=TWdW9sevuDw0ycvXCKY9AsmO8UdedgY4bQ0FDV0cqyOjRaTJLVQIXiDRTTdXNgI+o
	 v37dzAtq4Mi3NCu/gqQpzH+v/Hf4LnDzqc/wxuyTwgshGr6DqAEcAUkhitloJg3gsW
	 FT8Tlk4It8/HadAOrhbYUOk3I3z5nFrGxQqIbnb7D6udaBYmu6eSftSxLq10JVOibt
	 S2wGFKWWjk6YXAYh/Y6XuUVD5gMiqd9jjx5i+v7ti2aEoDKEnf+OoUDe04WUYRDChs
	 YMoeGofLzWlVhxT9We1dHUjgbKEQt3i/klPFQwGinAkCMbG1Xvq0ZFLmNsDRTdPJFx
	 RE0Rzm71oyqSQ==
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/2] iio: accel: add a driver for the Bosch BMA530
 and BMA580
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Haipeng Lin <jimmie.lin@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261214-b4-bma530-v2-2-b309a8948973@gmail.com>
References: <20261214-b4-bma530-v2-0-b309a8948973@gmail.com>
 <20261214-b4-bma530-v2-2-b309a8948973@gmail.com>
Date: Wed, 16 Dec 2026 10:32:47 +0100
Message-Id: <179741356716.18224.7622605738565602132.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-14 19:15 -0500, Haipeng Lin wrote:
> +static int bma530_resume(struct device *dev)
> +{
> +	struct bma530_data *data = iio_priv(dev_get_drvdata(dev));
> +	unsigned int chip_id;
> +	int ret;
> +
> +	guard(mutex)(&data->lock);
> +
> +	/*
> +	 * VDD may have been cut while suspended, e.g. across hibernation,
> +	 * which resets the interface selection and the configuration
> +	 * registers.
> +	 */
> +	ret = bma530_read_chip_id(data, &chip_id);
> +	if (ret)
> +		return ret;
> +
> +	ret = bma530_wake(data);
> +	if (ret)
> +		return ret;
> +
> +	return bma530_set_config(data, data->odr, data->range);
> +}
> +
> +static DEFINE_SIMPLE_DEV_PM_OPS(bma530_pm_ops, bma530_suspend, bma530_resume);
> +
> +static const struct i2c_device_id bma530_i2c_ids[] = {
> +	{ .name = "bma530" },
> +	{ .name = "bma580" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(i2c, bma530_i2c_ids);
> +
> +static const struct of_device_id bma530_of_match[] = {
> +	{ .compatible = "bosch,bma530" },
> +	{ .compatible = "bosch,bma580" },

So devices are fully compatible? This as to be explained in the bindings
commit msg why they are not compatible then.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
