Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796319996;
	b=GmGc1ORxzjaU5Q3S/2v9zlwkBIoghgDFVObBmDLJKsapMOZG1g1pr6OtkVI6Oo1xIKCr
	 JPOmZYWNZFDWAojef8Bbh9E0xLibFRbOwyQomPbmNru2cDV+J6H8VUSUQ0rNKlCOiRXhu
	 Hrye5ky3Yvtd74KgD7nTJDTWG308UkPVHGbAuVUPHepdSpBbkBimJgeC5Th+DuBzh9hsW
	 3estMTPK6yNtBUR/WYyGmWbkZtBGsCQVLOUe3MFOVcBF3gV1hBAsIpNrAvBZVevV+aBwk
	 f7cnaGPZ1TGKFzEuMznGqHpHZrgyoSxu5KyaRCP8nopwfg9UiJkm0EMsQIFQ6ULU1Aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=t8mPpK8UlEag1CFbuDjQY75gSm/DRtDdItkIDdPlqVE=;
	b=ml6Df7+33QK7FfuNLj+Vsa9FlApZmkbspvc8vtc7m25XHNvMms2kVVDADPd6TqfnL70U
	 juWhjVO6kcrok6xXOnnvKRXU+dMn46DwzQJHF/w6zuR8SDpGS2qQ693kJrsibkRQcZoJK
	 r9lJCmpROqfojqyC1woDWPNLN77VtUgVhbqbJEuPs8knUCoT2iUs6jxR40Drino23AWuN
	 irmWRa+U2njXtb+5qK8FuIAkKHooX6aBS08o27DeJng2I8imlZVb9JXw322ltRHgzgmZ9
	 81DNZzM4bIcwqxOhaSr3O7e9veCZW+DFs7h96OoHDiGsx+NFwUW1sWtXY4kWVFTDJ1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ptERVe0F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2294606A68D
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 17:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2294606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ptERVe0F
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so29970a12.3
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 09:46:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796319994; cv=none;
        d=google.com; s=arc-20260327;
        b=pf+CPYPeMGB8zgwoXHjZeRCJJ7WowXjQJrSI/zp6XxgRO5MEI8WUSkRPonQ5BEiFmb
         qEhoShANXheh7hC+9Yx1eN6hzP+r6KHtTLnMjia3aqO4PmO5ArXFlJ90+s7VvhMUUoyy
         hWpQAI6YbYRg+xNd8CeNcrvy+5FqsVMYAXaCN0ebOhurvIhMfi4H44KLFrjXqv0u8TG4
         aNBcBGfzKgSGw6Si32MLJKVztkCFPdB9XX77v/ctxVOqnmFFzPdr2qbRyoiGQN0w5qdk
         QofjKpsfZ23v+3NZWawikm/BPmGlQHCyJc39C3MdOzq+8RI1z2aRGHzeDuMOlh7Q4Yn7
         oF0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=t8mPpK8UlEag1CFbuDjQY75gSm/DRtDdItkIDdPlqVE=;
        fh=YXFfHXRwVMaGUdorjdV7OhJ+q3G6pe6skd5EGf7WwwQ=;
        b=lgq1quoO5xb3G6iDlKegQy5nlc21cbbiMz7+4pbKwjuoK7eKugh5yun2u7hwOYqEQ2
         i4rGw85xaPT6vgig0PBwSTeOSz0c9e3JHcIXLmQmEj3K7VwEPQJFTp2vN7W+O1BFCyLv
         B3g74loUCI0818Lshb96s0sIgDn+VDfdNuYEJZqQv3uFy5uPF4zFWXJ3MMxjo8nkS4Vm
         JsQEToCJAZstOXJ+PJyAvWOHFx6In2ti3WPVVeW+qANayAUHEfwze+qYJkYKLiEoSXnb
         nU1zqhUib4lOVDSUy34uOlqAIZZjlBzc34prBOQBL7wS+QDI3n5jjDxK7lEvcODiNT1W
         vh0A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319994; x=1796924794; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t8mPpK8UlEag1CFbuDjQY75gSm/DRtDdItkIDdPlqVE=;
        b=ptERVe0F12YqJ1l15NBlhUQqTzo29FLXz4lN5Cws7s0znzBnePK2CoaUpws3EZ6Urq
         G6ON6awoYHhnGiruq9BsAeZrPYDezlSj6MIuxIeDAaq5ErCpOwzosdXR3oyMtGtpu9XX
         6WXaMUpjra2XNcTcL4j8DApwedkIH/Im+QOYXmg1NZexY2N/St160IyijqlFfXHbFjd+
         Lf038fnCk+kVO0u9ygEUdHwysJ+h1VyPRxgCIz20blEAH3q2a9XvBmUKPTaQAKf9b08b
         ppEUMmHd/6F3xAFAbxKpt/W3aPxhcCJw7WNjDLB/mdd6oEsh9CyrooTCJ41ZxXM5ceLX
         jbKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319994; x=1796924794;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=t8mPpK8UlEag1CFbuDjQY75gSm/DRtDdItkIDdPlqVE=;
        b=qgg8QzmrZTAYxJd9IaZXHVf1FC3kmptsVXIGmkQaBREQXJedoYGpRqsSgyWdycARiM
         lj/p6ErDsJcU0E00c6jXDI5bxa+ghxBGLNYV5gvM2My8wrvuHYNprYXrm5lDILSImo00
         e2SHVrgaiconl/Ym7+3dKRgMI5UYKpl6IhxezEtr6qWe9nccWyRgqP/91Zqno3+HXcEl
         OOzIK9dvdCgnsQ/5wlrNACW46lAkmeBj7knsi40aCrmIon46BVjWrjwxKPnWZMdiylcV
         fhxuUyYbwXvt+QHdaNInYP6jt/RKFQibu1hsNszew9ZXndvvPKj8nS9SkW1+Sw7xT8w4
         tZiQ==
X-Gm-Message-State: APuU4Z+t5ttYH1zr6eg3ur/kp41V4362XvflGWk0gXlKrTMytfb/Msi8
	trxU3w0uxfD5VPrVKR6bvbUbyCuEp80zFJV/Zn9pGBH5csyGD2EpZeRbQU19sg81GYjv4YZlJRS
	KzJ4QCdQwbkaBFrChEckvCZLNK4rdET8pfMwi9A==
X-Gm-Gg: AZFdTZdbY3oX9M1/wYHnixz+vu6htunJHJ0fYIz3hKJrQXE2w+2V0x3/telaVucFbUQ
	l8qyKg7ibOnv+KQ9u8bjbRqYvcabPcp2pwf/SuZg8uxlXKwLZPPkH3O5OUCWZ6ASvmHDWzz5Alu
	HdWVZp6OxYWRKYs/9qK2EUMcwQ8K71ZmDvwMWmTz5FE5vf/ci3Mx5nLIicOAuby7vGJgPm4KHx/
	18Ew02+aM8mFNeOS+/ChMPjKVXnKU68U/vjCIo+AjZKRf7c6eHwoBG0TnNlvsfqFuum/7YW3xLy
	zf7j9M0Gi44rdlwxcywsfgMzq8a2QPlC9o2u5+z1Ru9KtXbIaOzN4MpEeojbqDLC4vsXa8zF77h
	DVdTrj0diHT6thxaWLkPh4cXkOjOSJnxEbk0UpQjaL3lBG7Sf7AiZvkvAfPncdjYu7PQWRH0aEW
	terWUbi7k9JoA4QPX7JV6iRp9j+Q==
X-Received: by 2002:aa7:c1d9:0:b0:6b5:8c80:d12d with SMTP id
 4fb4d7f45d1cf-6ba37e87eefmr24128173a12.37.1796319993975; Thu, 03 Dec 2026
 09:46:33 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129195658.198953-1-mohammedrah1289@gmail.com>
In-Reply-To: <20261129195658.198953-1-mohammedrah1289@gmail.com>
From: Mohammed Rayan <mohammedrah1289@gmail.com>
Date: Thu, 3 Dec 2026 23:16:20 +0530
X-Gm-Features: Aa3M54ozpOymp9DI4_duwUYNseXiQdF9Qgf2OJIax8tjrNl4-YtvL7YdN7xMJDE
Message-ID: <CAECerH0bCh8Td+c6+O9oOv-pO_KEgPq8eccdD6t1ZxeH92qNeQ@mail.gmail.com>
Subject: Re: [RFC PATCH] iio: imu: st_lsm6dsx: Add ISM330DHCX 4000 dps gyro scale
To: linux-iio@vger.kernel.org
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, Nov 30, 2026, Mohammed Rayan wrote:
> Is checking the OIS state when selecting 4000 dps sufficient for
> this driver, or should the range be restricted further on boards
> where a separate auxiliary SPI controller can enable OIS later?

I ran another test on a Raspberry Pi 5 with a SmartElex ISM330DHCX
on I2C bus 1 at 0x6b, using the RFC backport on Ubuntu's
6.8.0-1056-raspi kernel. I used a test-only debugfs hook to set and
read back the OIS control bits. The scale writes went through the
normal IIO sysfs interface.

With CTRL7_G=0x05 and CTRL1_OIS=0x00, selecting 4000 dps returned
-EBUSY in all three attempts. Each I2C trace showed a read of
CTRL7_G and no write to CTRL2_G. The previous 2000 dps scale was
preserved. With CTRL7_G=0x04, the same request succeeded in all
three attempts and set FS_4000.

This verifies the driver's primary-interface guard against real
register values. Auxiliary SPI was disconnected, so OIS data output,
auxiliary-mode rejection, and later enablement by an independent
controller remain untested on hardware.

Thanks,
Rayan
