Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226093;
	b=F/gdHVB6kCy4i00B2IwC+T9Vq8VNQwCoweMlDA4y7IvC8y1csVE5FpOBFptoTCtc33cl
	 zh+sq+CUs2UaZjwVmzusI+jZGl5oynd2q+6RYBNDLIjw8cMQEI7/ZmRMD3Khzgbc9Q7Gy
	 +jZF0ujUvPqlMhqZTMMoWfmpyNI0LwDqHHMG7ZXsezmtoud5lHu7SXhcHrA46KWxNjGNo
	 E45w0RlzYuzB64SzNEBJ9nmJkNNnbvwZZ0/A5cNlXieGNwSfcaTMe6q06zd500otglEJe
	 emLn8Or8DoiVBqUgQAf/Wvs/BT26vc6vAe+BcTqCaox/4GJnc0lL29+dLSw/u8kHSXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:To:References:In-Reply-To;
	bh=YP1DfnveybkimyStJzPoI3Ec8OJPRFruMLXQHu42x6o=;
	b=ZTY+Zik6ixr35PhvLSSoHAM1tZ2ILMl7XQoETgb+su3ivJ7JYJP0CC2KG74moYdhIVij
	 MH+yAG2DVOrH2gm2xm3oskpP//CDkVuTKE4/R1/3QuYBGKyjFFlF5mwVTmn8aCy7be/Rc
	 tsKg99dhM+eQEQGk1r9K2rxD2HlxdNu4U++hf+nsNJlumpt7k8wJGhzpXBE8+vCQ+iFC/
	 OeNgLpodk7p6hT2SloQPkbpWCmTkh3yo43ziLK/OuRQ8gFgMS7s0fqYRJaliVwZmrJNFt
	 RYwnmkeOfh26e0CvYAG6BfIOyw7HxuSGmyFvNAisAJP9zp5l+Nyo62vo2g8G7YYTLPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Tjp+Rlg4;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C08606A334
	for <linux-iio@vger.kernel.org>; Wed,  2 Dec 2026 15:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49C08606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Tjp+Rlg4
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so11862390f8f.1
        for <linux-iio@vger.kernel.org>; Wed, 02 Dec 2026 07:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796226091; x=1796830891; darn=vger.kernel.org;
        h=in-reply-to:references:to:subject:cc:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YP1DfnveybkimyStJzPoI3Ec8OJPRFruMLXQHu42x6o=;
        b=Tjp+Rlg4hGZgNvTNLkNdloPgeySymNRuXeOjhN9CbSt2kki9h/3/aCir0EbdBWohvW
         UxECCrxMAn4LvbHUQrcZQxSG+yclTTL7sFxYrKDZ1vHJyr4KFjUnzei3MmR3VlAdOgam
         1ayHGtiYx/vgfzeitKnUmnZfDVFjhZdddz+syA4HGwNVYTCZL1csVJuMisM31+xPFcfr
         7iydB24NMlCOdQ8NsYKj0yF+gluvhNWBJSwZBzIFoh229kwuXePOCtvIYmjlJqJCNBF4
         dQjxHnaa4PNIUr6uHJhlXp+yDqtwBQeDEE5vk90VzHWRxdJ79bGxp6vr5wlhlkvcbbaW
         52Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226091; x=1796830891;
        h=in-reply-to:references:to:subject:cc:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YP1DfnveybkimyStJzPoI3Ec8OJPRFruMLXQHu42x6o=;
        b=P1rxGYqxOi9y5cqQ+WtIhLsjr1QgzFPgvLqCiVyARQJUi0ZfrvJ/THep1sZJ4HvOOf
         mHxGBHohuPPOzDpj/BRt3u4q5QaWRD9snNb5f6Es5gmEKX92cZdGiuz3tSMgia8FHVC2
         8ptnaaYF/jXf/YXJV/eAVwllUl+1C7t+NtRCLoaw+p5TxI7COKEv61IpLCZ4oJ3THIWO
         PMYnHIvmfje/jtw01inbVLh8GMJuxHgfPMk9GPIi5XlZA2lUxbAaQltVh4+QStKfW4au
         20zfN27LVXiZ48uNbscI3VyMxkOkcCDcbyP9v9W+erFeHohYZwh5OUAI3c4Mu4vsEGz6
         pveA==
X-Forwarded-Encrypted: i=1; AL+hErE3ulScaD9lJN9GM4a6MvmealQB6iURlUDNbMUMQvPjudjQHSMQXlcHwNKae4juawM783OuCFcgEJQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Rh71JmlZHRArObJ+3GJ4NxiOvI9bk6BGpLvcww/AKGDruviRg
	dvczD6Xn6ecbRJkvS57z2lsMFavg3la9Sek+DVYCVqLjzXmn8VKHHlCMdduMQp8W3w/QL9ahQuY
	BUfxErI8=
X-Gm-Gg: AZFdTZeUiWkMG/by6ZF0b9+7kmtrH9L1n6BcFKHHe529HKZOHqvnLSq0ID52IyMJuST
	TrgnWcgHKGVcR0N2To1Wdavsd10nCij0CRq0219W3b7vc/wLYB8zezm0nd6rNFc1dxc2sc2wjg/
	tSThWzROEPhTj54aKIGXuwon8/IOvM/dhDKTH6SyVde38nHiFbbRq/59NEOQhCKDV+bumNaMdBy
	ojo56plXbNxH0CTEzCrr6uWF/icIJIP8nrAs/b5mmEAsH/M2hXGFYU32wz9u6LQNPTkUNg75kSt
	5z1uHXcQxx8ZCiD8S2HwPoyFahtcjZ7DRd3br5WCP/eSdl66LY5MptyX9vqFFCrejknul8TjA5i
	MC0t/8kaMd5lFb+TAsN5OTPhDWzGB480gmnJgeTXW5z4PX1Vtv6DfViIEOvV5gGpAx8JrpMoWeB
	I5vSVZ++6VHvFn8L/6gfkPdi/1uuBTQjIKrRlBglmpQBTNEgYyEATS1KJqHOnpdjgTrMM6imOXC
	lS+zmKUouIcg8miqWbHfr5uibr5S66WR0vbKsZnSippbpgYAeEMJuyymP/LQqoqFKhTcpFQridd
	6EBC5ryDZCasdfUe5oAaUJvHMkfWb6M=
X-Received: by 2002:a05:6000:2601:b0:491:68e2:bf2f with SMTP id ffacd0b85a97d-4abb9642f3fmr90514335f8f.52.1796226090436;
        Wed, 02 Dec 2026 07:41:30 -0800 (PST)
Received: from localhost ([2a01:11:8f11:bb70:17d2:d825:e2b8:2e8f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a68048esm82098440f8f.29.2026.12.02.07.41.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:41:29 -0800 (PST)
From: Rui Miguel Silva <rui.silva@linaro.org>
X-Google-Original-From: "Rui Miguel Silva" <rui.silva@linaro.com>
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
Date: Wed, 02 Dec 2026 15:41:29 +0000
Message-Id: <DNAD09P1XH3A.2QVK77ZZ49HZ5@linaro.com>
Cc: "Rui Miguel Silva" <rui.silva@linaro.org>, <linux-iio@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: Re: [PATCH] iio: gyro: fxas21002c: Get the regulators from the
 sensor device
To: <arina.kharlamova@mbzuai.ac.ae>, "Jonathan Cameron" <jic23@kernel.org>,
 "David Lechner" <dlechner@baylibre.com>, =?utf-8?q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, "Andy Shevchenko" <andy@kernel.org>
References: <20261201-s2p-lpr-iio-v1-1-dd9309a0c65d@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-lpr-iio-v1-1-dd9309a0c65d@mbzuai.ac.ae>

Hi Arina,
Thanks for the patch.

On Tue Dec 1, 2026 at 7:27 PM WET, Arina Kharlamova via B4 Relay wrote:

> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>
> fxas21002c_regulators_get() passes dev->parent to
> devm_regulator_get(). dev is the I2C client or SPI device, so its
> parent is the bus adapter or controller. The vdd-supply and
> vddio-supply properties of the sensor node are never used, and the
> regulator references are added to the bus device. They are not
> dropped when the sensor driver is unbound or its probe fails, so each
> probe adds two more.
>
> Pass the sensor device.
>
> Fixes: a0701b6263ae ("iio: gyro: add core driver for fxas21002c")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

LGTM, even tho we will end with the dummy regulator, because all the boards=
 with
this do not define this regulators, but they will continue to work.

Acked-by: Rui Miguel Silva <rui.silva@linaro.org>

Cheers,
    Rui
> ---
> The supplies are looked up on the bus device, so the sensor's own
> supply properties are ignored and references leak on every probe.
>
> I found this with spec2patch. I model-checked the probe and remove paths
> of the driver with CBMC against formal specifications of the kernel APIs
> it calls. The specifications are checked against the kernel source, and
> some of them are proved in Rocq against a transcription of the kernel
> code. I also checked lock usage separately. With the help of an AI
> coding assistant (Claude); I reviewed the analysis and the fix.
> Compile-tested only, not tested on hardware.
> ---
>  drivers/iio/gyro/fxas21002c_core.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/iio/gyro/fxas21002c_core.c b/drivers/iio/gyro/fxas21=
002c_core.c
> index a88670207cec..aa12783579c1 100644
> --- a/drivers/iio/gyro/fxas21002c_core.c
> +++ b/drivers/iio/gyro/fxas21002c_core.c
> @@ -912,11 +912,11 @@ static int fxas21002c_regulators_get(struct fxas210=
02c_data *data)
>  {
>  	struct device *dev =3D regmap_get_device(data->regmap);
> =20
> -	data->vdd =3D devm_regulator_get(dev->parent, "vdd");
> +	data->vdd =3D devm_regulator_get(dev, "vdd");
>  	if (IS_ERR(data->vdd))
>  		return PTR_ERR(data->vdd);
> =20
> -	data->vddio =3D devm_regulator_get(dev->parent, "vddio");
> +	data->vddio =3D devm_regulator_get(dev, "vddio");
> =20
>  	return PTR_ERR_OR_ZERO(data->vddio);
>  }
>
> ---
> base-commit: 23c47e17ad8c18057f17be2a5beeccde9b5ca112
> change-id: 20261201-s2p-lpr-iio-a5a7788c9af7
>
> Best regards,
> -- =20
> Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>



