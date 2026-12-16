Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423997;
	b=G/JPc82pGj5T0sWf+Zv+l7ldf6BQqLRLtfL0o6uxAP5TZgHeOqsIGKlto4EQTpwuSLyG
	 zXTf03jnvoLDDJsoh7Qu3Qb0QJRrDGJeyTti3KWarxr2b+mxcYQVB/YiNWlUPyWbChY4o
	 5hH7vL602p8OEmIV/mLktB2/SKXLXLg2vls/umJre+drwmNRPXidOsv/Tb/c3fYeGdoFq
	 JGO6FK7vLpv8bsxaJwA0ow/5PpHnCKdOD9OdRReGn+RZb6pVthbfAjwXsClV0OT0PWRSq
	 Ke+CJyvsOBIJdpVs3mENU1pq46uYMIFwFA0gKebM2TxXB6EuTOaEg754lEwX8dXi2VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=T1cumo0Z0vsaCMaf/4QVPz6gznHoa5HjKFbCCi9N0yY=;
	b=VSBEqJi/r+vIYWGoprcVFoDneB+es/0EdUaXNwZXFsf9r5faA/dPQwxPMiBisDjHRGmi
	 1G+t+ouKIMIeuFRO7gnluAsHGtYXNRl5WflxpLkSOtbyIN4PbdqI1Jb2OzWWrxOeUoJG1
	 G2m5htlEsBITWa6A2O/tQZIqBeGgRnEmWQQrIGxjRGH9NXx3QSGgOeqX1N1G6clD0wxQK
	 OCHr1+LzKFNBlHifkaiuqxuVOxRyFgVlwHKh2Ry5lolm4GRnByqTy49ofnj0XKxxypQUf
	 ncdGic5ZDbqr3jn9mZrWhznxK7Zq9O4l8ISzp1soJcC8rz4XuR4VuOd9pFFf7fG0how==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCXFoe9O;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2C5606A68C
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 12:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE2C5606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCXFoe9O
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1334065f8f.0
        for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 04:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797423995; x=1798028795; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T1cumo0Z0vsaCMaf/4QVPz6gznHoa5HjKFbCCi9N0yY=;
        b=DCXFoe9OYvxTRRAn09YLZb9qb58xPOmbasYKpmSFKEL5FZdzoZbTWyAcOiViaZU3cU
         t61Ej3IgWmdAa9IaWftN+PKQUewhKidgLGMMgq+rHFrfHYyuqwlV3uR1n8T8Dn0lZElS
         OKk1vnVqJ5T3JcX3fJU58b/gPppD+bh2v6hdh3q2KoaB7v8s17zoN8h4ixEsAC15mP0E
         8OBFOwS4yS9fWvqxNDWDoZBm3DC286EkTa5GcH0bXHkbv46oMTiSlbGrCKVaDuc3L/Dz
         yucxGaIx4EiD2TV2duct3QkwCXSigcpRGyk/MBpXgowtCACWDfxkD1kqSBKFaXKtqO+c
         6sbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423995; x=1798028795;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1cumo0Z0vsaCMaf/4QVPz6gznHoa5HjKFbCCi9N0yY=;
        b=BWDYSLRk+5S8uxbjcdTpWYH+5aMFjAS5+oC0NyFet/B8xxchaBsCMqgmYux20+eE+/
         rUN1iBempK2gvpWqzPOlvX7m1MBOjViLXz3SgvaOEoS6saZuvD+5DP7IgmNXmagZ/CvH
         ci7+WHmv2tBSFBivGzeKYzxC1Jpf3x9QIw2nK1KecWVyxS6fp5vSS5yqBfdpLi946JLV
         P2jQBPEYm2zf2iov3UWsdb5ozBsTNx86HK4Hsnc0UOoW4y36htA7ZINqaw4ypnFrGvPR
         0PA9TDmvyj+QtuVkpxnlKMT/13umDnvo71uLPqdaV+fjivufKYT5yPbY0N35EUErwYb4
         fbQQ==
X-Forwarded-Encrypted: i=1; AL+hErFZ3/nEk228ltFMbWGPFrjziwRFg75T9Hy81lNVTPtKN0lEnPdZMx9QUuPTgv0eL8UeG6tfnmGcBkY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhOcQDYAG+7AY+UTFVrCmK8TLDmdp16ChgqVej3vYvl0fP7fKq
	WAe14FvQ2ol5DxKsziUK47RfCrY53hdMegN2AXW1h3G0zEhQXo7TtlQk
X-Gm-Gg: AZFdTZfyQuk7u9T11vxWwBQnWx2wLUY0s/Mn3rmasaty4VwctO5OnVtEPqk6tkTb2UY
	X7LLysAXkLNrUEr91RJK6ei/hNJh73RLtbjwgpgBPXswnBohgwERm+VstU33/48m2WDWqXiJViX
	AEibObM6STq32wStqgRo52xEmz172pKuX0x3u1w0VwF2c8xsEVz/u+EGn/XC08xi0X57mMXN5ee
	qvk1kJllhxFior07aB0zuHn2ShBLr8vivfy41NkcOr1QBaMGV1lC1eK7x6k1r72wkrDHopSsL2V
	wDY5jsl2GEQDcUpFo2y6nZk8ixtR+6o3i3NSHgiN8/mhlk3cqllMrtByfM7EAjM0EMWB8RrLqwa
	rd8ET6ad+qabW3wtQxWYmsMWsN7Pj+ylMFMRUj07Yp0dL/QbtGS6msxFckcbHqL+wm7s+r2/cNA
	xgG1XJGlFtwxuPW39WZAnU+QesCtklXlu5nNGsae8gImBKrol6c5eicK1dmJAWij75FTAhXbxto
	675HQ6Wy+R4xHyVTHiIhaGehCkkcR5BZZQ9t7gViDYZ4sRmKe6rIXB3OXPpgGJaC5RH1MPa309z
	sEL2Tnwwiqm6FhAHZHb25cHYwHA3r0P45zmlGVkVeNvw/1LvsnXWEw8e35/p7hXX8yBNPVHXkA6
	kKhIl831qIKpxml+J5bBlzrqgunPm0q4Btbg8OHw1i4vLljZVlK/xY/Wkm+3hQjR1L1qufe0FEM
	q2e8Ca/9hzDcxa8w==
X-Received: by 2002:a05:6000:178b:b0:4aa:842f:5f78 with SMTP id ffacd0b85a97d-4ea7de5ef81mr3763441f8f.46.1797423995251;
        Wed, 16 Dec 2026 04:26:35 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccc00b5sm5651567f8f.59.2026.12.16.04.26.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:34 -0800 (PST)
Date: Wed, 16 Dec 2026 15:26:30 +0300
From: Dan Carpenter <error27@gmail.com>
To: nihil-sum <pxyforeverlove1314@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Mike Frysinger <vapier@gentoo.org>,
	Sonic Zhang <sonic.zhang@analog.com>, linux@analog.com,
	linux-iio@vger.kernel.org, linux-staging@lists.linux.dev,
	nihil-sum <dylanliu050903@protonmail.com>
Subject: Re: [PATCH v1 2/2] staging: iio: adt7316: protect chip state and bus
 ops with mutex
Message-ID: <ayKDdhCShSnVmU7_@stanley.mountain>
References: <20261216111122.166865-1-dylanliu050903@protonmail.com>
 <20261216111122.166865-3-dylanliu050903@protonmail.com>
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
Content-Disposition: inline
In-Reply-To: <20261216111122.166865-3-dylanliu050903@protonmail.com>

On Wed, Dec 16, 2026 at 07:11:22PM +0800, nihil-sum wrote:
> Add struct mutex lock to struct adt7316_chip_info (initialized via
> devm_mutex_init() in adt7316_probe()) and guard all sysfs callbacks,
> PM suspend/resume helpers (_adt7316_store_enabled()), and the threaded
> IRQ handler (adt7316_event_handler()) using guard(mutex)(&chip->lock).
> 
> This prevents concurrent read-modify-write races on shadow registers
> (config1, config2, config3, dac_config, ldac_config, int_mask), torn
> multi-register LSB/MSB ADC and DAC accesses, and interleaved register
> pointer transactions on the I2C/SPI bus.
> 
> adt7316_event_handler() runs as a threaded IRQ (primary handler is NULL)
> and no code holding chip->lock waits on or disables the IRQ, so locking
> in the threaded handler cannot deadlock.
> 
> Compile-tested only with make W=1 C=1 drivers/staging/iio/addac/adt7316.o.
> 

Why are you doing this if you can't test it?

> Signed-off-by: nihil-sum <dylanliu050903@protonmail.com>
> ---
>  drivers/staging/iio/addac/adt7316.c | 113 ++++++++++++++++++++++++++++
>  1 file changed, 113 insertions(+)
> 
> diff --git a/drivers/staging/iio/addac/adt7316.c b/drivers/staging/iio/addac/adt7316.c
> index 86aeae66f5af..4336af6f46ce 100644
> --- a/drivers/staging/iio/addac/adt7316.c
> +++ b/drivers/staging/iio/addac/adt7316.c
> @@ -17,6 +17,8 @@
>  #include <linux/i2c.h>
>  #include <linux/rtc.h>
>  #include <linux/module.h>
> +#include <linux/cleanup.h>
> +#include <linux/mutex.h>
>  
>  #include <linux/iio/iio.h>
>  #include <linux/iio/events.h>
> @@ -180,6 +182,7 @@
>  struct adt7316_chip_info {
>  	struct adt7316_bus	bus;
>  	struct gpio_desc	*ldac_pin;
> +	struct mutex		lock;		/* protects chip state and bus */
>  	u16			int_mask;	/* 0x2f */
>  	u8			config1;
>  	u8			config2;
> @@ -216,6 +219,8 @@ static ssize_t adt7316_show_enabled(struct device *dev,
>  	struct iio_dev *dev_info = dev_to_iio_dev(dev);
>  	struct adt7316_chip_info *chip = iio_priv(dev_info);
>  
> +	guard(mutex)(&chip->lock);
> +
>  	return sysfs_emit(buf, "%d\n", !!(chip->config1 & ADT7316_EN));

Like if you hit this bug, then you deserve it, right?  "Ooo, look I
worked really hard and I made the file show 0 instead of 1 depending on
the timing but now I have changed it and it shows 0 instead of 1
depending on the timing."  The before and after have exactly the same
chance of being correct.  What's the motivation for this change?

regards,
Dan Carpenter

