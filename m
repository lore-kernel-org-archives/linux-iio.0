Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846889;
	b=21xVYf8NoHwSg5pMb019706dsv5emB0h2dlvDAKbeFS8HrGZ7AML+/aCVB/7aLhhDGP4
	 d2zE67IfSAMLmILXvVeBxn3OoJmZ2niHOFfDOOL52OMtqgxndPf//UNak07eclhuvv5cs
	 SkXivIDnR8XEdU0DIiTWAT9I4hff3vOj1QZDvqYJ+g9JI2aZkiCmL7j0HVu+8Dj429dNb
	 Nc1+W1WUMv2zot3+x29Hux//RiJ74+d3TpoqEGg5wAjLcmkAJ6IMiQww/UBIRswT4WSca
	 pUtph+gp8hxhvKF4uy0+OK0/6wY0ykutEaoaaw56i1LqCz1Q9JxIY0oiyVcVO5LsoPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gBdMRaSMKBPhBR+trrLHZtm+Df68exmBvTWntSbpAY0=;
	b=ecM1gtB6EIq6qEw5qnMQO1zBjWMbDxQ1ZHre1pDtxIOxsq691Wb9/9x7DWeeoFrwHNtg
	 M+yQ2th8A11PiGw2TA8tuRgWlcV7fBjzHIYPeFpL3v7skeU+xJkGI96/+K+5TiFTrfStg
	 Dze+UxGvHwvEjM3ROoHP3tXfR5P7UtAbt7FXXqqEksfDllFAcbaLF4ZvhzduKkS0Ozo4y
	 Z2V4WgIuuahdSj0Dbq8euOBc5vXifJNDzxdUsAmgMHuAdI2+hA4GIxn3YJ/CmdpP7aq79
	 SHNLwNBWXr/la7ASP4zqUUPx3M8AbnD7bWpSrubd1flmTxV3JZWGE9lQrnehPxy8//Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pBZmnIoc;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F18606A337
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 09:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4F18606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pBZmnIoc
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f717c96531so6944295ad.3
        for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 01:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846888; x=1798451688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gBdMRaSMKBPhBR+trrLHZtm+Df68exmBvTWntSbpAY0=;
        b=pBZmnIocWAlKJ7HfU1cc3PBVvydBZYl/KaTFYzTTWSP5tpS2cFE+UEUUBx5oSfQFqT
         S0WjDbceovyP6Ctm5KDyqjO9qJW47F9lDy6m7IoNq3fdseJfDhkFNCEGRTxm/KKQe6z2
         dou/bhO4fnnL+nTfWqNJHlh3VOdroK5xcdAcD8Si/eScp1WR5Sz6R4m/4dhXs0V+cfsj
         vDDC1bzJHq2o/Dcw7w33g+7KRrDbKJRc3cS1BQh+sEME6xjgqkQ/fU2wYseRQgC5pC/C
         33jPBA/beyTOQtDA4F/BXhOYxjLDCTONQbKYvQAm6mAqynCnXiPFbXb0VXU+7hCt07s4
         32ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846888; x=1798451688;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gBdMRaSMKBPhBR+trrLHZtm+Df68exmBvTWntSbpAY0=;
        b=ATlVtCFMnYM1is9uwdYb6m5kDsgd6zTq8h6hf3kAaAqB1zqBOjBv2+VqPUc1vsw+U6
         XYd6uyP+VxIV1tENsq8CXwURvpLtr8NK/JsIxi04thHx5U3Cu9K74vdhU4hM5lQAOIPr
         +v2iLSASXwOcUmK/eo2CSHrkmSI4Uz4em20HB0iRXLyoZzypYB16AArTSoeJd5HOmGUA
         Lt5KCbqB7e01kzaEzmUK6kYjllLo+3g7L3hohHa7J0bj3Aen3EgVj2RTBrAhK/OXWWxI
         B0XiVXrRGcytupIxREDqYBY/yUov7+X3rkenGqsWQXVt5U7z16gLopNQdhQmX6qbgZma
         CfTw==
X-Forwarded-Encrypted: i=1; AL+hErEaXQovdwsFd9kuhbHp8MOZKWNliFEiIvdAg39O2nQFXCSAQEex4DnWHRBrBJeppUeSO2AiTapFAPk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWPl+uvswECPh+OB0Di1eGGYhXA7AT5wxyC+QoyVSRABy8/WiQ
	b1vKpSQBpCb2hKDFQQttzv24u5pPHiFfmIJR7fDAUXH6hB/yXGU2HuTG
X-Gm-Gg: AZFdTZflPa7gBAIdKRpscV/QRby4i/xXrmrt2nZuVticllResVE0ddHxwUBTo7ISjtz
	KABBpHnjikOsHz1rCrkmrRKffMGPUJFMv+/7RIG1O6Mduk9b4wL5PmsLa9ulkbYJlXfkImX358o
	gGcvW74GCfUaC25LbMpac69lKoBg0VRdgn4IzQKKyeZmNj08eVLmK5s+QNfezznjASFf3h0Oi2S
	u6dfPSjgBKdNBHfDVTOpQkMlIu9wwD/bbfovCawsNimSBgF2uV0CBkQ5KUfmtlZpsBjr0lk0nNm
	VRmLnPo/czqytmMfwrAXLuAIcgAnEALfzVju63nuOzM64vMxnaKuIkf5bmGqQG0i1jwfj/SvuRO
	Etp5OvOZrziM8LS7jZcVNAXdHmxVeZ6lucj9w0xpWefs/uAAeYbb+79cUVrJAiTc1J98UeAv4lH
	hie+pi26XdcsXE41lh0fAbh0X2EVxoMLFPikR1jCS5lB8A810e5P64uEEFonshJ4Eg8ZEZ3/vzM
	4kg30KiAuLQVhWYqg7qZA6rBTeEjrKb8dh1MgqjRHYWeOKp2MpSNhR+chszU7lvZoK3brfaJ8eZ
	bfaaSsW2O+rapPRX/WY9JS00p/lX8Ut0H0StdBXOzdHrh5e1eEFnji3YyFamiKbP
X-Received: by 2002:a17:902:db09:b0:2f7:5749:adb2 with SMTP id d9443c01a7336-2f75749afccmr5314085ad.13.1797846888155;
        Mon, 21 Dec 2026 01:54:48 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52ac57sm40968905ad.71.2026.12.21.01.54.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:54:47 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>,
	Nuno Sa <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Esteban Blanc <eblanc@baylibre.com>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] iio: adc: ad4030: do not divide by a zero-rounded PGA gain
Date: Mon, 21 Dec 2026 09:46:25 +0000
Message-ID: <20261221094625.69396-3-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221094625.69396-1-vineet789thakran@gmail.com>
References: <20261221094625.69396-1-vineet789thakran@gmail.com>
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

ad4030_set_pga() turns the requested gain into a fixed-point divisor
and divides the reference voltage by it:

	tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << mag_bits, NANO);
	gain_nano = DIV_ROUND_CLOSEST(st->vref_uv, tmp);

The only range check is in_range(gain_nano, 1, ADAQ4616_PGA_GAIN_MAX_NANO),
which lets very small gains through. With mag_bits = 19 a gain_nano of 1
gives tmp = DIV_ROUND_CLOSEST_ULL(524288, NANO) = 0, and the division is
by zero. Architectures that trap an integer division by zero, x86 for
one, oops on a sysfs write. arm64 silently returns 0.

Return -EINVAL if the divisor rounds to 0.

Fixes: 185f7b6cee61 ("iio: adc: ad4030: Add support for ADAQ4216 and ADAQ4224")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Changes in v2 (Andy, Jonathan):
     - Split the ad7768-1 and ad4030 changes into one patch per driver.
     - Add Fixes: and Cc: stable.
    
    v1: https://lore.kernel.org/r/20261219181335.348114-1-vineet789thakran@gmail.com
    
    No hardware is available for the ad7768-1 / ad4030 ADAQ parts and there is no
    SPI slave emulation rig for them, so this is a code reading fix with no
    kernel-level reproduction. The arithmetic was reproduced in a standalone
    userspace program that uses the kernel's real constants and the
    DIV_ROUND_CLOSEST macros: built with -fsanitize=undefined it reports
    "division by zero" for these inputs, and it is clean with the guard added.
    Gains that did not round to 0 are unaffected.
    Compile-tested (no new warnings) with the driver and its dependencies
    enabled; checkpatch --strict is clean.
    
    In ad4030, gain_nano = 1 with mag_bits = 19 gives tmp = round(524288 / 1e9) = 0
    and passes the in_range() check.

 drivers/iio/adc/ad4030.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iio/adc/ad4030.c b/drivers/iio/adc/ad4030.c
index d619501290831..7847d6e278b09 100644
--- a/drivers/iio/adc/ad4030.c
+++ b/drivers/iio/adc/ad4030.c
@@ -504,6 +504,9 @@ static int ad4030_set_pga(struct iio_dev *indio_dev, int gain_int, int gain_frac
 		return -EINVAL;
 
 	tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << mag_bits, NANO);
+	if (!tmp)
+		return -EINVAL;
+
 	gain_nano = DIV_ROUND_CLOSEST(st->vref_uv, tmp);
 	st->pga_index = find_closest(gain_nano, adaq4216_hw_gains_vpv,
 				     ARRAY_SIZE(adaq4216_hw_gains_vpv));
-- 
2.43.0

