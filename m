Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798464949;
	b=jVmlMGpn27s7fNFhqDLtnsIv8BGz3PBSd8cOV+TDSEwS9evTW/SAnC6Dw2ybD6eC21Rw
	 WNGlsAqz7+2uO8TJWEwCaoP6vvGMU2Puic4qfWFWezcALvFL7cVxYO98+j+Dj1rrDb4SJ
	 jhFsgGR6NhTm0W9DR8KNksjpoirBYZs6tkQH8kHcQ7LfQ38Jstel5StKFzN2uPqqtFPQw
	 SapmENPIHT81VShj290jfn8mxMSm6GuYVA7/KXq32tNqVHeRWLKRR9FJXfB1bx7AFz98Y
	 qB20IuNcZy3s8OVfL0PUCZhV6pcpaakxTHH6p4Uy6w2gQ18DWdoBkxejT0ukwVsZQjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=byyHXFoLOz95TLZiVVi4814sKJnfwtb3HZ4hnKXmC0s=;
	b=yybZpeWFar/qkeCKvjytswQEnyVtO6GnACBv32bGSdUlBfVS8UD/j9Xl3+/njF6a7uDn
	 BpWnG3tnuYW325A9d+MG5TMnhqzt+vKGLZKjLa/UXXIN9nqhU6dTKgbVKXoJ7g1+geuwt
	 HVqUVzLTSaqLvy34/XEsByA3dyNoeKtwsA7r7Cd1HfIwKNNTXl6z6FzTA/DFHPFdJ7kJL
	 tdkMzosGuBZEji6CGHqzK5YglHn+WgDo464kP/i5oUoPooH2hesyUlomIUcjHj+Ei5+xo
	 5I2db4tv6324xwhBZiS/8NgXj2M78zzM6801QBJWAAcH4Q4cZ2/dwySg3FhrSANBjOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PvajPmjO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB59606A31F
	for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 13:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB59606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PvajPmjO
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso7172725a12.0
        for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 05:35:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798464948; cv=none;
        d=google.com; s=arc-20260327;
        b=JkQTxQnqSzlc1CtvDZ49iMiyOolfBvD60UvUtg9HTjgVxnrHeXjmkOO48noEdw/B/4
         qXAd+TY3KA1iNn0f/TLhul3pL8sJj4mEEw0DteoPnEUY0nzoQgzwuDFWnDPKfB/4FhkE
         RPGfljEXY+V0y+j2cN6lxJubfMNY4MGaj234GDmgehcGZWNQfGo9AbBF8utj5rq141fP
         2sUq2d4Pye2NWeSUS90eE5phhySPkFLsJ2ZevAniBe6JyRngaA5xurZPJGuAWM0kcRhG
         YyHjHNIOWUh4/yWUDcWEN+MpoU+X81yFttIK3lldeR1XRgWgXPTMSgheIOh1T2XM3Swp
         ACGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=byyHXFoLOz95TLZiVVi4814sKJnfwtb3HZ4hnKXmC0s=;
        fh=xqasIBcJ7pnEsAm+x+vBi1oAVAPsCO5HHgoR7czYfOs=;
        b=PZnDC2CKhdi/HlVZvxdkZAwAmNhUJMA/tmCizJrqGV0/Ha2VVvm12kOja+JkrBd5Nt
         yM9lQPwbL4xRsIIU1vCM+qKMHK/uZO+medAf43IOLcdVCM0p0ve9Go7k4pX1knR6yY72
         SsboUXZuPNUQUNtHIbkAkSBNLx3WJvjfs6rAsyYqDjmeu5QcbZF10+CMDx2Hzk440Zfh
         K96ji2OmleGtnliSv84x9VMUKey1H4EwIJz4gmcbkvEXMYLQi5RDBTyU6ygmwpR8RL31
         Ux2bmTlZsSTXpr93FtmerNJDF1G6UUEIRmYuPRParmMbC4VAmRPsFx2SYJ5TUkQqbvtH
         HIxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798464948; x=1799069748; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=byyHXFoLOz95TLZiVVi4814sKJnfwtb3HZ4hnKXmC0s=;
        b=PvajPmjOrFlzsi3G3h5x+aGHotqR+Kk0zxFSnszfJyGPiQd7qRFEex5bZ7H955tGTT
         ypQnTqhYctDiEErUpsuEhzwWNXWXpVhXNtkVTBiMIG+jBlH/Uvz2CLg0KscaCOoceb/m
         9YZ2GLa/0qfQcXE5HzeRgxYv4DWE2h7nzAvCvZK6Td/Wi7ds6ZY90bH0NqBdVBXYAPHy
         qyBfhbsVvwcfINjJX/WTpmjWN2SgYbGyiMTngwsbDUF2HuLd9QuOT8FcW9mothZ8djzC
         AArf0LHTLH1afuOXkAqb7FPeNHdqr1apy93YVJc+ztLl1ns6+4JCNp7hjhSQOEJ7YiKN
         f2RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798464948; x=1799069748;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=byyHXFoLOz95TLZiVVi4814sKJnfwtb3HZ4hnKXmC0s=;
        b=NVDXYDOK7zD3X+hxet+ZCDJea7p9Adn1ixUnnkoPEAVJ0Lc5CxgRo8ktrUIRQSUyYC
         FOllZgMFVzykwBhMxsnAPEsh2Ac820q8enSX1XFUrJY/N65MiPWYwL9ZbnU3aWX6vsp+
         M3hWgl3lu3lrrHu8SIANE5UOf+B2t36dsnr4EEHTKU8bQUnHP/8DDvN0Na/RIvedowba
         zKVkcNfMdH/e0qQFLHEJ7iJYT/lJZXZkW+ttOxyOd4PjknzWA0O+FpK5aWC0J7CreNRV
         /+eAqv1kcu1ZbYipOBgBmHEhq3RYRNFB0lyQr4HR0sLorM6Fs6Y6sseSve0Gs324B/sI
         Lh3g==
X-Forwarded-Encrypted: i=1; AL+hErEFRCEf9RmvcTyNuGMQQKEVEQMWosVCw56fqhMCHwwheRi6Y4HUb0hsjLsfFf7M6EIGWrIbVrHYHb8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVptFRzGli4Q7/TG+xXbDHjRPJgNpfX2fcB5HWJ7jC30uiyZAs
	EkjoL8clnB87RVSh0zoUiodCay84GHV/vccXnA6MulWLJVTe9O4kfxAtZLZfMRwVGeGdwV3CRbN
	cd545+07M+Wt5v0mJ0zz4ZJ754fMsMdQ=
X-Gm-Gg: AZFdTZcq5OzUV3/14E5KkSMJJWEHOpMY84xiAF9uOm6YmDnnAwKWlxN/55onoGmg/OI
	UQ+qoudRNOr2WU5Ttx5KGkbPxlTj4oBhNZwE3iqMr1DGSFjUZVj7Z2Gu4vdiTddBAd/tT/sGup3
	dfEkOS/4hwL+jLF2TP6qK8BSvcTdW8+z2zNnwDC7blfjtd2UMVtO7mjCVJVp9jngdDvY0GJcjEO
	wUD+eR23Nn0kczNHDZLkSbSJQ4bsbke4ndQZsnF6G0YfR6UainCxFLemGzttDru+Spf4eW3PtQR
	FWCHCsSB/jsml46sVldOnhmdYajWvk0ZeFsFBlkwntBUXF9u7Fv2zQOD7Ml0eRMgAtEWwxOXKSJ
	8MQj55urTY6/78O4eIq61lcFnFnmYDzP+IXD4JZcwsNPCqZwykfKVsbf3nS2MW95ixHhp5PhSYF
	GBp/7YrlVHOCIiWcoB9CjMIKu6rUvol1jBFxhaxDmHhZXufJGfk5GvKAdumeqY3Vw4ZUsiFAc=
X-Received: by 2002:a17:907:3e85:b0:c59:9c02:18b5 with SMTP id
 a640c23a62f3a-c59e126d140mr1336024166b.11.1798464947412; Mon, 28 Dec 2026
 05:35:47 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226222721.51276-1-istiaqmahbub84@gmail.com> <20261228130920.188ce3e3@jic23-hlaptop>
In-Reply-To: <20261228130920.188ce3e3@jic23-hlaptop>
From: "Md. Istiaq Mahbub" <istiaqmahbub84@gmail.com>
Date: Mon, 28 Dec 2026 14:35:08 +0100
X-Gm-Features: Aa3M54pa6VCplDABAz2vIMvVmR0MyBFaZFSs6D3n5LuFmznTyTvWyc95-W1PjdU
Message-ID: <CAD2TYpS3CLeYKp+ySBAq4KP7Z2G3S--HPruQ7r=_cc0=XTS3tQ@mail.gmail.com>
Subject: Re: [PATCH] iio: accel: adxl345: Clamp the inactivity period to 255 seconds
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, linux-iio@vger.kernel.org, linux@analog.com, 
	David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, 
	Lothar Rubusch <l.rubusch@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Jonathan,

> Why clamping rather than rejecting out of range values?

Before f6f22950d925 ("iio: accel: adxl345: extend inactivity time for
less than 1s"), adxl345_set_inact_time() used min(val_s, U8_MAX).
The split into separate inactivity and free-fall helpers dropped that
limit. I chose to restore it so that existing userspace that writes
more than 255 seconds gets the former 255-second limit without a write
error.

> Given for other out of range values (such as negatives) the function returns
> -EINVAL it seems a bit inconsistent to just clamp this one.  Was there perhaps
> some history driving the decision?

I checked the negative case as well. Both arguments to
adxl345_set_inact_time() are u32, so the final -EINVAL is unreachable.
With a mock I2C adapter in QEMU, writing -1 succeeded and wrote 0xff
to TIME_INACT both before and after the patch. The readback changed
from -1 to 255 seconds.

I'd keep negative input validation separate. Returning an error from
this helper would currently leave the device in standby because
adxl345_write_event_value() disables measurement before calling it
and returns early on error.

I can send a v2 with the history and rationale in the commit message.

Thanks,
Md. Istiaq
