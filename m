Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798918537;
	b=4F6ZycThOLVCs4kSlSSx+woyxJbi25SFUO/tBgIaWMf9aM4tlA4z5+RWiODHRyL+lJMO
	 OXCHWt/Xu19AMy6rt0sOaMF/wJLNYB1zYwuD9w4KUhERCNh/pdNUUTz72st/XT9dqEK73
	 ob/3N/izC+NlfCTSJj8CSL3HSznMaSiVW5lq21kGcGSB7dc/cCPdHQ2fxOHQqd9z/V/X4
	 76MKo3e+cvjStwjeukw5DN1P/3+tZnDrH4YBC72NG3yZJRF6NG3gak9/INtqfiNlkPgpL
	 aOWAUhlnpqb8IZFXiRaNC5tAYCnj900O0WoWVGMuwM1gtWBCOEaGEXYbDjLzE0a+m6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798918537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6ktKUcZ5AUmdwQ8HIruLe6IZkIIqKJnjhINeZg5TtZk=;
	b=d/+/05b7lDjLQ2P75yGuDEmYqH5F6Dkx1VYqfOWHwRrCDFMnlUbx16Zqg9YbSgmP/nAk
	 TOz3/24g3zj3uyIgoS7xhbFI4tzH5vCEShuyrq5I4MpvdVldQGwRbqjDrBuNlGx00l+6x
	 sJ21cW3/HhXdIQlm+UE0O99Ko4SjOx1+KU/2rjbw+4J6B377UrS8emlPgYyyR2AFJZFJA
	 l6eVLkN+qriDa66Pw3VFoh0l1tU6qm/St70V432NzlWcXZ5vfTTvQrPhEsHq5LfspLRYv
	 Nt2RHISoMjicHpV14iTfokDCVH1eCVk96S9L7DS98HxPD14A34+9f++5KdOT/DnkfnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SrtNmSma;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C011F606A683
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 19:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C011F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SrtNmSma
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38431138772so11191032eec.1
        for <linux-iio@vger.kernel.org>; Sat, 02 Jan 2027 11:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798918536; x=1799523336; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6ktKUcZ5AUmdwQ8HIruLe6IZkIIqKJnjhINeZg5TtZk=;
        b=SrtNmSmatNoolrEjFtPjyd1DCrciQ1xwR5NLkNr/PqRLyQ/YcFK9HuTsDZx4BjBEtQ
         ovxhEqacFXx20Q+DxaJMkYXlovs2n6DPp3GdFId2JczQAoBskf+7cwrb6GVM1zaMSTZz
         bAEpKf06zczRXKdTNpR215t3ek+XTPyXCLk2t1HswfZKQdWnIL7ZSuBqACvqAB6OmtQf
         BFGCkuXW/D//inO1Y5DluTKZIP4JLEHfvVwb66ts8Vs2ejzSbuODmmp1bOWArTeY+r0y
         Wc1S/5+HpE2lyXJSw1MBenkBqOA124VFqTPp6YYamViykUE3OUhL5pXVfGbzu9Fnt9Pa
         CPVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798918536; x=1799523336;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ktKUcZ5AUmdwQ8HIruLe6IZkIIqKJnjhINeZg5TtZk=;
        b=cDhA45a8ovUBBRDwjUPvEgneC8//tFTsEGcDTvLR0OviHK1KgsGFZYXxdcIe/F8oCy
         NvFMAJMSXFcL1vaH0MQRV/MSbmUWATlwFp2HK2+cWDE3xpX0siNtMkYISX0zQj0VOPDS
         opR9zf03YSsX8vluFS0PIYfXLagIpTyG5XC0rDV+rTZc5W9DAx//NzuMnVyoHKjehOLK
         BbgutxwPbrDPJ8dHfsVLEFsfgsEbyOIhsHyJjpXDVC0HcMMK+aVfr69HHWeUrLoElQOM
         3KiNnvT8gVU3Xc8wVK44lUXtk1Qi6iTjt66I/dTqqycldP/iMmr4kwkAMXS46cIC/rN/
         sK0g==
X-Forwarded-Encrypted: i=1; AL+hErHyZKbXjF/ZcQuxHePQtXOFo3dI0nlcTEsKXp+eqC+2cspIETUbYVr/QBSdSKm75SUPt+kgf7dAva8=@vger.kernel.org
X-Gm-Message-State: AB4q+uERxmKt7C6zHQhH1plyBgdCvnB+hFeR4WxD4ZikmY/svV4n79KC
	0iedHj2rdxo+OS81Y8Sbd3LGjIBtk04ouhIPhR07adzUBMrTi6Z58IQM
X-Gm-Gg: AZFdTZcpzOAJVKmOjisjWDqWcgL5/LQ65TTprQowzkUv4gfMsh70IGkmOSmBt1wrRNf
	Bm0vZ8MWE1hffqMhKR8G5StHMb+/k2nSGna1T6JXrXuTbCplWITz/bsbrZqN7MG86PVo0mbE7JX
	Yy8RxbsiT00sSnfchKaoInzmXrtD1fPDbDfpIbWZxr3fTg4eh98nIJ25l5+eO3ydwFvwQM6D8RQ
	WEpkzM4ceJr98v8q667C42doVT95b5kftSZpyKJm8CIWNn3S1hA6ZotiCdILLqndfFFcqGLg1Mx
	JYbVeXtoHD9shflxaHb+sewaeUXqF5AMTPir3Co9k6twFxvK0euYfu7/eDv7y23DUev/gMkJCHa
	hCJWUQwK6pbFvtXacdMNcsYfoxGHjbOOoyquZrX5BWgKlCH3jENBWG+lN9MdFc3J/Z0OgjK4NIm
	F+h6hIvizW1vJOcIu9JUCN6ZjsRoVe+uPEBqwPan4LZIta4fiOSkMoR7Z/kmoO8iHRjQjkp0Evm
	tHj4l4Bs2G5TmxZ0MOpl4dHr84NrQuLfLtlcKVACTuVti78UP9dqC4CR2IYp9d8CmVrDoIFd39t
	r0I/jdo+TskfQ87orUYIBtqwNQr9XLmV9850icGILa1pYqp/v0GO8JJkmS4FHkSbRg==
X-Received: by 2002:a05:7300:2302:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38b145b529amr49033533eec.0.1798918535560;
        Sat, 02 Jan 2027 11:35:35 -0800 (PST)
Received: from omarchy ([43.249.224.114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38da5a22b2csm21305979eec.24.2027.01.02.11.35.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 11:35:35 -0800 (PST)
Date: Sun, 3 Jan 2027 01:05:27 +0530
From: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
To: Joseph Morse <still_@mailum.com>
Cc: Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, 
	Andreas Klinger <ak@it-klinger.de>, linux@analog.com, linux-iio@vger.kernel.org
Subject: Re: [PATCH 2/3] iio: proximity: srf08: use guard(mutex) and
 scoped_guard() for locking
Message-ID: <azlNCOKyZBsPenvv@omarchy>
References: <20270102-iio-guard-mutex-series-v1-2-53fb28228eef@mailum.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20270102-iio-guard-mutex-series-v1-2-53fb28228eef@mailum.com>

Hi Joseph,

This is my first review here, so.. guess I need a review of my review :)
FWIW,

On Sat, Jan 02, 2027 at 12:25:50PM -0500, Joseph Morse wrote:

> Replace manual mutex_lock() and mutex_unlock() calls in srf08 with
> guard(mutex) and scoped_guard(mutex). Right now, functions like
> srf08_read_ranging(), srf08_write_range_mm(), and
> srf08_write_sensitivity() have to repeat mutex_unlock() before every
> single error return. Switching to guard(mutex) lets the compiler drop the
> lock automatically as soon as each function exits, while scoped_guard()
> keeps the buffer push in srf08_trigger_handler() neatly wrapped without
> jumping over a goto label. This trims repetitive unlock boilerplate and
> ensures future edits cannot accidentally return with data->lock still
> held. Include linux/cleanup.h and linux/mutex.h explicitly.
 
scoped_guard() isn't used anywhere in this diff, drop stating it in the
commit. Also try dividing it into two different para's, with the last one
stating what the patch changes, it helps in readability


> Signed-off-by: Joseph Morse <still_@mailum.com>

> @@ -120,13 +122,12 @@ static int srf08_read_ranging(struct srf08_data *data)
>  	int ret, i;
>  	int waittime;
>  
> -	mutex_lock(&data->lock);
> +	guard(mutex)(&data->lock);
>  
>  	ret = i2c_smbus_write_byte_data(data->client,
>  			SRF08_WRITE_COMMAND, SRF08_CMD_RANGING_CM);
>  	if (ret < 0) {
>  		dev_err(&client->dev, "write command - err: %d\n", ret);
> -		mutex_unlock(&data->lock);
>  		return ret;
>  	}
>  
> @@ -154,7 +155,6 @@ static int srf08_read_ranging(struct srf08_data *data)
>  
>  	if (ret >= 255 || ret <= 0) {
>  		dev_err(&client->dev, "device not ready\n");
> -		mutex_unlock(&data->lock);
>  		return -EIO;
>  	}
>  
> @@ -162,13 +162,10 @@ static int srf08_read_ranging(struct srf08_data *data)
>  						SRF08_READ_ECHO_1_HIGH);
>  	if (ret < 0) {
>  		dev_err(&client->dev, "cannot read distance: ret=%d\n", ret);
> -		mutex_unlock(&data->lock);
>  		return ret;
>  	}
>  
> -	mutex_unlock(&data->lock);
> -
> -	return ret;
> +		return ret;
Extra indentation,


>  static irqreturn_t srf08_trigger_handler(int irq, void *p)
> @@ -185,7 +182,7 @@ static irqreturn_t srf08_trigger_handler(int irq, void *p)
>  	if (scan.chan < 0)
>  		goto err;
>  
> -	mutex_lock(&data->lock);
> +	guard(mutex)(&data->lock);
>  
>  	iio_push_to_buffers_with_ts(indio_dev, &scan, sizeof(scan),
>  				    pf->timestamp);

You left `mutex_unlock(&data->lock);` right below
iio_push_to_buffers_with_ts(), which causes a double unlock.


> @@ -268,20 +265,17 @@ static ssize_t srf08_write_range_mm(struct srf08_data *data, unsigned int val)
>  
>  	regval = ret;
>  
> -	mutex_lock(&data->lock);
> +	guard(mutex)(&data->lock);
>  
>  	ret = i2c_smbus_write_byte_data(client, SRF08_WRITE_RANGE, regval);
>  	if (ret < 0) {
>  		dev_err(&client->dev, "write_range - err: %d\n", ret);
> -		mutex_unlock(&data->lock);
>  		return ret;
>  	}
>  
>  	data->range_mm = val;
>  
> -	mutex_unlock(&data->lock);
> -
> -	return 0;
> +		return 0;
Another one.


>  static ssize_t srf08_store_range_mm(struct device *dev,
> @@ -355,20 +349,17 @@ static ssize_t srf08_write_sensitivity(struct srf08_data *data,
>  	if (i >= data->chip_info->num_sensitivity_avail)
>  		return -EINVAL;
>  
> -	mutex_lock(&data->lock);
> +	guard(mutex)(&data->lock);
>  
>  	ret = i2c_smbus_write_byte_data(client, SRF08_WRITE_MAX_GAIN, regval);
>  	if (ret < 0) {
>  		dev_err(&client->dev, "write_sensitivity - err: %d\n", ret);
> -		mutex_unlock(&data->lock);
>  		return ret;
>  	}
>  
>  	data->sensitivity = val;
>  
> -	mutex_unlock(&data->lock);
> -
> -	return 0;
> +		return 0;
And another one.


Thanks,
Vaibhav Chahar
