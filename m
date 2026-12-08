Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721352;
	b=PHpPj2Cwuw+hHG61leFdV/bPwzLIL47HZVH5tmQsEdbK/tujG5dR/IHumiVkOMsc2j5g
	 bS8GFvsJWxZfFESnZem0MmBhsf0mNwamXdXYhb0zNBZEb+UHEZpttAAzUUc1NJmt8KMMJ
	 Zq96zWvfqq+LMidc9QYgVAXqnGFF1IpcpMhkZat4rAYJY3qVBKEFZeA14CfHiBbNTbff+
	 +ENQZPWFNVmjcZQH7koYDq0hXh0smxFeQXG8ewwpJkpT17u/4rgSCQxfjd8QatcQGxyTJ
	 1G2Bzuf4XSWeNOwmSTNLHfU02RQRc1HP4uBRIvI3xxjpyCh4/pAvTBUC1BMQGVFkpZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=;
	b=b++8HWqstrWyIA/t4a646dgk+y+nGud08ShdwCIXBsfcDDBzjewhN7bq0olIosYNE9eq
	 /o/YZqDCSdoJZvWlwgNVDUR8/zrAHhuvDzYLzBqKpfS0dsYsTyGM5s1UsboVf8WvtgC+j
	 kcK8aBETnuDZZMCwsvhVQwPJ+2BNF/Ir+wlKGPm2FryGARk+jz1pR1lyaYaVXBWCW7/+H
	 V3+FAF1vxBN1vyPjY4w6Ej9lgPd1I4HyocgXGK2YKiWimJAJT1Xp7LKvWP3sfV4UWA1ED
	 myvxADV6TB5CzpF+KkK2SDu1AIrDKIbGEtdFZXVCmekwusUqjiJGAvT2Aq6NuMF+2NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVdr7TWb;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838DC606A334
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 09:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 838DC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVdr7TWb
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-385c497bf94so4375519eec.1
        for <linux-iio@vger.kernel.org>; Tue, 08 Dec 2026 01:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721352; x=1797326152; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=;
        b=pVdr7TWbtWXQqI2/muoe/hC1NmBDrtcX6N3w8WbkoVuGEHhXXHAfODuMnr7LS+c4kg
         rI02arrb9u8BOVmMMiehcfRoVPqrQgCfp3BzQmXsxV2NWEckaehemdexgf7eXTOUgFak
         6M0eh4RGmqFsK7dS3y0RkaQZndCmT+zUQaJSMl93yyNXH5kuGtS/tSFDxD85dxPUJr14
         CG7CBBWB/G/8LRoSyOqB2EKsKk0d7kYtxZonRfdLbnAQW2zxmj2HNCSn7MxsD7/y/NP4
         iXQcmtYYYTnqmlA976vEpjuL4cSUENbmMfnVkw4soEVuRFyTY67IkOsBinSIN23XlXlX
         xA4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721352; x=1797326152;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=;
        b=175NHFZTtMelvQik3DJX6aUtAGlTu851xyL2qIaMmyWu7TAJ0AGEg74QAdlFK5kZVV
         ncHQtWp3URfBnwjm/E1f6FAqHCeP5doLhxVkeX9CRlGWCSvkZovaduw0otEwJuepXb+t
         xzaQ+lHE8ma2NQqhMISm4Isthzk5mBWgMk1aOXirGeXSwZLoc+J3FnLcJe0yVh25S6EM
         NbKnrle8TuZUB4tCfKsxO4Qo4d+waW/Nm2YoB8nlk9xlaXqTC7l4oM+yCT5ChuvfeS/V
         YPk5g6k2c1gcaZH3Cg8Z59Qb30C4Crw8gwA4eJoJ4WV6aSCwY3j+YD2hSuzH4WNV+9I1
         k3gg==
X-Forwarded-Encrypted: i=1; AL+hErHMZBgVZ6LhDQOuh7fqbkhNqu06Pf0ma5N7Ve4Z7SrBhsYQBUz6VPNlFFIHB2XB0kBN6ZD6NDYVF00=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBdhJuEnirUK+4L43rdFY9yIDBNiq1W0rOBCkUEp5MoJIUjL7I
	86jHuSnT+z6MLK5A4Po9bEDxK62HLCybncOfQTMUC6zKxsvsJIo6EckLrc0J5D2zyA==
X-Gm-Gg: AZFdTZc31lIh/0VLoMmyeU04bpAgSzZpSMYC0OFfN7dPSalco0FVzXUUqR4RzJrc0L/
	mb5AollPwsAzddRdjOQnSN7kSHOuQVF2VfC/uPg3NbyeXvfHZQRQ/X1mNTSSp7ZnQpvazvGyQT1
	/7UYARxbldNxsg1OEgXxdCQ4yWFacCO8WloQK4kt0sg9rolu5ayzn344c7w596uP618a+/gXkDG
	rBal83OOJoAZJ83Q7ssnT3YMVNFCcCbE8TZw4gtiFdFYrh06P1UYUTf0i87wkFrAwYrLoX6xOok
	5QHMD1WYRBBWHffLpRyi330l2N2M0x2/qBzoGIh5ni4aP9tm9r7Ao6BHkvgaaaFEXrg0YLRqODt
	2OVqM1VEibfX08YGN6LXxs8JEV9uXvfMulreH+WvcP1esD1y2X1Jzj/Rh4cQ4EOaOynJHh68pGZ
	tkKn5VDfwvI0WUN7gCx4fheY1oMNF+Faixg25RLfnMWq+GphppBEaLGyHgzla9Tq2cH7uvCJp+L
	9uep9jYjZLbTtjFvkxSaS5ggGQ+hFTEII+8zrPioafBlG0pvVcgiz9vAfPXvLk91IsRls9rhQ+Q
	+RpcKz7auJYCVKnG5kQr7orZs++WbF/D89ggTrUYr9mQx+EFOdVDklPVQBIiteSwDvuxy3uUlHO
	2yJuaT424vl8=
X-Received: by 2002:a05:7300:430b:b0:384:988d:6ec2 with SMTP id 5a478bee46e88-387521f68dfmr21539392eec.33.1796721351362;
        Tue, 08 Dec 2026 01:15:51 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm54172712eec.28.2026.12.08.01.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:15:50 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: andy@kernel.org,
	antoniu.miclaus@analog.com,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	j@jannau.net,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	neal@gompa.dev,
	nuno.sa@analog.com,
	pv4k@odayny.com,
	rafael@kernel.org,
	sven@kernel.org,
	x86@kernel.org
Subject: Re: [PATCH 05/14] iio/accel: add driver for apple SMS
Date: Tue,  8 Dec 2026 04:15:38 -0500
Message-ID: <20261208091538.5389-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206230741.12ba0f93@jic23-hlaptop>
References: <20261206230741.12ba0f93@jic23-hlaptop>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Orientation is a less obvious fit.
       case SMC_INT_SMS_ORIENTATION:
               code = IIO_MOD_EVENT_CODE(IIO_ACCEL, 0, IIO_MOD_X_OR_Y_OR_Z,
                                         IIO_EV_TYPE_CHANGE, IIO_EV_DIR_NONE);
               break;

> Normally that's just a course threshold on a specific accelerometer axis and
> so has a clean mapping.  Might as simple as whatever axis is normally down when
> laptop is on the desk has a reduction in magnitude to the point that some other
> axis must be 'more down'.
> 
> Do we have any info on what triggers it in this case?  A bit of experimentation
> on moving the laptop through various orientation changes might allow it
> to be figured out and perhaps we can map it to something simpler!
> 
> A directionless change event on 'something' is rather non obvious.
> 
> There are a few events that are really non obvious mappings due to complex
> maths (double tap for example) for those we have no way to describe them
> generically.
> 
> Here if we were to have an ORIENTATION event, it could mean radically different
> things on different devices, hence we need a more precise definition if possible.
> 
> Jonathan

I did not get any orientation interrupt at all, i am just as clueless as you are.
It might be that the interrupt is only available on even older macs, But I can't really
confirm, As I have no way to know.
On macOS Any SMS interrupt just notifies the AHCI driver and prints the interrupt's name as debug info

I have tried:
	- Setting the mac upside down
	- Setting the mac sideways
	- Dropping it (Created a lot of DROP interrupts and a SHOCK interrupt)

If you have any other idea's i can test that aswell.
