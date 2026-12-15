Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297300;
	b=v2L6KQVgbShsbo3iL+ceQrbJfeh+x56YLPQ4YXYHCfPvZYlfxDQCEL7Cvxts8WCBc7fA
	 HqNTlgPYv/hf0OG0CmTymjBQKa/El+/ZVVqn4M3aqdIX2j1HJClSzxVaNpiXcM6+TVSBw
	 geaSBZJzBFUFgdH4Al7bLPhuYp7C01CauC8BMPa12S4kDBjkCe9ZNiG6KW6+QFm7+x3CK
	 oKzpoxjV24HSzB56wA9DRrluiezh5203i9kZFB+pBZNJEJc5yAM72xhd59F+W7GWr9fBf
	 mKUrEvkGE53V2MpTl0SaXLz113oqyJBQLHTVT0Uro5LfyIm+4zeElBhb3PVmUlROmnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=hszI1q+SBx+RzT8sIcxaDeVg6FuSN8kdodpAWyiszcY=;
	b=AO0x0CeUnlLQ1YQm2jxV+t2X4+qYBHugjmcR0droz19V0E3g67Q5A5Mxp79VezSd4LK9
	 I6KFpB28MqJh5AE4nK07UHr2cmICwR0TaFOjkCvuX60tHZHjCi3kvjkEANCDdHBRCKJqq
	 ui+VWamOz94kRPPWhEPTe75CMCM7XUXovXAJO0my1eD60mpe8n4pFy5wz7DlNdAgIJ9Dh
	 bUx1InLwtLHo/sIDszojBcqKccaTDBaCLEkNcKurAViKEjNn54PQ9WU5scUUw8D+zmw4Z
	 qTZkGHzHt8UR2/ItDmQeBDjJRui9PjUrN4lA3x2QsLmFLtT1weAWH5syuEjVN5RiGtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+6N8wwQ;
	arc=none smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE79606A31D
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 01:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE79606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+6N8wwQ
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-99e156fe905so458311241.1
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 17:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797297299; x=1797902099; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hszI1q+SBx+RzT8sIcxaDeVg6FuSN8kdodpAWyiszcY=;
        b=s+6N8wwQTQSOaoUEMUVkk1jxGEPhZTIpAFv+VWf9dD84k3eRIO9B/AgZCKlWnlvHBS
         56zXjOL9ySVH7vPaS0Zw+F3WsGVrkLprm7vSw2LsM7LsA38yMJDT6hWRei/Dpc/Gf5W5
         a7xv86SProyKsEUoN2NpMcqFVhW3uIGa1I2BZhbjO2NVqS8B4dldYOyhiGlZCzrDCxIW
         5VZIUWUhcoi43yeXNumnxE3SiMmpZcRmkSQmTI9mOQGaLfnAYSa170DxR64F4R0z9Qf1
         37XQqFznUulek1daTnM094fo8z3V/b6ZMePOyNw2odwR/cBSdAwXu6sRqqNJFScgt/qD
         uFOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797297299; x=1797902099;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hszI1q+SBx+RzT8sIcxaDeVg6FuSN8kdodpAWyiszcY=;
        b=It51odpoUsZ4APGSzKoQ93paIhzggRZZ64SEj6lqowKPzeM+WbMP0HILi/hj05yLVW
         U4WWPM6gYfQc83nxgaDysz9JQzB2NUd41ksxdktOKs+TJU5gCpXhyr2TLVZo0Lzfz0os
         WCCBetFIOQ5C4OfJFlu4Uu20808WdaEcyscTza6LH3fgedttiQ0XaDRm0jCCIpFqAV65
         uqLjozYuMnJxaxs2AbOUijB8WdcizjO2/9kxgUw7mXlXsZxVMVsVDAOnGxynRQBdu18V
         xh+dhgEXhEiu6ExSt3wYCJCohoFxnqmIQKhdpXr5CNu7CljSauhrT4HocIjbyRM1uaC8
         4BPA==
X-Gm-Message-State: AB4q+uEoJSPoKR6eQTHfHz3QTcEPlv/En2BmXpchyBY3vG6EiwwGXFTO
	4NLGnvL+3R5M91NY3HQ7uw4mlx1wDT3s+Ic1TQyy0Q3muBVRqJad1QvG
X-Gm-Gg: AZFdTZd6+Y5ZCcHdBqY06qW7yWtu8yvsVNg8GhwnkrFZcXocc57O6WCZ3gmoMpGM5dI
	J4R0MIvpHs4sX6uiyMlf4+aBEDWc0/rBq0JmoX04t2s9Mxm7kfMwbTZZaTMyHQq1XfiH1nZfRe8
	jqme7CK8iN+39fzkDho0HLjWBOgN7yAAhwyhnZEJn9KEyTC3XOYTI5pV2EfzhwS2pMvQvzuc7LO
	4p6QREqU4a7ohrb9DKcrr0GCO8n5vX3/KNc+MXj/RrANm0qqY76PFa1MR7QLp//kgW5O7lTKX6f
	x5+WBEqPPBHN6uaykZNfYu10h9cLKCGCGj35GUBZLVNo3ahpT/BF1o4n6zbBUOTG9isUKyc0DtC
	lHMtt0KGpVi3+tjM5UUGciRySMa7a75/irTg36EHEoal3ux2WK81Q5P7yp3X9WB2th8oVdCcX8r
	5SycauMJg/Q/NvYDt8RQDocr4l1jpywbLTeyB65LSYadmnp+QxK2hwoM+Bvcpy6OW43swOkj2g/
	9BzBrZ2XW2VJ1tn/jr3bYdRl3oG5E8iMi8X2gzYYh3ln15PUlQChS+geN8KMjXhBv2R61wJ2Tre
	phHxzvAEX/40EHW0zPYEAvE=
X-Received: by 2002:a05:6102:9d9:b0:7d6:a8d7:fd91 with SMTP id ada2fe7eead31-7dbbd5508d3mr177599137.13.1797297299021;
        Mon, 14 Dec 2026 17:14:59 -0800 (PST)
Received: from localhost ([2800:bf0:458c:48a:6bb8:e2bf:2c5:d7fa])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc075fd2bsm106333137.3.2026.12.14.17.14.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 17:14:58 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 22:14:57 -0300
Message-Id: <DNKWPVTQF1S7.2OSTZDONIFNZ@gmail.com>
Cc: <linux-iio@vger.kernel.org>, "Chris Hall" <c-hall@ti.com>, "Patrick
 Edwards" <pedwards@ti.com>
Subject: Re: [PATCH] iio: adc: ti-ads1018: only set MUX for voltage channels
From: "Kurt Borja" <kuurtb@gmail.com>
To: "David Lechner (TI)" <dlechner@baylibre.com>, "Kurt Borja"
 <kuurtb@gmail.com>, "Jonathan Cameron" <jic23@kernel.org>,
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, "Andy Shevchenko"
 <andy@kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261210-ti-ads1018-temp-mux-v1-1-54f6bbcef070@baylibre.com>
In-Reply-To: <20261210-ti-ads1018-temp-mux-v1-1-54f6bbcef070@baylibre.com>

On Thu Dec 10, 2026 at 8:01 PM -03, David Lechner (TI) wrote:
> Leave the MUX field at 0 when reading the temperature sensor.
>
> The MUX field was set from the scan index, which is 8 for the temperature
> channel and does not fit in the 3-bit field. FIELD_PREP() masked it to 0,
> so the chip got a valid value, but only by accident. TS_MODE selects the
> temperature sensor instead of the input mux, so set one or the other in a
> helper shared by single-shot and buffered reads.
>
> Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>

Reviewed-by: Kurt Borja <kuurtb@gmail.com>

> ---
>  drivers/iio/adc/ti-ads1018.c | 18 ++++++++++--------
>  1 file changed, 10 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/iio/adc/ti-ads1018.c b/drivers/iio/adc/ti-ads1018.c
> index 8f2d03eee77b6..ab77b9b9149c2 100644
> --- a/drivers/iio/adc/ti-ads1018.c
> +++ b/drivers/iio/adc/ti-ads1018.c
> @@ -231,6 +231,14 @@ static int ads1018_spi_read_exclusive(struct ads1018=
 *ads1018, __be16 *cnv,
>  	return 0;
>  }
> =20
> +static u16 ads1018_cfg_input(struct iio_chan_spec const *chan)
> +{
> +	if (chan->type =3D=3D IIO_TEMP)
> +		return ADS1018_CFG_TS_MODE_EN;
> +
> +	return FIELD_PREP(ADS1018_CFG_MUX_MASK, chan->scan_index);
> +}
> +
>  /**
>   * ads1018_single_shot - Performs a one-shot reading sequence
>   * @ads1018: Device data
> @@ -269,14 +277,11 @@ static int ads1018_single_shot(struct ads1018 *ads1=
018,
>  	int ret;
> =20
>  	cfg =3D ADS1018_CFG_VALID | ADS1018_CFG_OS_TRIG;
> -	cfg |=3D FIELD_PREP(ADS1018_CFG_MUX_MASK, chan->scan_index);
> +	cfg |=3D ads1018_cfg_input(chan);
>  	cfg |=3D FIELD_PREP(ADS1018_CFG_PGA_MASK, pga_mode);
>  	cfg |=3D FIELD_PREP(ADS1018_CFG_MODE_MASK, ADS1018_MODE_ONESHOT);
>  	cfg |=3D FIELD_PREP(ADS1018_CFG_DRATE_MASK, max_drate_mode);
> =20
> -	if (chan->type =3D=3D IIO_TEMP)
> -		cfg |=3D ADS1018_CFG_TS_MODE_EN;
> -
>  	ads1018->tx_buf[0] =3D cpu_to_be16(cfg);
>  	ret =3D spi_sync_transfer(ads1018->spi, xfer, ARRAY_SIZE(xfer));
>  	if (ret)
> @@ -495,14 +500,11 @@ static int ads1018_buffer_preenable(struct iio_dev =
*indio_dev)
>  	drate =3D ads1018->chan_data[addr].data_rate_mode;
> =20
>  	cfg =3D ADS1018_CFG_VALID;
> -	cfg |=3D FIELD_PREP(ADS1018_CFG_MUX_MASK, addr);
> +	cfg |=3D ads1018_cfg_input(&chip_info->channels[addr]);
>  	cfg |=3D FIELD_PREP(ADS1018_CFG_PGA_MASK, pga);
>  	cfg |=3D FIELD_PREP(ADS1018_CFG_MODE_MASK, ADS1018_MODE_CONTINUOUS);
>  	cfg |=3D FIELD_PREP(ADS1018_CFG_DRATE_MASK, drate);
> =20
> -	if (chip_info->channels[addr].type =3D=3D IIO_TEMP)
> -		cfg |=3D ADS1018_CFG_TS_MODE_EN;
> -
>  	ads1018->tx_buf[0] =3D cpu_to_be16(cfg);
>  	ads1018->tx_buf[1] =3D 0;
> =20
>
> ---
> base-commit: 3d5fc6629ce1a906615410a86a5410d2722693ec
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git to=
greg
> change-id: 20261210-ti-ads1018-temp-mux-e36cc8d9b72d
>
> Best regards,
> -- =20
> David Lechner (TI) <dlechner@baylibre.com>



--=20
Thanks,
 ~ Kurt

