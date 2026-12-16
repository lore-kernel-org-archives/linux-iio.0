Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423807;
	b=NK+Z156/Ur7RpxhQuH8EaFyUYTbMS3QgBK8Of5Kl1x8XZu9Yyrn551ND97DakvIFc5ao
	 Oh/bZFk31lAo59WG/hKGH2ZZSmLvn/QHHOH3XTfZcnIJ0Xbms6ac6IGKIreXim8wo9tgf
	 3dvz4eY7uOdWK+3oc0+3Ob2TnjB6/xTPxEHdtkyJc8QZlhoEPj8f2LqIIlqmWvkbc+v3U
	 Fhsvjl6nzVlDJhzTaS287lEpsboSaNzqcZUm755gBJHolQEsrln2BSRDOTLObYBIon9XT
	 I57tZSXbHdogvObsXK+g7QbX52nTmlAjg6zyMMvGWgcu3dQsbcijPelOa5VJETP7DNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5G/mbkMXRtLl22/fpSYJwzaotLCqYOhNdkO9GqhGLkA=;
	b=pcsMIyXeQjovr+h2ENJW4hA5hjQoZZ2fGWew5ey4Br+TQ5b4jdgKM9EDiqsXyHQ0rNov
	 HTd2tN14hwiamLS663uzRk9v6rfFzEjFzmJCqhQ+DqODGq1ic6J82vokuPMXsFTZOwd18
	 2rjHTolHuJn1FmOxdcK3VxjWIRzxlII8cjMag7kIkS54nGszbsQKhAiEoyxnXTlL1Gh4L
	 oFE+637dahKCS6gyt4zwhnGyE9eJHE2xc8ap7UzH5jPvLqkfhNjtheF5/UK+xB7EJI718
	 go8uMi1Sw7WXtGKPQ+LppC1becx+KWJJDHTUE/nkzDq/Xm9zw3rsje2WgnYsNAcDcAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMrntSOA;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE50606A320
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 12:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE50606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMrntSOA
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1494950f8f.1
        for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 04:23:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797423805; x=1798028605; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5G/mbkMXRtLl22/fpSYJwzaotLCqYOhNdkO9GqhGLkA=;
        b=yMrntSOAwjoKfnngZh+npR3ojHU13MQ39nXE9btZ6i+yqhs1ZXnsOylfcSV1ICHptD
         7OnXHmRCa5n2UdL3XaDwLSFO8sl/XIYG04BKfnfcObCTEnTrjdy0qi24aMCKbQmOFa/s
         8dr7aWR+4/fr7DlcP60T2cDV27eCz9X9hHIN3HkG9Huba1uAlHHAtdlMRQZ/KMFg2t2F
         lludSkoCLOpoUXz7LkDluD0IoR1lTFQFHk+eN0tnvRG60XwAkcEnpCEHEbvEOfjHFZbD
         /u91V5yJMRMsOInaOGoHBxjmPnFaP2DTkPtzBxzRk+7TL0w5OeStd8ZxV7yp/ofoe/Ha
         cTbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423805; x=1798028605;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5G/mbkMXRtLl22/fpSYJwzaotLCqYOhNdkO9GqhGLkA=;
        b=Efc7qo87uedoMuee6SCE6Wj+KXep3IfmTT7g1KuA93MQIb0VdsztnGzhwUyc4UWvA3
         zCC8opkQoinGDckgcV9HED25YMHNVGSC5zDkyOR5SlKTPXpUAnE94sz+I9/rqgQcm35I
         8HYEsZFe9OGvO8smvwn0l7u4/YErdZHL02NmsvrnuNt7EXxfr8moUv29cHq7jigL2b+l
         thTUgS6blkavIezHw2ppo7DDhwUpvYSHfe77FXz0UwZell6vxLDGMGSC3mqS1cY8yXUb
         0A/tRilwMOd9AGNtDr+/XN6mRZ3OMZrXyOhQYoexZQfgLzo9lQafB7C5eBVI6a8uSGTD
         swBA==
X-Forwarded-Encrypted: i=1; AL+hErGQJH0gQ/pmjD4P0xUIsvUZGqoha5nOXPUDOVehIodkeZtr4V8ZBCDD70NQnt/OW1rWzVM9cuXujug=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1Kwn1HPgcbDQNJkugsd5cj4VcoXlTdtZ2aS01s8kdz7deLRgO
	r5EtPMfW6XSVqQwerzAiUqY11+sSYZKikZD7vLTYkN3orku44BJTyleu
X-Gm-Gg: AZFdTZfKf/QNS/D47S0rEfaV5R/biIVByxYfmz0jdC/LjIXBmOxHHXbXLpfxNR0tqFL
	ci4QE9Ojrd6RzvjgApMMN5go1IE3mL0yruwwf5em2FPqf2WtfoYVBArHFMn+xTWIZnvgZE0iSFU
	azW4QDuOoBiRuhGaPJr3Aoe/1L4iYPsee7Aoq+lgAkwA/9/Iy4oCKP+y1QYET5LXokFCjdew1/x
	/Zaa5sN9B3EiL+6ocqBr7yAZIJ4msX8gMF1M1cLLK0o6SnJF3XYh2MAIrKkZpHEWaPaLr1twxfZ
	I6CqOQcV3atjUaGLR07rIV6rO80cWI3LbHmzH/KkP76mbNmYzmA8yVJBKaQ9xfUWY9VQn2s01z0
	CXzBFeL3/JyCYhHzjrIi+m2bmK3wMluV6UWAjwP7TJRGGAVeyJqexoqT4TX7ssgaPjXMVMcAuCh
	wHf315Rk6csvyOKotlvFCnVS8X+EmMS+O2SoZ0iI6q9YPou1fFsMtIoAqu7CCnabihLDsurq1RJ
	J1aZQnJ4cJFS4P6XuMcYW3pDS23D5y/cfEYQMjf3LJM2QIJyXipoJ5DYmF6ttc6ZX8tYfpYi3Sx
	H7H42wkNJn59p5bB1sYURohW0QKzLX7vOrZcnSO+xDnxCLrJOsBu5rfkyE4fRTBCtWf/oQYb35d
	01vlhMP9emK5v4ifCijP9kNodWEHwUpej15eaoS6O0NtZBQs3qVlNMpFvSOy6QircZ3khvmsacW
	yCR7D6xVvzj/41ut/M5nGKq+xBN5DkTtN86po=
X-Received: by 2002:a05:6000:2f8a:b0:4a8:1b63:215d with SMTP id ffacd0b85a97d-4ea7f94d48bmr3930466f8f.27.1797423805045;
        Wed, 16 Dec 2026 04:23:25 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm5526514f8f.8.2026.12.16.04.23.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:23:24 -0800 (PST)
Date: Wed, 16 Dec 2026 15:23:20 +0300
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
Subject: Re: [PATCH v1 1/2] staging: iio: adt7316: fix adt7316_set_int_mask()
 mask and error handling
Message-ID: <ayKCuOZPw9IHAIo2@stanley.mountain>
References: <20261216111122.166865-1-dylanliu050903@protonmail.com>
 <20261216111122.166865-2-dylanliu050903@protonmail.com>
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
In-Reply-To: <20261216111122.166865-2-dylanliu050903@protonmail.com>

You need to use your real name.

On Wed, Dec 16, 2026 at 07:11:21PM +0800, nihil-sum wrote:
> Fix four bugs in adt7316_set_int_mask():
> 
> 1. Define ADT7316_TEMP_AIN_INT_MASK as ADT7316_TEMP_INT_MASK |
>    ADT7516_AIN_INT_MASK so AIN2-AIN4 bits (0xE0) on ADT75xx are not
>    stripped when computing INT_MASK1 or ignored in the mask check.

Why is this a bug and what is the user visible impact?  Split this
patch into four patches.

regards,
dan carpenter

