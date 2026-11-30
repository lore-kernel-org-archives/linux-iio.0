Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036607;
	b=uk8meyTULLwmpQ/T5JJl5IaL5W2tPFbD6biQbP56PyEIomuUYyYZ1Ak9xY3lV/8prEqJ
	 rl+ToDaDlcgL+Ylmu1S51F88s6Ttc3EDEpJmXvyD4+HfOOVWVGSW/7AWn8XdD5JhFk/3i
	 Q1vyXEcv9GtwTsfkvSLLo+H4eyicymK2VXs29e77B2FxbA2vgygdcTbOrTU7jf4i1/6nZ
	 0kEoWzZKwQRZIeLW/2N5xFeW4doFg4DlrOqrNgblAtkpYbbBNcuzxnHOSjGyJLwq0Iccy
	 fjtayOtzXrW6CXRuJynajril+4CEIHKZ16OPCAay2/OkdOJG0ElcSNEE0i/EV99rZWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KPEfPGTRqj18FB+mSfhd7ruI9H2yIrq9yJVomym7130=;
	b=y2PPMO+9JVc/kJszRAVHRpHHdjVbAT9eby29UBjfaw3RsjZq9Fv15KSS6buUUKekeo3V
	 h1X35YCJlw50tCDYDneAhxrUAsMq+Yz5WRmL0LV8IR+yX8ajZb7sWT8Zbok/FOQom/OUB
	 kHaf3YtaHP/VIIH6dnpbvWHwdixIC0Zx+xzSw5UmQEMaYcLcEgxeOqE4JVuH/6TNRrhid
	 KUG0pPUuNzG1p+NRdcVizNvLXhui4aB9Qo3C4w5hMWJBodvfjRMrxnRs7/cWP4JAneX7D
	 0Db2qoe07L6NpnBOML39QVaFVN3oCm80aUaDIMmxHAHQsXDchUhc3BIreGd//D6SSrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=se1R5Qbk;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 567A8606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 11:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 567A8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=se1R5Qbk
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so9880993e87.1
        for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 03:03:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036605; x=1796641405; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KPEfPGTRqj18FB+mSfhd7ruI9H2yIrq9yJVomym7130=;
        b=se1R5QbkHSzRPfoI3b6Xcy0ZMu7GZo5gW+t32azM+wwrE4KD+w2vnEFzXFdKPqG+p/
         FAFkGShxjfPmAMe4qSaIzC8RHAGpU4VyzAHGOn2Ziv/4TbtSOS7sN2Lytsma7yx6fFyq
         udXYVjw3SvOmY+wBIwrQISh+/yZ5+DpcHEEO1sQo6eL0bUVG1QBKz+sa6EMJAgRU73Pc
         bVJqCncybCubErrGeVBYtDZj/leUJtmL3f1N/zoqET2hdQRMJFiPZOzfcuvjgOZ1NzCe
         rQtRH40bHGH7eyfSLavaYzyv+IPsVFLJ1nwkwjAdBgSxmudCEQxm481SGjsUei7hxALS
         c8rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036605; x=1796641405;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KPEfPGTRqj18FB+mSfhd7ruI9H2yIrq9yJVomym7130=;
        b=fWUVfWUUMN4VhultVOnImm+DlDYitY0L2hZcU1JLLrnGjQ+ZC6ain45A0QSMLRbizo
         I0+luGtPzFMv2ihI2A16sWdjona7y+mdwpkDenWudc+Skt39/SiXkyLIsfrKQue1hDEa
         qcNWV+gYvcwX0QOS1vznCnQIzJ/zQlovHPObHVi/abprn/NQX/jw6a0tu2ROBt30ePYl
         6r9gJ/SSonCgI07zvTYKEtKMOvPZy7wDpN2RZg1lPvSi5Kq5SAAGz6MWYVnX9EeYi5ES
         GA4QgsW1AIgQtKSYSdu1cNeLF7aiWMc9pM53hk8mPi9XTNbpznxIPMkbFYrIAIPMDLsv
         dtPA==
X-Forwarded-Encrypted: i=1; AL+hErE2Y6TJ9XKZ8QkRndgtvzUNTAWwH7rViSeehwzOx//VVKSrPd5mQMV3D76BEB07Sfn+pV5POqpAUG0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wQU25GKawu4dSjV4sFPUDOtRN/WgknaJn9aYVLjQaAOdhPcEB
	elAlep+rrrItWibMtTFkqGwoj6Ugjl3F8ej+cw3Mu9BSqEdLRgEw4cI+
X-Gm-Gg: AZFdTZedhe78rJICV1nFrWBrhVmn/qbfebMaI5A6OD0PGItbq0uOh7KHPTb1lsf2wpd
	AoY4Q0Si/GpHfeXlOugisAJo+2vJ+ILUhGguMdSDbnlTPU1Ka9c6/hs41kGQANQevRf6O+f7tB2
	FRyg+9YXNgJGqkEb8eKujaV2DRoE7jZuzEuXJJlfu4X4cn7CZTfeh6yAe0yGjh6Q1X1qTzWEdUk
	1WY8Vq1t238N64njKE1qQTUEaBxkrmvuvrhU3i4Dj4xOSpZqY/8UlPMVMc7lKt5LWcgAAPLDF7L
	RAmpHT6eheeZNgBYe2chP9btD5/1K9jnT7hxo3bXWm7LtuW7iRhO+0fTpGU1PUp77DtrLc9POwi
	7mAZeh6EmZvDa/7pR7CP5RMRWPF63ntENSYjgLtvkA1RndY3UK//E8V0InH2rKVRLUXP9nl8cFF
	c3Oz3Zco6+scMMfYt8mWcoKhogRlVHkT9hWgZF5rSzeRT6PfXwJncaa3SPMuVRK7DnUe4dv802w
	YtWuNquTflKsVbDdnUb+FckGjUqJCYgvv4QlJ1DCoMK63LMJcWFe7ZurTb+I5yQl5EjwRlpBYpn
	16Shge8B0uyzsbqSuRt/MymbqngMW5cS8ug1qZYrfVblve//R4qZfA6EMzdZtcu/fPtmGmttLsT
	q73LtCi/18Q==
X-Received: by 2002:a05:6512:3da4:b0:5c1:57ba:f848 with SMTP id 2adb3069b0e04-5c1bc576a77mr10287142e87.0.1796036605146;
        Mon, 30 Nov 2026 03:03:25 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff86b9sm8075691e87.13.2026.11.30.03.03.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:03:24 -0800 (PST)
Message-ID: <6d2e75b8-2711-4144-911b-82a10751a08e@gmail.com>
Date: Mon, 30 Nov 2026 13:03:23 +0200
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 16/25] iio: pressure: rohm-bm1390: only return IRQ_NONE if
 data ready is not set
To: Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Tomislav Denis <tomislav.denis@avl.com>,
 Matt Ranostay <mranostay@gmail.com>, Abhash Jha
 <abhashkumarjha123@gmail.com>, Petre Rodan <petre.rodan@subdimension.ro>,
 =?UTF-8?Q?M=C3=A5rten_Lindahl?= <martenli@axis.com>,
 Dan Murphy <dmurphy@ti.com>, Sean Nyekjaer <sean@geanix.com>,
 Tomas Melin <tomas.melin@vaisala.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>,
 Lars-Peter Clausen <lars@metafoo.de>, Leonard Crestez <cdleonard@gmail.com>,
 Peter Meerwald-Stadler <pmeerw@pmeerw.net>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dixit Parmar <dixitparmar19@gmail.com>, Stepan Ionichev
 <sozdayvek@gmail.com>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 Joachim Eastwood <manabian@gmail.com>,
 Tiberiu Breana <tiberiu.a.breana@intel.com>,
 Maxwell Doose <maxwell@maxwelld.cc>, Tomasz Duszynski <tduszyns@gmail.com>,
 Alison Schofield <amsfield22@gmail.com>, Christian Eggers <ceggers@arri.de>,
 Andreas Klinger <ak@it-klinger.de>, linux-iio@vger.kernel.org,
 linux@analog.com
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
References: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
 <20261129-messing-fixes3323-v1-16-f01aa73aa628@oss.qualcomm.com>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <20261129-messing-fixes3323-v1-16-f01aa73aa628@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 29/11/2026 23:06, Jonathan Cameron wrote:
> From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> 
> bm1390_handle_trigger() returns false both when the status register
> shows that data ready is not set and when reading the status or the
> pressure fails. bm1390_trigger_handler() then always calls
> iio_trigger_notify_done() but returns IRQ_RETVAL() of that result, so a
> read error is reported as IRQ_NONE even though the trigger was handled
> and notified.
> 
> Only return false from bm1390_handle_trigger() when data ready is not
> set, treating read errors as handled,

I don't like this because, if we have a permanent error on 
bus/controller preventing the read, then the IRQ is not acked from the 
sensor. This is specifically why the code returned IRQ_NONE if read failed.

With the IRQ_NONE, the "IRQ storm" resulting from un-acked IRQs will 
trigger the 'safety mechanism' disabling the IRQ from the host side. On 
single processor systems (which are admittably getting rare), this can 
be the difference between completely unresponsive, not debuggable 
device, and a device which hangs for a while, and then spits the 
"disabling IRQx nobody cared" print which is a strong hint regarding 
what's going on.

> as was already the case for a
> failed temperature read.

I believe that reading the temperature does not have similar "acking" 
functionality.

> In bm1390_trigger_handler() return IRQ_NONE
> without notifying the trigger in that case, and otherwise notify it and
> return IRQ_HANDLED.

I have a feeling that notifying was needed, so that the IIO handler 
propagates the next IRQ to the driver's handler - which can then (in 
case of a failing to ACK again due to a read error), return another 
IRQ_NONE. This is paramount for the above mentioned "safety IRQ 
disabling" to take a place.

It is entirely possible I don't see something, the trigger stuff is not 
simple (to me). :) If so, please bear with me and explain.


> This is a case where the simple 'fix' may not be the ideal one.
> The alternative would be to move the status check to the trigger
> itself. Thus not trigger if the flag is not set.  That may have knock
> on effects if that read must occur when other triggers are in use.
> 
> Cc: Matti Vaittinen <mazziesaccount@gmail.com>
> Fixes: d07bf43d175a ("iio: pressure: rohm-bm1390: harden trigger handler against transient errors")
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> ---
> LLM found during rework for a more significant series.
> For that I need consistency of return value and whether
> iio_trigger_notify_done() is called.  This corner case fell out of that
> requirement.
> ---
>   drivers/iio/pressure/rohm-bm1390.c | 14 +++++++++-----
>   1 file changed, 9 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/iio/pressure/rohm-bm1390.c b/drivers/iio/pressure/rohm-bm1390.c
> index 7a6a16cffb66..6d4764b0b5f2 100644
> --- a/drivers/iio/pressure/rohm-bm1390.c
> +++ b/drivers/iio/pressure/rohm-bm1390.c
> @@ -630,7 +630,10 @@ static bool bm1390_handle_trigger(struct iio_dev *idev)
>   
>   	/* DRDY is acked by reading status reg */
>   	ret = regmap_read(data->regmap, BM1390_REG_STATUS, &status);
> -	if (ret || !status)
> +	if (ret)
> +		return true;
> +
> +	if (!status)
>   		return false;
>   
>   	dev_dbg(data->dev, "DRDY trig status 0x%x\n", status);
> @@ -639,7 +642,7 @@ static bool bm1390_handle_trigger(struct iio_dev *idev)
>   		ret = bm1390_pressure_read(data, &data->buf.pressure);
>   		if (ret) {
>   			dev_warn(data->dev, "sample read failed %d\n", ret);
> -			return false;
> +			return true;
>   		}
>   	}
>   
> @@ -662,12 +665,13 @@ static irqreturn_t bm1390_trigger_handler(int irq, void *p)
>   {
>   	struct iio_poll_func *pf = p;
>   	struct iio_dev *idev = pf->indio_dev;
> -	bool result;
>   
> -	result = bm1390_handle_trigger(idev);
> +	if (!bm1390_handle_trigger(idev))
> +		return IRQ_NONE;

I really like this better than hiding the IRQ_NONE case in IRQ_RETVAL().

Anyhow, I think we should still call the iio_trigger_notify_done() or 
the bm1390_handle_trigger() will not see another IRQ? If this is the 
case, then we only get this one IRQ_NONE returned, which is not enough 
for the kernel to disable offending IRQ. So, badly behaving sensor/bus 
shall hang the system. (Now, I didn't check this from the code, I just 
think this was exactly the issue that got fixed by the d07bf43d175a).

>   	iio_trigger_notify_done(idev->trig);
>   
> -	return IRQ_RETVAL(result);
> +	return IRQ_HANDLED;
>   }
>   
>   /* Get timestamps and wake the thread if we need to read data */
> 

Yours,
	-- Matti


-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
