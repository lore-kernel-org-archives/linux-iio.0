Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846863;
	b=ByQT3Tdks51ijpaxCy9XdcTUnKHFIQB9zS9k8jy/WXmLZG39Rhil9+yFvlSwyl00YEbT
	 gm51PAX+JPqFTGSnuRmdqAOcF1Q4nv8Q1t3pOLR2x+7bzRsl0M1fLnvoMzyfHMlq6yNb2
	 HJbXu+nlZCjXOuvgBzVU6YjKgi4oCsJK/mQ0SWDeJTr4w0xri+dvMOCmfSnFr2+gY9NKM
	 tkX/yYAmh7HlFoJONOVB6FSx6sdZehHeI6ow1KXOXqxPa7S6yArgdmcpAipfixo9o4KFi
	 FQOV3I7hUpQBz/ctZQSFqYpQpCPdg81xtxx43X5mlwH+ZZY3y8tph9I84kBKNtEaJnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CU2chYJ7yTI5pH1mP0PqVeZ61OYZABCSDUBVc84Rrb4=;
	b=b/attLNwyeYd3wCgRArm78p1PQXD002PjESy7x2s102GLMc+rmJ1Dt8cEvpq/bqHKDqS
	 XfeXtIfVe6KQrs8/JlZ4MLcLqUOsWFN0dc0RXfmvtRvWUJpZeMUn9HhC7VanzaLroiY6Q
	 1eILAsKwi69GLq/vBzecZ0X2Rtjfd6I7hJykXVN2XWOA0tcKrrJCyKsVshcWlT4mfqlEv
	 0XHKBxt5fFKm3TKlawVSrUDeiyUYYuHi15l9IyE9VRx5rSw2NeeGFsTQ+aB9y0DxEMe0Z
	 tsMwhozZ/Yqn72PR4RTwbybYlPncI8r9j5y3y3rwS/Y9VTvHfmSLDWiMReXV702drHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dd8G021m;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3D2606A31A
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 09:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E3D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dd8G021m
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f7470ce351so4119685ad.1
        for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 01:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846863; x=1798451663; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CU2chYJ7yTI5pH1mP0PqVeZ61OYZABCSDUBVc84Rrb4=;
        b=Dd8G021mXve3gw+Pz78ciYEwnyyhk8qzhtHmhDAUdHkHrCIHIs5MsAD5VVphkzaMcm
         bCVVSAQsV2J5mqHRSVZP++isQaONn2eCWrLTfrdrtm/ABWpugxRmK9kigSlLiQx9mSwS
         VGvll2eOvk+FUUOWrZvSZ5WbsUQ4Iao/bmTS6FhdMRmLVnMboWcm9xngw34ToO6uKEaP
         obsgtUnv1IuyTwibhu3Zp0iU+KJJsZeys3OkkHs33UDX8mPyILq7StqSQ8v9tjptzlrf
         I8ZtFMJBQKb0q1GcUoArtKINGzQVYvvEeJYQOo5ipg8E+L6lxDCWcndgnamTAQrvRM5i
         rTfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846863; x=1798451663;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CU2chYJ7yTI5pH1mP0PqVeZ61OYZABCSDUBVc84Rrb4=;
        b=W/wv6DQrUYk2bl7gDyCOFyJdbtMcoUuM4bxUSoTa9v9YiG8HusszvLcWloPqn5N9TR
         O9IH7lXrxgzmKssfMOD+guz2LzXuj1sfemhyc5CE6yfdvgiIadkIq2HCXIYzxXDCBtmD
         3R7WMe4RhbnmZdhRrpdX+jXmzeht9GkeE0S/Bpn156O0bVjczt+DVMKIFjYAYWxOeeBC
         piRI2BFdk6BhxHJOjaNPZWzcgO53IhA+TPZLYTV6/mSGyl1xghol2Nn1JiO817/AyVpP
         /nVhEO6n9lSVdfR2665hqlGw0RNcku0EhZTWsYkfJEZwk5YP3DfnwWNOEouFgI6icMbx
         aUvw==
X-Forwarded-Encrypted: i=1; AL+hErFI7UuxjTm/ShX0DPILzWU2Nr595FEzl0dO3wu3datu+eZk9v1ptod6BXHjwfIFvDhyOcb7h2sYYkQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGA1IdmxnbuzUJX4PLBqpgxRp0Szj/ewCxeyJw3cp5vLkCjRSkd
	cQQoqubk68TBYBHKuuqnq4qmwhCG26sb+SKW7fQaYRszPADRkkoeftaS
X-Gm-Gg: AZFdTZe04gMBiF6fBRWQalTm0qUcp0BIBu/Eqsiz0b1rX1I+5WCF5Ct40PG7yAgdL6o
	lNFIKKG0de3gobX+qWAE9SWlzWROQzC1paxHWY9XMJ/p+TpEPS59QGiyfM7JjH812U/GYjt0UNz
	0xartlU1WBL6KHPplqQX6+xmj8tLS8pr1wfvn67jy7tlwp0oAeMfraaR4T+Rn11ASHA0silPezr
	JEmyNctwDHG33ykUjFC4dPcRApcaFZfeWl9hQ+Jl3CFHdTc6UqXdo4UTe9Ab2fbwPzuMao+iTK5
	IViY2Igs9gNvujyXAVT+RQawTfa7BNVh9VE4rYqWxMJrcddDE/bpPL1elTD3UG74lzY/LJp06Qe
	IlXevEcc1tX6oKfVYolO09yCJG7h/nOqJUIVTv50eS/mRtVzDOXSeVzlT1fObKHrj3KXmvcRPDr
	cqhEFd9p3naB8SO3vjmG1y2Lx6KoBSRxamO6PGB6Ax4dY2OiSffJTy4r9GXwwrb5P+hJOgupp44
	skI4d0mbhu+V2WoV4N4FGGB+Tk3ci9Ki36O2k/5xZspvMU6Y3y3uiF9xdSEP6M7VBUMwtfSxDiw
	emd1hxLfT2zhzpkhYcPP2lBNMh6cxxL7tTQohdBW6XNHPjs5B/VBKv3FKZuoA1KbfY3DbyMYxHu
	6amKceFJ6sQ==
X-Received: by 2002:a17:902:f548:b0:2ef:cf8a:622f with SMTP id d9443c01a7336-2f58cfc76ecmr61848345ad.17.1797846862736;
        Mon, 21 Dec 2026 01:54:22 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm4101655ad.41.2026.12.21.01.54.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:54:22 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	Nuno Sa <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] iio: adc: ad7124: reject a zero scale value
Date: Mon, 21 Dec 2026 09:45:46 +0000
Message-ID: <20261221094547.68304-2-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221094547.68304-1-vineet789thakran@gmail.com>
References: <20261221094547.68304-1-vineet789thakran@gmail.com>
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

Writing 0 or 0.0 to in_voltageX_scale reaches ad7124_write_raw() as
val = 0, val2 = 0. The IIO_CHAN_INFO_SCALE case only checks val, then
divides by val2 to compute the gain, so the write divides by zero. A
negative val2 is not rejected either.

A scale is only meaningful when it is positive. Reject val2 <= 0; val
is already required to be 0. The ad7780 driver, which computes its gain
the same way, already rejects val2 == 0.

Fixes: b3af341bbd96 ("iio: adc: Add ad7124 support")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Changes in v2:
     - Clarify the testing table (Andy): "0" and "0.0" are the same input
       (val = 0, val2 = 0), so both divide by zero. UBSAN reports a location only
       once per boot, so only the first of them shows a report on the unpatched
       kernel.
    
    v1: https://lore.kernel.org/r/20261219164054.155340-1-vineet789thakran@gmail.com
    
    Testing: there is no AD7124 here, so I ran the real driver in QEMU (arm64,
    KASAN + UBSAN_DIV_ZERO) behind a small fake SPI controller that emulates the
    registers the driver uses during probe. Writes go through sysfs ->
    iio_write_channel_info -> ad7124_write_raw.
    
      write to in_voltage0-voltage1_scale   before                     after
      0                                     val = 0, val2 = 0: UBSAN   -EINVAL
                                            division by zero,
                                            ad7124.c:879, accepted
      0.0                                   val = 0, val2 = 0 again:   -EINVAL
                                            the same division, accepted
                                            (UBSAN reports once)
      -0.000100                             accepted, negative         -EINVAL
                                            divisor, nonsense gain
      0.000598                              accepted                   accepted
    
    arm64 does not trap on an integer division by zero, so UBSAN is the evidence
    here, not a crash. Not tested on real hardware. The fake controller is a test
    harness and is not part of this series.

 drivers/iio/adc/ad7124.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ad7124.c b/drivers/iio/adc/ad7124.c
index c2c1662bd10df..f4c2119a5f6cb 100644
--- a/drivers/iio/adc/ad7124.c
+++ b/drivers/iio/adc/ad7124.c
@@ -866,7 +866,7 @@ static int ad7124_write_raw(struct iio_dev *indio_dev,
 
 		return 0;
 	case IIO_CHAN_INFO_SCALE:
-		if (val != 0)
+		if (val != 0 || val2 <= 0)
 			return -EINVAL;
 
 		if (st->channels[chan->address].cfg.bipolar)
-- 
2.43.0

