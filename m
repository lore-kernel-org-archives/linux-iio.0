Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991224;
	b=Qe+qSCYvaoizYy0GKCBUfiJDi7grtn25YI3gYZ1Uvz1W9QBYa7yizvh2sf/6e5vrq9GY
	 EbAOssRt0onYunrbl1APP+gDgKvH1ctCuyNI/WQCqZEfm+J2tpAjtsNNdwB8BKp+ySkCW
	 xr2fa2nrE/7VHEwaBnRKCY0iISsRIOgOw6cfhaWXiQJipqj0ACi3GuDgssIYfhmr6n9Rm
	 q3sOGpy91nm5+i2w2SjZ29bhGW5/0vRCEYJxi+dNP3T/9DVEs5ujJx0nr4YihwM3HFdD6
	 FlESLDjRAJUnBl7mpvqQLuWSKglFf1HmR6ZTvLj6iAeYhFPd5Y/z9DwobUHkIdgjqQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=4lo6y+7+n6IsXohUNLbMxmybDLZ3ppaUxvLJeCZGNLo=;
	b=fQ3za38NTw97F2jOa33/eRSMaSYsi6Ldgz2GXMjsdGmfM8A0MYg2sV5//Qp4rPCAeZHV
	 Vf0bKjN+FFgOCN9JrCXOyrHL8vWFRHthGaHICRC0yN+OhzT+HZ0TJvMS9aFvmMBl86DqT
	 gshkH8EySopuX0oBUtXISvVb3Yo3SB4veNgRRBnhD/D+opwdVk2P+P0g+UTCBAYEhI+Rs
	 b6xkKO5vVv345/HAOgBnGeM9kUaxdwlkHIpzoB1SHGXOcac28RBcMFzAnxPjvaTiTa2ka
	 6YFbWho7vB0UEabhZ1VQVa8/ZffikpH2EEucIYSWGJtXjRA6g2qycLRZU6LWMeIQvAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TEfQBgim;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C406C606A33F
	for <linux-iio@vger.kernel.org>; Wed, 23 Dec 2026 02:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C406C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TEfQBgim
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38acbc73b74so1666857eec.0
        for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 18:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797991223; x=1798596023; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4lo6y+7+n6IsXohUNLbMxmybDLZ3ppaUxvLJeCZGNLo=;
        b=TEfQBgimMB2VNt6rLi28SRIsFtGcPzGqfp/QuZAlSNCygFpRjSODi3TxtfAJur3Um+
         5Iuetl3mBPUzC1zw29zj65Ju7Sm128Spkz6d//ySLyJMTHS58zvTNFdp+mxiccXgFnqM
         MmgfD9uAneV1TcNeyk6ONBBKx97sbd1oOS10rLM+u5qHEAXnv0i/A78I1axA9LAH2wyI
         He6KBY9MleKF5ThcTt5CU/izCFt8KoNWo6kSWMgAbHYctw9jX9EYaC2vSUrbIItUk6WN
         o9X+1u1f3kmU2OQ7wkhRmzAdDGhFJ/RvKv5J9Qo+1giX/u9jk02gy1JDwpcbUB1oRqwf
         5Wzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797991223; x=1798596023;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4lo6y+7+n6IsXohUNLbMxmybDLZ3ppaUxvLJeCZGNLo=;
        b=LAsShbaK4JP3NDCZK3CD1mnV82sxjXf5dQCVZp94aCGEOAAq8SMnlkuwFuUe9gx9mh
         4UmQnIqsjE1OxVOOV3i7LgEWeb1OAwRJd70LNJ09EmeqG+HEwkyT17dUDINdLYzGQ3Cm
         yQSyYNDENq8mNspJVxLWymUgx5xT7KyGsfA/FEVogX/dpiC3LCOfbHCq7aGp9p2TcR/m
         Icak98V9Iz7NtcOhI9M4c+i9J7cK6f0Lt5ymaPDL2vnm/3dnDKUXtXzmaQSrQ8DawMpc
         6/6HzVYXvjRcZNHWUAMP+xpBj9qnkc203LBEfp8vWOvzosFQSyYXFt8sdVrc+O/k9jxb
         tgkw==
X-Forwarded-Encrypted: i=1; AL+hErH18lfIDJ6KIbZbSE4IvjtL1l4HzddamvpsPKwYYsuEOP3hnxaBpA5l5wIaZSwONvJpwXvRLef+Yxw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNPkVOWKxtY6zbvNTrXEHZKJS8s/Lu9rA7TmO0McaNyfy3kQbA
	OuNm21g/VD9sLJs/yIVM1TQMBd7ordfr34WUkJFELz3W1muZBL4HYRXFBg9qMA==
X-Gm-Gg: AZFdTZcDdVFc5WZ4OgKFLb1v5mh2Tvwak7tR8Assc6aW59TLAi+oWuKNQyOs24zVzXS
	Tdw45FGJ11gNeQ8xzjS84Iswa44ZsG9+KjBP/v5bz/UiUsCdKGdaQa+OhAyjMZmd4kRUum1vWoj
	eyOOp01cCUddMR/rlg4yvrulyRNXJCgFI1qkEbve17gqn/2NzgmcigUZIXikCsRoln6CdNH71ZX
	EIgP/ETokfoC014pUPMoSEKfcmovWakpn5eCDgTy4KkNyZAnOo5MI6IvCFxhz6gJIbe9ElMaeOf
	Vz+hT8x3fbsbrQlR80RSyFCHd6N06pwpQNuerrJNXP3qQVgCVRYJadgMHYqSdTXhbJc9CUWJnZ0
	qxIXfDjQXGe9PPt6d7SaCc/A4xjYarQE0L7T4LIGIknZwHql8Rj2Lt31LV9whOTpmjmFDOEaenw
	QVAHddRqQzp8NP879zoVxafGTDCkSeH94T+yMVPNtnZyCaAvFJbDsNDFh+Mnld3qO9F0CIpQlCb
	FfzR7kkXAs5Iq0lFcQxcvDdbNtpeRWYJfPGDmXCjvIncvOv6pUgNqvkAyGn3zOqsD3riFTr6zfq
	YAWSopT/WJ3mDL0teLflu+5qF4sbBlR/GtGUs/vBv2b1DxaeiVj4Qu/THlHGEjDK4HDoRYae04u
	OFFjVIxbHurhNfSDn
X-Received: by 2002:a05:701a:cc47:20b0:1b2:42db:8a5d with SMTP id a92af1059eb24-1c9b9c975f9mr3701525c88.3.1797991222696;
        Tue, 22 Dec 2026 18:00:22 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:805a:cc78:fd7f:8838])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm36725730c88.14.2026.12.22.18.00.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:00:21 -0800 (PST)
Date: Tue, 22 Dec 2026 18:00:21 -0800
Message-ID: <c9c97e679884a68e324f62304ef38ace@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Anton Bambura <jenneron@nura.eco>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno Sá <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	~postmarketos/upstreaming@lists.sr.ht,
	Vivek Desai <aqemail@gmail.com>
Subject: Re: [PATCH v1 1/1] input: adc-joystick: support IIO_CHAN_INFO_PROCESSED
In-Reply-To: <20261222212539.695504-2-jenneron@nura.eco>
References: <20261222212539.695504-1-jenneron@nura.eco> <20261222212539.695504-2-jenneron@nura.eco>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Anton,

On Tue, Dec 22, 2026 at 11:25:39PM +0200, Anton Bambura wrote:
> This is required to use with qcom-spmi-adc5 driver on SDM845-based
> AYN Odin handheld console.
>
> Signed-off-by: Anton Bambura <jenneron@nura.eco>
> Tested-by: Vivek Desai <aqemail@gmail.com>
> ---
>  drivers/input/joystick/adc-joystick.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/input/joystick/adc-joystick.c b/drivers/input/joystick/adc-joystick.c
> index 71aa1f07bc443..fb10ff4a75546 100644
> --- a/drivers/input/joystick/adc-joystick.c
> +++ b/drivers/input/joystick/adc-joystick.c
> @@ -41,7 +41,11 @@ static void adc_joystick_poll(struct input_dev *input)
>  	int i, val, ret;
>  
>  	for (i = 0; i < joy->num_chans; i++) {
> -		ret = iio_read_channel_raw(&joy->chans[i], &val);
> +		if (iio_channel_has_info(joy->chans[i].channel, IIO_CHAN_INFO_RAW))
> +			ret = iio_read_channel_raw(&joy->chans[i], &val);
> +		else
> +			ret = iio_read_channel_processed(&joy->chans[i], &val);

As Sashiko pointed out, calling iio_channel_has_info() directly from a
consumer without info_exist_lock is unsafe, and we should determine raw
vs processed once in adc_joystick_probe() instead of checking on every
poll tick or falling back on -EINVAL during polling.

We can't switch unconditionally to iio_read_channel_processed() because
existing adc-joystick DTBs specify abs-range in raw ADC counts, so we
need to keep preferring raw when available. Jonathan, would you be open
to adding a locked consumer helper in drivers/iio/inkern.c to query
whether a channel supports a given iio_chan_info_enum attribute, similar
to iio_get_channel_type()?

Thanks.

-- 
Dmitry
