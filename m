Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780007;
	b=nAVwSbNqVOyOg+eH7v7P1mKXzZ8Z+pQbN6HdCU3ypNBdIDZz2LFIhrQRcjgqxBeuS6Q7
	 OmHSEhG7EIwa3Yh0OsQdyQ5uhfbJ79RwtU9mnDWo3IMI0Cdb/M3OR27P9tpe/NNrAIlwA
	 QOYSF9rc2R3mOh+89WUAzMlHpOu9dVf22RqGEiaS9BDSccAc0SF+0LZemVhgTv6Xdl0/k
	 pGUViROn3N9r1A4CAWCeFlhUCG6a5QengAtdOQAkZe0VXNgIA8nPA0oBa9xduMBIhTcfQ
	 4rObwU8ZyMssIiIZyekut9kGa/7QzE1+PkvK9nQmLV3PIk7Ca8VTssgaapFLX0ye7UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780007;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4jChAaHsmOTzsTJO9FZs+x4usFSWu650JiW18R+kOSY=;
	b=u9ODg5jUoqyhbMQFc8+xOO/9Vku1yZzUA/buvlWJcZPAC/NzOnIiWEFcnIKLBi3VT9/U
	 8XV61evUw/PfT4VjfAkfIjOmzoM8vuTPKCKN5H3Y/S/oo3ex8PtRS6cmM0ClW+lT/+/Gu
	 2SaRr+2W+nA3pNMGtXP2EfJq371eHksKqsSbqG0sd03i1mmxBkVc+qK83JodMQuBdETWn
	 55s9UYR9nc6c2Mzwv6DM4UYUlR6WGMqaRg8818RXD5GJVYRx9FVwhPZGiSRkeImy3Bx+L
	 99Tt2hLmXLqj/TuJbBDTMDpJkDTcawNVXrrtXWhUcZ7uJBv2tGXfsd1tUZoqpnbELHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Oh/mBHm4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569FD606A33C;
	Sun, 20 Dec 2026 15:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oh/mBHm4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B46B1F000D9;
	Sun, 20 Dec 2026 15:20:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797780007;
	bh=4jChAaHsmOTzsTJO9FZs+x4usFSWu650JiW18R+kOSY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Oh/mBHm42TzxsI9XX5N/yZU8DmjIPiBILoyxY9wsRfLJfCCJlgvoYmAD4iPuHLBVE
	 noK4u0o86K8VmJhOd1K1wI7DRwWGZaXHRkrjFVi8oxBvPS3tcYc88xXzRfLhr6IX+r
	 k9oNEyS5FfHqr6OpF+Eg+F0jej5T8JoHx/+2SDV4kEfDkwc+PlP2GV0InEBF42mwED
	 mSVb7zo4VbRg5ERbUkZuP9JIXxiR0FRF1bZAGv/QaNouBuKW2tOMVHgR/QpXQjBPP7
	 Acgln2sz7y0WnA2+iSZsgk4nwqwTPaQH5PQuQDL79tr9ujE+DQkprA6jrL9HEyA5g2
	 jL/DTmCkysktg==
Date: Sun, 20 Dec 2026 15:19:55 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Cc: rva333@protonmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
 <angelogioacchino.delregno@collabora.com>, Zhiyong Tao
 <zhiyong.tao@mediatek.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 Ben Grisdale <bengris32@protonmail.ch>
Subject: Re: [PATCH 4/4] iio: adc: mt6577_auxadc: Add efuse calibration
 support
Message-ID: <20261220151955.2032643b@jic23-hlaptop>
In-Reply-To: <20261219-6768-adc-v1-4-6f05e5eb6d37@protonmail.com>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
	<20261219-6768-adc-v1-4-6f05e5eb6d37@protonmail.com>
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

On Sat, 19 Dec 2026 17:05:00 +0200
Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org> wrote:

> From: Ben Grisdale <bengris32@protonmail.ch>
> 
> Commit 6d97024dce23 ("iio: adc: mediatek: mt6577-auxadc, add mt6765
> support") added mt6765 support with mt_auxadc_get_cali_data() that
> returned passed parameter as-is, without any processing. However, SoCs
> compatible with the mt6765 auxadc support calibration for better voltage
> reporting. Add support for efuse calibration in the auxadc driver.
> 
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> Tested-by: Roman Vivchar <rva333@protonmail.com> # mt6768
> [rva333: reword commit, clamp result to 0, use FIELD_* APIs]
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

One question inline.  I'd rather not generally add prints to the kernel
log.  I guess there is no other way of telling if we are calibrated
or not, but it would be good to understand if expectation is that almost
all production devices will have this calibration.

> +static int mt6577_auxadc_update_cali(struct device *dev,
> +				     struct mt6577_auxadc_device *adc_dev)
> +{
> +	struct mt6577_adc_cali_info *adc_cali = &adc_dev->cali;
> +	u32 val;
> +	int ret;
> +
> +	if (!device_property_present(dev, "nvmem-cells"))
> +		return 0;
> +
> +	ret = nvmem_cell_read_u32(dev, NULL, &val);
> +	if (ret) {
> +		if (ret == -EOPNOTSUPP)
> +			return 0;
> +
> +		return dev_err_probe(dev, ret, "failed to read calibration data\n");
> +	}
> +
> +	adc_cali->cali_en = FIELD_GET(MT6765_AUXADC_CALI_EN_MASK, val);
> +	if (adc_cali->cali_en) {
> +		adc_cali->cali_oe = (s32)FIELD_GET(MT6765_AUXADC_CALI_OE_MASK, val) -
> +				    MT6765_AUXADC_CALI_OFFSET;
> +		adc_cali->cali_ge = (s32)FIELD_GET(MT6765_AUXADC_CALI_GE_MASK, val) -
> +				    MT6765_AUXADC_CALI_OFFSET;
> +	} else {
> +		dev_info(dev, "Device not calibrated, using default calibration values\n");

That's a little noisy but I assume we don't expect to ever see this on production
devices?

> +	}
> +
> +	return 0;
> +}


